import { PrismaClient } from '../database/generated/index.js';

const prisma = new PrismaClient();

// Valid order status transitions
const VALID_TRANSITIONS = {
  pending: ['confirmed', 'cancelled'],
  confirmed: ['shipping', 'cancelled'],
  shipping: ['delivered'],
  delivered: [],
  cancelled: [],
};

// Create order from cart checkout
export const createOrder = async (req, res) => {
  try {
    const userId = req.user.id;
    const { items, paymentMethod, shippingAddress, phone, notes } = req.body;

    if (!items || items.length === 0) {
      return res.status(400).json({ success: false, message: 'Đơn hàng phải có ít nhất 1 sản phẩm' });
    }

    // Use transaction to ensure atomicity (stock check + decrement + order creation)
    const result = await prisma.$transaction(async (tx) => {
      // 1. Check stock for all products
      const outOfStockItems = [];
      const productsToUpdate = [];

      for (const item of items) {
        const product = await tx.product.findUnique({
          where: { id: item.productId },
          select: { id: true, name: true, quantity: true, isActive: true },
        });

        if (!product || !product.isActive) {
          throw new Error(`Sản phẩm "${item.name}" không tồn tại hoặc ngừng bán`);
        }

        if (product.quantity < item.quantity) {
          outOfStockItems.push({
            name: product.name,
            requested: item.quantity,
            available: product.quantity,
          });
        } else {
          productsToUpdate.push({
            id: product.id,
            name: product.name,
            newQuantity: product.quantity - item.quantity,
          });
        }
      }

      if (outOfStockItems.length > 0) {
        const details = outOfStockItems
          .map((i) => `"${i.name}" (còn ${i.available}, yêu cầu ${i.requested})`)
          .join(', ');
        throw new Error(`Không đủ hàng trong kho: ${details}`);
      }

      // 2. Decrement stock for all products
      for (const p of productsToUpdate) {
        await tx.product.update({
          where: { id: p.id },
          data: {
            quantity: p.newQuantity,
            isOutOfStock: p.newQuantity <= 0,
          },
        });

        // 3. If stock hits 0, notify the buyer that this was the last item
        if (p.newQuantity === 0) {
          await tx.notification.create({
            data: {
              userId,
              title: 'Sản phẩm vừa hết hàng',
              message: `Bạn đã mua sản phẩm "${p.name}" cuối cùng trong kho. Đơn hàng của bạn đã được ghi nhận thành công.`,
            },
          });
        }
      }

      // 3. Fetch user for default address/phone
      const user = await tx.user.findUnique({
        where: { id: userId },
        select: { id: true, fullName: true, phone: true, email: true, address: true },
      });

      const totalAmount = items.reduce((sum, item) => sum + item.price * item.quantity, 0);
      const transactionId = `ORD_${Date.now()}_${Math.floor(Math.random() * 10000)}`;

      // 4. Create order
      const order = await tx.order.create({
        data: {
          userId,
          totalAmount,
          paymentMethod: paymentMethod || 'cash',
          shippingAddress: shippingAddress || user?.address || null,
          phone: phone || user?.phone || null,
          notes: notes || null,
          transactionId,
          items: {
            create: items.map((item) => ({
              productId: item.productId,
              name: item.name,
              imageUrl: item.imageUrl || null,
              price: item.price,
              quantity: item.quantity,
            })),
          },
        },
        include: {
          items: true,
          user: { select: { id: true, fullName: true, phone: true, email: true, address: true } },
        },
      });

      return order;
    });

    return res.status(201).json({ success: true, data: result });
  } catch (error) {
    console.error('Error creating order:', error);
    // Return user-friendly stock error
    if (error.message.startsWith('Không đủ hàng') || error.message.includes('không tồn tại')) {
      return res.status(400).json({ success: false, message: error.message });
    }
    return res.status(500).json({ success: false, message: error.message });
  }
};

// Get current user's orders
export const getMyOrders = async (req, res) => {
  try {
    const userId = req.user.id;
    const { page = 1, size = 10, orderStatus } = req.query;
    const skip = (parseInt(page) - 1) * parseInt(size);

    const where = { userId };
    if (orderStatus) where.orderStatus = orderStatus;

    const [orders, total] = await Promise.all([
      prisma.order.findMany({
        where,
        skip,
        take: parseInt(size),
        orderBy: { createdAt: 'desc' },
        include: {
          items: true,
        },
      }),
      prisma.order.count({ where }),
    ]);

    return res.status(200).json({
      success: true,
      data: orders,
      meta: { total, page: parseInt(page), size: parseInt(size), totalPages: Math.ceil(total / parseInt(size)) },
    });
  } catch (error) {
    console.error('Error fetching my orders:', error);
    return res.status(500).json({ success: false, message: error.message });
  }
};

// Get order by ID (user can only see own orders)
export const getOrderById = async (req, res) => {
  try {
    const { id } = req.params;
    const userId = req.user.id;
    const isAdmin = req.user.role === 'admin';

    const where = { id: parseInt(id) };
    if (!isAdmin) where.userId = userId;

    const order = await prisma.order.findFirst({
      where,
      include: {
        items: true,
        user: { select: { id: true, fullName: true, phone: true, email: true, address: true } },
      },
    });

    if (!order) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy đơn hàng' });
    }

    return res.status(200).json({ success: true, data: order });
  } catch (error) {
    console.error('Error fetching order:', error);
    return res.status(500).json({ success: false, message: error.message });
  }
};

// Admin: get all orders
export const getAllOrders = async (req, res) => {
  try {
    const { page = 1, size = 10, orderStatus, keyword, sortBy = 'createdAt', sortDirection = 'desc' } = req.query;
    const skip = (parseInt(page) - 1) * parseInt(size);

    const where = {};
    if (orderStatus) where.orderStatus = orderStatus;
    if (keyword) {
      where.OR = [
        { transactionId: { contains: keyword } },
        { user: { fullName: { contains: keyword } } },
        { user: { phone: { contains: keyword } } },
      ];
    }

    const [orders, total] = await Promise.all([
      prisma.order.findMany({
        where,
        skip,
        take: parseInt(size),
        orderBy: { [sortBy]: sortDirection },
        include: {
          items: true,
          user: { select: { id: true, fullName: true, phone: true, email: true, address: true } },
        },
      }),
      prisma.order.count({ where }),
    ]);

    return res.status(200).json({
      success: true,
      data: orders,
      meta: { total, page: parseInt(page), size: parseInt(size), totalPages: Math.ceil(total / parseInt(size)) },
    });
  } catch (error) {
    console.error('Error fetching all orders:', error);
    return res.status(500).json({ success: false, message: error.message });
  }
};

// Admin: update order status (shipping status)
export const updateOrderStatus = async (req, res) => {
  try {
    const { id } = req.params;
    const { orderStatus, paymentStatus } = req.body;

    const existing = await prisma.order.findUnique({
      where: { id: parseInt(id) },
      include: { items: true },
    });
    if (!existing) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy đơn hàng' });
    }

    // Validate status transition
    if (orderStatus) {
      const allowed = VALID_TRANSITIONS[existing.orderStatus] || [];
      if (!allowed.includes(orderStatus)) {
        return res.status(400).json({
          success: false,
          message: `Không thể chuyển từ "${existing.orderStatus}" sang "${orderStatus}". Chỉ được chuyển sang: ${allowed.join(', ') || 'không có'}`,
        });
      }
    }

    const data = {};
    if (orderStatus) data.orderStatus = orderStatus;
    if (paymentStatus) data.paymentStatus = paymentStatus;

    // Auto-complete payment when delivered
    if (orderStatus === 'delivered' && !paymentStatus) {
      data.paymentStatus = 'completed';
    }

    // When cancelled, restore stock
    if (orderStatus === 'cancelled') {
      if (!paymentStatus) data.paymentStatus = 'cancelled';

      await prisma.$transaction(async (tx) => {
        for (const item of existing.items) {
          await tx.product.update({
            where: { id: item.productId },
            data: {
              quantity: { increment: item.quantity },
              isOutOfStock: false,
            },
          });
        }
        // Notify user
        await tx.notification.create({
          data: {
            userId: existing.userId,
            title: 'Đơn hàng đã bị hủy',
            message: `Đơn hàng #${existing.id} đã bị hủy bởi quản trị viên.`,
          },
        });
      });
    }

    // Notify user on status change
    if (orderStatus && orderStatus !== 'cancelled') {
      const statusLabels = {
        confirmed: 'đã được xác nhận',
        shipping: 'đang được giao',
        delivered: 'đã giao thành công',
      };
      if (statusLabels[orderStatus]) {
        await prisma.notification.create({
          data: {
            userId: existing.userId,
            title: 'Cập nhật đơn hàng',
            message: `Đơn hàng #${existing.id} ${statusLabels[orderStatus]}.`,
          },
        });
      }
    }

    const order = await prisma.order.update({
      where: { id: parseInt(id) },
      data,
      include: {
        items: true,
        user: { select: { id: true, fullName: true, phone: true, email: true, address: true } },
      },
    });

    return res.status(200).json({ success: true, data: order });
  } catch (error) {
    console.error('Error updating order status:', error);
    return res.status(500).json({ success: false, message: error.message });
  }
};

// User: cancel own order (only if pending or confirmed)
export const cancelOrder = async (req, res) => {
  try {
    const { id } = req.params;
    const userId = req.user.id;

    const order = await prisma.order.findFirst({
      where: { id: parseInt(id), userId },
      include: { items: true },
    });

    if (!order) {
      return res.status(404).json({ success: false, message: 'Không tìm thấy đơn hàng' });
    }

    if (!['pending', 'confirmed'].includes(order.orderStatus)) {
      return res.status(400).json({ success: false, message: 'Chỉ có thể hủy đơn hàng đang chờ xử lý hoặc đã xác nhận' });
    }

    // Restore stock in transaction
    await prisma.$transaction(async (tx) => {
      for (const item of order.items) {
        await tx.product.update({
          where: { id: item.productId },
          data: {
            quantity: { increment: item.quantity },
            isOutOfStock: false,
          },
        });
      }
    });

    const updated = await prisma.order.update({
      where: { id: parseInt(id) },
      data: { orderStatus: 'cancelled', paymentStatus: 'cancelled' },
      include: { items: true },
    });

    return res.status(200).json({ success: true, data: updated });
  } catch (error) {
    console.error('Error cancelling order:', error);
    return res.status(500).json({ success: false, message: error.message });
  }
};
