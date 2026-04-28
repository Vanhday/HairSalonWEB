import apiClient from '@/lib/api'

export interface OrderItem {
  id: number
  orderId: number
  productId: string
  name: string
  imageUrl?: string
  price: number
  quantity: number
}

export interface Order {
  id: number
  userId: number
  totalAmount: number
  paymentMethod: string
  paymentStatus: string
  orderStatus: string
  shippingAddress?: string
  phone?: string
  notes?: string
  transactionId?: string
  createdAt: string
  updatedAt: string
  items: OrderItem[]
  user?: {
    id: number
    fullName: string
    phone: string
    email: string
    address?: string
  }
}

export const ordersApi = {
  createOrder: (data: {
    items: Array<{
      productId: string
      name: string
      imageUrl?: string
      price: number
      quantity: number
    }>
    paymentMethod: string
    shippingAddress?: string
    phone?: string
    notes?: string
  }) => apiClient.post<{ success: boolean; data: Order }>('/api/orders', data),

  getMyOrders: (params?: {
    page?: number
    size?: number
    orderStatus?: string
  }) =>
    apiClient.get<{
      success: boolean
      data: Order[]
      meta: { total: number; page: number; size: number; totalPages: number }
    }>('/api/orders/my-orders', { params }),

  getOrderById: (id: number) =>
    apiClient.get<{ success: boolean; data: Order }>(`/api/orders/${id}`),

  cancelOrder: (id: number) =>
    apiClient.patch<{ success: boolean; data: Order }>(
      `/api/orders/${id}/cancel`,
    ),

  // Admin
  getAllOrders: (params?: {
    page?: number
    size?: number
    orderStatus?: string
    keyword?: string
    sortBy?: string
    sortDirection?: string
  }) =>
    apiClient.get<{
      success: boolean
      data: Order[]
      meta: { total: number; page: number; size: number; totalPages: number }
    }>('/api/orders', { params }),

  updateOrderStatus: (
    id: number,
    data: { orderStatus?: string; paymentStatus?: string },
  ) =>
    apiClient.patch<{ success: boolean; data: Order }>(
      `/api/orders/${id}/status`,
      data,
    ),
}
