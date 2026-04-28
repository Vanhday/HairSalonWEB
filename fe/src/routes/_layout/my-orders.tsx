import { createFileRoute } from '@tanstack/react-router'
import { useState } from 'react'
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query'
import {
  CalendarDays,
  Eye,
  Package,
  Truck,
  CheckCircle,
  XCircle,
  Clock,
  ShoppingBag,
} from 'lucide-react'
import { toast } from 'sonner'
import { ordersApi, type Order } from '@/lib/api/orders'
import { Button } from '@/components/ui/button'
import { Card, CardContent, CardHeader, CardTitle } from '@/components/ui/card'
import {
  Select,
  SelectContent,
  SelectItem,
  SelectTrigger,
  SelectValue,
} from '@/components/ui/select'
import {
  Dialog,
  DialogContent,
  DialogHeader,
  DialogTitle,
  DialogTrigger,
  DialogFooter,
} from '@/components/ui/dialog'
import { Badge } from '@/components/ui/badge'
import { formatPrice, formatDateTime } from '@/lib/formatters'

export const Route = createFileRoute('/_layout/my-orders')({
  component: MyOrdersPage,
})

const orderStatusMap: Record<string, { label: string; color: string; icon: any }> = {
  pending: { label: 'Chờ xử lý', color: 'bg-yellow-100 text-yellow-800 border-yellow-200', icon: Clock },
  confirmed: { label: 'Đã xác nhận', color: 'bg-blue-100 text-blue-800 border-blue-200', icon: Package },
  shipping: { label: 'Đang giao hàng', color: 'bg-purple-100 text-purple-800 border-purple-200', icon: Truck },
  delivered: { label: 'Đã giao hàng', color: 'bg-green-100 text-green-800 border-green-200', icon: CheckCircle },
  cancelled: { label: 'Đã hủy', color: 'bg-red-100 text-red-800 border-red-200', icon: XCircle },
}

const paymentStatusMap: Record<string, { label: string; color: string }> = {
  pending: { label: 'Chờ thanh toán', color: 'bg-yellow-50 text-yellow-700' },
  completed: { label: 'Đã thanh toán', color: 'bg-green-50 text-green-700' },
  failed: { label: 'Thất bại', color: 'bg-red-50 text-red-700' },
  cancelled: { label: 'Đã hủy', color: 'bg-gray-50 text-gray-700' },
}

function StatusBadge({ status }: { status: string }) {
  const info = orderStatusMap[status] || { label: status, color: 'bg-gray-100 text-gray-800' }
  return (
    <Badge variant="outline" className={`${info.color} text-xs`}>
      {info.label}
    </Badge>
  )
}

function OrderDetailDialog({ order }: { order: Order }) {
  const queryClient = useQueryClient()
  const cancelMutation = useMutation({
    mutationFn: () => ordersApi.cancelOrder(order.id),
    onSuccess: () => {
      toast.success('Đã hủy đơn hàng')
      queryClient.invalidateQueries({ queryKey: ['my-orders'] })
    },
    onError: (err: any) => {
      toast.error(err.response?.data?.message || 'Không thể hủy đơn hàng')
    },
  })

  const paymentInfo = paymentStatusMap[order.paymentStatus] || { label: order.paymentStatus, color: '' }

  return (
    <DialogContent className="max-w-2xl max-h-[85vh] overflow-y-auto">
      <DialogHeader>
        <DialogTitle>Chi tiết đơn hàng #{order.id}</DialogTitle>
      </DialogHeader>

      <div className="space-y-5">
        {/* Status */}
        <div className="flex items-center justify-between">
          <StatusBadge status={order.orderStatus} />
          <Badge variant="outline" className={paymentInfo.color}>
            {paymentInfo.label}
          </Badge>
        </div>

        {/* Order info */}
        <div className="grid grid-cols-2 gap-3 text-sm">
          <div>
            <p className="text-muted-foreground">Mã đơn</p>
            <p className="font-medium">{order.transactionId || `#${order.id}`}</p>
          </div>
          <div>
            <p className="text-muted-foreground">Ngày đặt</p>
            <p className="font-medium">{formatDateTime(order.createdAt)}</p>
          </div>
          <div>
            <p className="text-muted-foreground">Phương thức</p>
            <p className="font-medium">
              {order.paymentMethod === 'cash' ? 'Thanh toán khi nhận hàng' : 'MoMo'}
            </p>
          </div>
          <div>
            <p className="text-muted-foreground">Tổng tiền</p>
            <p className="font-bold text-blue-600">{formatPrice(order.totalAmount)}</p>
          </div>
        </div>

        {/* Shipping info */}
        {(order.shippingAddress || order.phone) && (
          <div className="p-3 bg-gray-50 rounded-lg text-sm space-y-1">
            <h4 className="font-semibold text-gray-700">Thông tin giao hàng</h4>
            {order.phone && (
              <p><span className="text-muted-foreground">SĐT: </span>{order.phone}</p>
            )}
            {order.shippingAddress && (
              <p><span className="text-muted-foreground">Địa chỉ: </span>{order.shippingAddress}</p>
            )}
          </div>
        )}

        {/* Items */}
        <div>
          <h4 className="text-sm font-medium mb-2">Sản phẩm</h4>
          <div className="space-y-2">
            {order.items.map((item) => (
              <div key={item.id} className="flex items-center gap-3 p-2 border rounded-lg">
                <img
                  src={item.imageUrl || '/placeholder.svg'}
                  alt={item.name}
                  className="h-14 w-14 rounded object-cover"
                />
                <div className="flex-1 min-w-0">
                  <p className="font-medium text-sm truncate">{item.name}</p>
                  <p className="text-xs text-muted-foreground">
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
          <span className="font-medium">Tổng cộng</span>
          <span className="text-lg font-bold text-blue-600">
            {formatPrice(order.totalAmount)}
          </span>
        </div>
      </div>

      {order.orderStatus === 'pending' && (
        <DialogFooter>
          <Button
            variant="destructive"
            size="sm"
            onClick={() => cancelMutation.mutate()}
            disabled={cancelMutation.isPending}
          >
            {cancelMutation.isPending ? 'Đang hủy...' : 'Hủy đơn hàng'}
          </Button>
        </DialogFooter>
      )}
    </DialogContent>
  )
}

function MyOrdersPage() {
  const [currentPage, setCurrentPage] = useState(1)
  const [statusFilter, setStatusFilter] = useState<string>('all')
  const pageSize = 10

  const { data, isLoading, error, refetch } = useQuery({
    queryKey: ['my-orders', currentPage, statusFilter],
    queryFn: () =>
      ordersApi.getMyOrders({
        page: currentPage,
        size: pageSize,
        orderStatus: statusFilter === 'all' ? undefined : statusFilter,
      }),
    select: (res) => res.data,
  })

  const orders = data?.data || []
  const meta = data?.meta

  if (isLoading) {
    return (
      <div className="container mx-auto py-8">
        <div className="text-center">
          <div className="animate-spin rounded-full h-8 w-8 border-b-2 border-primary mx-auto" />
          <p className="mt-2 text-muted-foreground">Đang tải đơn hàng...</p>
        </div>
      </div>
    )
  }

  if (error) {
    return (
      <div className="container mx-auto py-8 text-center">
        <p className="text-destructive">Có lỗi xảy ra khi tải dữ liệu</p>
        <Button onClick={() => refetch()} className="mt-2">Thử lại</Button>
      </div>
    )
  }

  return (
    <div className="container mx-auto py-8 px-4">
      <div className="max-w-4xl mx-auto">
        <div className="mb-6">
          <h1 className="text-2xl font-bold mb-2">Đơn hàng của tôi</h1>
          <p className="text-muted-foreground">Theo dõi tình trạng đơn hàng đã đặt</p>
        </div>

        {/* Filter */}
        <div className="mb-6">
          <Select value={statusFilter} onValueChange={(v) => { setStatusFilter(v); setCurrentPage(1); }}>
            <SelectTrigger className="w-48">
              <SelectValue placeholder="Lọc theo trạng thái" />
            </SelectTrigger>
            <SelectContent>
              <SelectItem value="all">Tất cả</SelectItem>
              <SelectItem value="pending">Chờ xử lý</SelectItem>
              <SelectItem value="confirmed">Đã xác nhận</SelectItem>
              <SelectItem value="shipping">Đang giao</SelectItem>
              <SelectItem value="delivered">Đã giao</SelectItem>
              <SelectItem value="cancelled">Đã hủy</SelectItem>
            </SelectContent>
          </Select>
        </div>

        {/* Order list */}
        <div className="space-y-4">
          {orders.length === 0 ? (
            <Card>
              <CardContent className="flex flex-col items-center justify-center py-12">
                <ShoppingBag className="h-12 w-12 text-muted-foreground mb-4" />
                <h3 className="text-lg font-medium mb-2">Chưa có đơn hàng nào</h3>
                <p className="text-muted-foreground text-center mb-4">
                  Bạn chưa đặt đơn hàng nào. Hãy mua sắm ngay!
                </p>
                <Button onClick={() => (window.location.href = '/shopping')}>
                  Mua sắm ngay
                </Button>
              </CardContent>
            </Card>
          ) : (
            orders.map((order) => (
              <Card key={order.id} className="hover:shadow-md transition-shadow">
                <CardHeader className="pb-3">
                  <div className="flex items-center justify-between">
                    <CardTitle className="text-base">
                      Đơn hàng #{order.id}
                    </CardTitle>
                    <StatusBadge status={order.orderStatus} />
                  </div>
                </CardHeader>
                <CardContent>
                  <div className="grid grid-cols-1 md:grid-cols-2 gap-3 mb-3">
                    <div className="space-y-1.5">
                      <div className="flex items-center gap-2 text-sm">
                        <CalendarDays className="h-4 w-4 text-muted-foreground" />
                        <span>{formatDateTime(order.createdAt)}</span>
                      </div>
                      <div className="text-sm text-muted-foreground">
                        {order.items.length} sản phẩm
                      </div>
                    </div>
                    <div className="space-y-1.5">
                      <div className="text-sm">
                        <span className="font-medium">Tổng tiền: </span>
                        <span className="text-blue-600 font-bold">
                          {formatPrice(order.totalAmount)}
                        </span>
                      </div>
                      <div className="text-sm text-muted-foreground">
                        {order.paymentMethod === 'cash' ? 'COD' : 'MoMo'}
                      </div>
                    </div>
                  </div>

                  {/* Item previews */}
                  <div className="flex gap-2 mb-3 overflow-hidden">
                    {order.items.slice(0, 4).map((item) => (
                      <img
                        key={item.id}
                        src={item.imageUrl || '/placeholder.svg'}
                        alt={item.name}
                        className="h-12 w-12 rounded object-cover border"
                      />
                    ))}
                    {order.items.length > 4 && (
                      <div className="h-12 w-12 rounded border flex items-center justify-center text-xs text-muted-foreground bg-gray-50">
                        +{order.items.length - 4}
                      </div>
                    )}
                  </div>

                  <div className="flex justify-end">
                    <Dialog>
                      <DialogTrigger asChild>
                        <Button variant="outline" size="sm">
                          <Eye className="h-4 w-4 mr-2" />
                          Xem chi tiết
                        </Button>
                      </DialogTrigger>
                      <OrderDetailDialog order={order} />
                    </Dialog>
                  </div>
                </CardContent>
              </Card>
            ))
          )}
        </div>

        {/* Pagination */}
        {meta && meta.totalPages > 1 && (
          <div className="flex justify-center items-center gap-2 mt-8">
            <Button
              variant="outline"
              size="sm"
              onClick={() => setCurrentPage(Math.max(1, currentPage - 1))}
              disabled={currentPage === 1}
            >
              Trang trước
            </Button>
            <span className="text-sm text-muted-foreground">
              Trang {currentPage} / {meta.totalPages} ({meta.total} đơn)
            </span>
            <Button
              variant="outline"
              size="sm"
              onClick={() => setCurrentPage(Math.min(meta.totalPages, currentPage + 1))}
              disabled={currentPage === meta.totalPages}
            >
              Trang sau
            </Button>
          </div>
        )}
      </div>
    </div>
  )
}
