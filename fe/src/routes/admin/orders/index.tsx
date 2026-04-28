import { createFileRoute } from '@tanstack/react-router'
import { useState } from 'react'
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query'
import {
  ChevronLeft,
  ChevronRight,
  Eye,
  MoreHorizontal,
  Package,
  RefreshCcw,
  Search,
  Truck,
} from 'lucide-react'
import { toast } from 'sonner'
import { ordersApi, type Order } from '@/lib/api/orders'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Badge } from '@/components/ui/badge'
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select'
import {
  DropdownMenu,
  DropdownMenuContent,
  DropdownMenuItem,
  DropdownMenuLabel,
  DropdownMenuSeparator,
  DropdownMenuTrigger,
} from '@/components/ui/dropdown-menu'
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
} from '@/components/ui/dialog'
import { formatPrice, formatDateTime } from '@/lib/formatters'

export const Route = createFileRoute('/admin/orders/')({
  component: AdminOrdersPage,
})

const orderStatusOptions = [
  { value: 'pending', label: 'Chờ xử lý', color: 'bg-yellow-100 text-yellow-800 border-yellow-200' },
  { value: 'confirmed', label: 'Đã xác nhận', color: 'bg-blue-100 text-blue-800 border-blue-200' },
  { value: 'shipping', label: 'Đang giao hàng', color: 'bg-purple-100 text-purple-800 border-purple-200' },
  { value: 'delivered', label: 'Đã giao hàng', color: 'bg-green-100 text-green-800 border-green-200' },
  { value: 'cancelled', label: 'Đã hủy', color: 'bg-red-100 text-red-800 border-red-200' },
]

const paymentStatusOptions = [
  { value: 'pending', label: 'Chờ thanh toán' },
  { value: 'completed', label: 'Đã thanh toán' },
  { value: 'failed', label: 'Thất bại' },
  { value: 'cancelled', label: 'Đã hủy' },
]

function getOrderStatusInfo(status: string) {
  return orderStatusOptions.find((o) => o.value === status) || {
    value: status,
    label: status,
    color: 'bg-gray-100 text-gray-800',
  }
}

function getPaymentStatusLabel(status: string) {
  return paymentStatusOptions.find((o) => o.value === status)?.label || status
}

function AdminOrdersPage() {
  const queryClient = useQueryClient()
  const [currentPage, setCurrentPage] = useState(1)
  const [statusFilter, setStatusFilter] = useState<string>('all')
  const [searchInput, setSearchInput] = useState('')
  const [selectedOrder, setSelectedOrder] = useState<Order | null>(null)
  const [isDetailOpen, setIsDetailOpen] = useState(false)
  const pageSize = 10

  const { data, isLoading, refetch } = useQuery({
    queryKey: ['admin-orders', currentPage, statusFilter, searchInput],
    queryFn: () =>
      ordersApi.getAllOrders({
        page: currentPage,
        size: pageSize,
        orderStatus: statusFilter === 'all' ? undefined : statusFilter,
        keyword: searchInput || undefined,
      }),
    select: (res) => res.data,
  })

  const updateStatusMutation = useMutation({
    mutationFn: ({
      id,
      data,
    }: {
      id: number
      data: { orderStatus?: string; paymentStatus?: string }
    }) => ordersApi.updateOrderStatus(id, data),
    onSuccess: () => {
      toast.success('Cập nhật trạng thái thành công')
      queryClient.invalidateQueries({ queryKey: ['admin-orders'] })
    },
    onError: (err: any) => {
      toast.error(err.response?.data?.message || 'Lỗi cập nhật trạng thái')
    },
  })

  const orders = data?.data || []
  const meta = data?.meta
  const totalPages = meta?.totalPages || 0

  const handleViewDetail = (order: Order) => {
    setSelectedOrder(order)
    setIsDetailOpen(true)
  }

  const handleChangeOrderStatus = (orderId: number, newStatus: string) => {
    const data: { orderStatus: string; paymentStatus?: string } = {
      orderStatus: newStatus,
    }
    // Auto-complete payment when delivered
    if (newStatus === 'delivered') {
      data.paymentStatus = 'completed'
    }
    if (newStatus === 'cancelled') {
      data.paymentStatus = 'cancelled'
    }
    updateStatusMutation.mutate({ id: orderId, data })
  }

  return (
    <div className="flex-1 overflow-y-auto bg-gray-100 p-6">
      <div className="flex justify-between items-center mb-6">
        <div>
          <h1 className="text-2xl font-bold text-gray-800">Quản lý đơn hàng</h1>
          <p className="text-gray-600">Quản lý tất cả đơn hàng sản phẩm</p>
        </div>
        <Button
          variant="outline"
          className="flex items-center gap-2"
          onClick={() => refetch()}
        >
          <RefreshCcw size={16} />
          Làm mới
        </Button>
      </div>

      {/* Filters */}
      <div className="bg-white p-4 rounded-lg shadow mb-6">
        <div className="flex flex-wrap gap-4 items-center">
          <div className="flex-1 min-w-[200px]">
            <div className="relative">
              <Search className="absolute left-3 top-1/2 transform -translate-y-1/2 h-4 w-4 text-gray-400" />
              <Input
                placeholder="Tìm kiếm theo mã đơn, tên, SĐT..."
                className="pl-9"
                value={searchInput}
                onChange={(e) => {
                  setSearchInput(e.target.value)
                  setCurrentPage(1)
                }}
              />
            </div>
          </div>
          <div className="min-w-[180px]">
            <Select
              value={statusFilter}
              onValueChange={(v) => {
                setStatusFilter(v)
                setCurrentPage(1)
              }}
            >
              <SelectTrigger>
                <SelectValue placeholder="Trạng thái đơn" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="all">Tất cả trạng thái</SelectItem>
                {orderStatusOptions.map((o) => (
                  <SelectItem key={o.value} value={o.value}>
                    {o.label}
                  </SelectItem>
                ))}
              </SelectContent>
            </Select>
          </div>
        </div>
      </div>

      {/* Orders Table */}
      <div className="bg-white rounded-lg shadow overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full">
            <thead>
              <tr className="bg-gray-50">
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Mã đơn
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Khách hàng
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Sản phẩm
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Tổng tiền
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Thanh toán
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Trạng thái đơn
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Ngày đặt
                </th>
                <th className="px-4 py-3 text-left text-xs font-medium text-gray-500 uppercase">
                  Thao tác
                </th>
              </tr>
            </thead>
            <tbody className="divide-y divide-gray-200">
              {isLoading ? (
                <tr>
                  <td colSpan={8} className="px-4 py-8 text-center text-gray-500">
                    Đang tải dữ liệu...
                  </td>
                </tr>
              ) : orders.length === 0 ? (
                <tr>
                  <td colSpan={8} className="px-4 py-8 text-center text-gray-500">
                    Không có đơn hàng nào
                  </td>
                </tr>
              ) : (
                orders.map((order) => {
                  const statusInfo = getOrderStatusInfo(order.orderStatus)
                  return (
                    <tr key={order.id} className="hover:bg-gray-50">
                      <td className="px-4 py-3 text-sm font-medium">
                        #{order.id}
                      </td>
                      <td className="px-4 py-3">
                        <div className="text-sm font-medium">
                          {order.user?.fullName}
                        </div>
                        <div className="text-xs text-gray-500">
                          {order.phone || order.user?.phone}
                        </div>
                        {order.shippingAddress && (
                          <div className="text-xs text-gray-400 truncate max-w-[200px]" title={order.shippingAddress}>
                            {order.shippingAddress}
                          </div>
                        )}
                      </td>
                      <td className="px-4 py-3 text-sm">
                        {order.items.length} sản phẩm
                      </td>
                      <td className="px-4 py-3 text-sm font-medium text-blue-600">
                        {formatPrice(order.totalAmount)}
                      </td>
                      <td className="px-4 py-3">
                        <div className="text-xs">
                          {order.paymentMethod === 'cash' ? 'COD' : 'MoMo'}
                        </div>
                        <Badge
                          variant="outline"
                          className={`text-xs mt-0.5 ${
                            order.paymentStatus === 'completed'
                              ? 'bg-green-50 text-green-700'
                              : order.paymentStatus === 'pending'
                                ? 'bg-yellow-50 text-yellow-700'
                                : 'bg-red-50 text-red-700'
                          }`}
                        >
                          {getPaymentStatusLabel(order.paymentStatus)}
                        </Badge>
                      </td>
                      <td className="px-4 py-3">
                        <Badge
                          variant="outline"
                          className={`${statusInfo.color} text-xs`}
                        >
                          {statusInfo.label}
                        </Badge>
                      </td>
                      <td className="px-4 py-3 text-sm text-gray-500">
                        {formatDateTime(order.createdAt)}
                      </td>
                      <td className="px-4 py-3">
                        <DropdownMenu>
                          <DropdownMenuTrigger asChild>
                            <Button variant="ghost" size="icon">
                              <MoreHorizontal className="h-4 w-4" />
                            </Button>
                          </DropdownMenuTrigger>
                          <DropdownMenuContent align="end">
                            <DropdownMenuLabel>Thao tác</DropdownMenuLabel>
                            <DropdownMenuItem
                              onClick={() => handleViewDetail(order)}
                            >
                              <Eye className="h-4 w-4 mr-2" />
                              Xem chi tiết
                            </DropdownMenuItem>
                            <DropdownMenuSeparator />
                            <DropdownMenuLabel className="text-xs text-gray-400">
                              Cập nhật trạng thái
                            </DropdownMenuLabel>
                            {orderStatusOptions
                              .filter((o) => {
                                const transitions: Record<string, string[]> = {
                                  pending: ['confirmed', 'cancelled'],
                                  confirmed: ['shipping', 'cancelled'],
                                  shipping: ['delivered'],
                                  delivered: [],
                                  cancelled: [],
                                }
                                return (transitions[order.orderStatus] || []).includes(o.value)
                              })
                              .map((o) => (
                                <DropdownMenuItem
                                  key={o.value}
                                  onClick={() =>
                                    handleChangeOrderStatus(order.id, o.value)
                                  }
                                >
                                  {o.value === 'shipping' && (
                                    <Truck className="h-4 w-4 mr-2" />
                                  )}
                                  {o.value === 'confirmed' && (
                                    <Package className="h-4 w-4 mr-2" />
                                  )}
                                  {o.label}
                                </DropdownMenuItem>
                              ))}
                          </DropdownMenuContent>
                        </DropdownMenu>
                      </td>
                    </tr>
                  )
                })
              )}
            </tbody>
          </table>
        </div>

        {/* Pagination */}
        {totalPages > 1 && (
          <div className="px-6 py-4 border-t flex items-center justify-between">
            <div className="text-sm text-gray-500">
              Hiển thị {orders.length > 0 ? (currentPage - 1) * pageSize + 1 : 0}
              -{Math.min(currentPage * pageSize, meta?.total || 0)} của{' '}
              {meta?.total || 0} đơn hàng
            </div>
            <div className="flex space-x-2">
              <Button
                variant="outline"
                size="sm"
                onClick={() => setCurrentPage((p) => Math.max(p - 1, 1))}
                disabled={currentPage === 1}
              >
                <ChevronLeft className="h-4 w-4" />
              </Button>
              <span className="flex items-center text-sm px-2">
                {currentPage} / {totalPages}
              </span>
              <Button
                variant="outline"
                size="sm"
                onClick={() =>
                  setCurrentPage((p) => Math.min(p + 1, totalPages))
                }
                disabled={currentPage === totalPages}
              >
                <ChevronRight className="h-4 w-4" />
              </Button>
            </div>
          </div>
        )}
      </div>

      {/* Order Detail Dialog */}
      <Dialog open={isDetailOpen} onOpenChange={setIsDetailOpen}>
        {selectedOrder && (
          <DialogContent className="max-w-2xl max-h-[85vh] overflow-y-auto">
            <DialogHeader>
              <DialogTitle>
                Chi tiết đơn hàng #{selectedOrder.id}
              </DialogTitle>
            </DialogHeader>

            <div className="space-y-5">
              {/* Customer info */}
              <div className="p-3 bg-gray-50 rounded-lg">
                <h4 className="text-sm font-semibold mb-2">
                  Thông tin khách hàng
                </h4>
                <div className="grid grid-cols-2 gap-2 text-sm">
                  <div>
                    <span className="text-gray-500">Tên: </span>
                    {selectedOrder.user?.fullName}
                  </div>
                  <div>
                    <span className="text-gray-500">SĐT: </span>
                    {selectedOrder.user?.phone}
                  </div>
                  <div>
                    <span className="text-gray-500">Email: </span>
                    {selectedOrder.user?.email}
                  </div>
                </div>
              </div>

              {/* Shipping info */}
              <div className="p-3 bg-blue-50 rounded-lg">
                <h4 className="text-sm font-semibold mb-2">
                  Thông tin giao hàng
                </h4>
                <div className="text-sm space-y-1">
                  <div>
                    <span className="text-gray-500">SĐT nhận hàng: </span>
                    {selectedOrder.phone || selectedOrder.user?.phone || 'Chưa có'}
                  </div>
                  <div>
                    <span className="text-gray-500">Địa chỉ: </span>
                    {selectedOrder.shippingAddress || selectedOrder.user?.address || 'Chưa có'}
                  </div>
                </div>
              </div>

              {/* Order info */}
              <div className="grid grid-cols-2 gap-3 text-sm">
                <div>
                  <p className="text-gray-500">Mã đơn</p>
                  <p className="font-medium">
                    {selectedOrder.transactionId || `#${selectedOrder.id}`}
                  </p>
                </div>
                <div>
                  <p className="text-gray-500">Ngày đặt</p>
                  <p className="font-medium">
                    {formatDateTime(selectedOrder.createdAt)}
                  </p>
                </div>
                <div>
                  <p className="text-gray-500">Phương thức</p>
                  <p className="font-medium">
                    {selectedOrder.paymentMethod === 'cash' ? 'COD' : 'MoMo'}
                  </p>
                </div>
                <div>
                  <p className="text-gray-500">Trạng thái thanh toán</p>
                  <p className="font-medium">
                    {getPaymentStatusLabel(selectedOrder.paymentStatus)}
                  </p>
                </div>
              </div>

              {/* Status update */}
              <div className="p-3 border rounded-lg">
                <h4 className="text-sm font-semibold mb-2">
                  Trạng thái vận chuyển
                </h4>
                {(() => {
                  const transitions: Record<string, string[]> = {
                    pending: ['confirmed', 'cancelled'],
                    confirmed: ['shipping', 'cancelled'],
                    shipping: ['delivered'],
                    delivered: [],
                    cancelled: [],
                  }
                  const allowed = transitions[selectedOrder.orderStatus] || []
                  const currentLabel = getOrderStatusInfo(selectedOrder.orderStatus).label

                  if (allowed.length === 0) {
                    return (
                      <p className="text-sm text-muted-foreground">
                        Trạng thái hiện tại: <strong>{currentLabel}</strong> (không thể thay đổi)
                      </p>
                    )
                  }

                  return (
                    <Select
                      value={selectedOrder.orderStatus}
                      onValueChange={(v) => {
                        handleChangeOrderStatus(selectedOrder.id, v)
                        setSelectedOrder({ ...selectedOrder, orderStatus: v })
                      }}
                    >
                      <SelectTrigger>
                        <SelectValue />
                      </SelectTrigger>
                      <SelectContent>
                        <SelectItem value={selectedOrder.orderStatus}>
                          {currentLabel} (hiện tại)
                        </SelectItem>
                        {orderStatusOptions
                          .filter((o) => allowed.includes(o.value))
                          .map((o) => (
                            <SelectItem key={o.value} value={o.value}>
                              {o.label}
                            </SelectItem>
                          ))}
                      </SelectContent>
                    </Select>
                  )
                })()}
              </div>

              {/* Items */}
              <div>
                <h4 className="text-sm font-semibold mb-2">Sản phẩm</h4>
                <div className="space-y-2">
                  {selectedOrder.items.map((item) => (
                    <div
                      key={item.id}
                      className="flex items-center gap-3 p-2 border rounded-lg"
                    >
                      <img
                        src={item.imageUrl || '/placeholder.svg'}
                        alt={item.name}
                        className="h-14 w-14 rounded object-cover"
                      />
                      <div className="flex-1 min-w-0">
                        <p className="font-medium text-sm truncate">
                          {item.name}
                        </p>
                        <p className="text-xs text-gray-500">
                          {formatPrice(item.price)} x {item.quantity}
                        </p>
                      </div>
                      <p className="text-sm font-medium">
                        {formatPrice(item.price * item.quantity)}
                      </p>
                    </div>
                  ))}
                </div>
              </div>

              {/* Total */}
              <div className="border-t pt-3 flex justify-between items-center">
                <span className="font-semibold">Tổng cộng</span>
                <span className="text-lg font-bold text-blue-600">
                  {formatPrice(selectedOrder.totalAmount)}
                </span>
              </div>
            </div>
          </DialogContent>
        )}
      </Dialog>
    </div>
  )
}
