import { createFileRoute, useSearch } from '@tanstack/react-router'
import { Quote, Star, Loader2, Upload, X, MapPin, Scissors } from 'lucide-react'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Textarea } from '@/components/ui/textarea'
import {
  Card,
  CardContent,
  CardDescription,
  CardHeader,
  CardTitle,
} from '@/components/ui/card'
import {
  Carousel,
  CarouselContent,
  CarouselItem,
  CarouselNext,
  CarouselPrevious,
} from '@/components/ui/carousel'
import { useState, useEffect, useRef } from 'react'
import { useAuth } from '@/contexts/AuthContext'
import { useBranch } from '@/contexts/BranchContext'
import serviceService from '@/services/service.service'
import { reviewsApi, type Review } from '@/lib/api/reviews'
import { filesApi } from '@/lib/api/files'
import { useQuery, useMutation, useQueryClient } from '@tanstack/react-query'
import { toast } from 'sonner'

export const Route = createFileRoute('/_layout/wedding')({
  validateSearch: (search: Record<string, unknown>) => ({
    bookingId: search.bookingId ? Number(search.bookingId) : undefined,
    branchId: search.branchId ? Number(search.branchId) : undefined,
    serviceIds: (search.serviceIds as string) || undefined,
  }),
  component: RouteComponent,
})

function RouteComponent() {
  const { user } = useAuth()
  const { branches } = useBranch()
  const queryClient = useQueryClient()
  const search = useSearch({ from: '/_layout/wedding' })
  const [rating, setRating] = useState(0)
  const [selectedBranchId, setSelectedBranchId] = useState<number | null>(null)
  const [story, setStory] = useState('')
  const [selectedFile, setSelectedFile] = useState<File | null>(null)
  const [previewUrl, setPreviewUrl] = useState<string | null>(null)
  const fileInputRef = useRef<HTMLInputElement>(null)
  const [selectedServiceId, setSelectedServiceId] = useState<number | null>(null)

  const { data: services } = useQuery({
    queryKey: ['services-list'],
    queryFn: () => serviceService.queryServices({ size: 100 }),
    select: (res) => res.data.data,
  })

  const { data: reviewsData, isLoading: isLoadingReviews } = useQuery({
    queryKey: ['reviews'],
    queryFn: () => reviewsApi.getReviews({ limit: 10 }),
    select: (res) => res.data.data,
  })

  // Pre-fill from search params (from booking history)
  useEffect(() => {
    if (search.branchId) {
      setSelectedBranchId(search.branchId)
    }
    if (search.serviceIds) {
      const ids = search.serviceIds.split(',').map(Number).filter(Boolean)
      if (ids.length > 0) {
        setSelectedServiceId(ids[0])
      }
    }
  }, [search.branchId, search.serviceIds])

  const submitMutation = useMutation({
    mutationFn: (data: any) => reviewsApi.createReview(data),
    onSuccess: () => {
      toast.success('Cảm ơn bạn đã chia sẻ đánh giá!')
      setRating(0)
      setStory('')
      setSelectedBranchId(null)
      setSelectedServiceId(null)
      setSelectedFile(null)
      setPreviewUrl(null)
      queryClient.invalidateQueries({ queryKey: ['reviews'] })
    },
    onError: (error: any) => {
      toast.error(
        'Gửi thất bại: ' + (error.response?.data?.message || error.message),
      )
    },
  })

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    if (!user) {
      toast.error('Vui lòng đăng nhập để gửi đánh giá')
      return
    }
    if (rating === 0) {
      toast.error('Vui lòng chọn số sao đánh giá')
      return
    }

    try {
      let imageUrl = ''
      if (selectedFile) {
        const uploadRes = await filesApi.uploadFile(selectedFile)
        imageUrl = uploadRes.url
      }

      submitMutation.mutate({
        rating,
        branchId: selectedBranchId,
        serviceId: selectedServiceId,
        story: story,
        imageUrl: imageUrl,
      })
    } catch (error: any) {
      toast.error('Lỗi khi tải ảnh: ' + error.message)
    }
  }

  const handleFileChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0]
    if (file) {
      if (file.size > 5 * 1024 * 1024) {
        toast.error('Dung lượng ảnh không được vượt quá 5MB')
        return
      }
      setSelectedFile(file)
      const reader = new FileReader()
      reader.onloadend = () => {
        setPreviewUrl(reader.result as string)
      }
      reader.readAsDataURL(file)
    }
  }

  // Get booking service names for display
  const bookingServiceNames = search.serviceIds
    ? search.serviceIds
        .split(',')
        .map(Number)
        .filter(Boolean)
        .map((id) => services?.find((s) => s.id === id)?.serviceName)
        .filter(Boolean)
    : []

  const bookingBranch = search.branchId
    ? branches.find((b) => b.id === search.branchId)
    : null

  return (
    <div className="flex flex-col min-h-screen">
      {/* Hero Section */}
      <section className="relative h-[400px] w-full overflow-hidden">
        <div className="absolute inset-0 bg-gradient-to-r from-black/70 to-transparent z-10"></div>
        <div className="absolute inset-0 bg-gray-800">
          <div className="h-full w-full bg-[url('/placeholder.svg?height=400&width=1200')] bg-cover bg-center opacity-70"></div>
        </div>
        <div className="container relative z-20 mx-auto flex h-full flex-col items-start justify-center px-4 text-white">
          <h1 className="mb-2 text-4xl font-bold md:text-5xl lg:text-6xl">
            Đánh giá dịch vụ
          </h1>
          <p className="mb-6 max-w-md text-lg text-gray-200">
            Những câu chuyện và trải nghiệm từ khách hàng của 30Shine
          </p>
        </div>
      </section>

      {/* Testimonial Carousel */}
      <section className="bg-muted py-16">
        <div className="container mx-auto px-4">
          <div className="text-center mb-12">
            <h2 className="text-3xl font-bold mb-4">
              Khách hàng nói gì về chúng tôi
            </h2>
            <p className="text-muted-foreground max-w-2xl mx-auto">
              Những đánh giá chân thực từ khách hàng của 30Shine
            </p>
          </div>

          {isLoadingReviews ? (
            <div className="flex justify-center p-12">
              <Loader2 className="h-8 w-8 animate-spin text-blue-600" />
            </div>
          ) : (
            <Carousel className="max-w-5xl mx-auto">
              <CarouselContent>
                {reviewsData && reviewsData.length > 0 ? (
                  reviewsData.map((review) => (
                    <CarouselItem
                      key={review.id}
                      className="md:basis-1/2 lg:basis-1/3"
                    >
                      <Card className="h-full">
                        <CardContent className="p-6 flex flex-col h-full">
                          <div className="flex items-center gap-1 mb-3">
                            {Array(5)
                              .fill(0)
                              .map((_, i) => (
                                <Star
                                  key={i}
                                  className={`h-4 w-4 ${
                                    i < review.rating
                                      ? 'fill-yellow-400 text-yellow-400'
                                      : 'text-gray-300'
                                  }`}
                                />
                              ))}
                          </div>

                          {/* Branch & Service info */}
                          <div className="space-y-1 mb-3">
                            {review.branch?.name && (
                              <div className="flex items-center gap-1.5 text-xs text-muted-foreground">
                                <MapPin className="h-3 w-3" />
                                <span>{review.branch.name}</span>
                              </div>
                            )}
                            {review.service?.serviceName && (
                              <div className="flex items-center gap-1.5 text-xs text-muted-foreground">
                                <Scissors className="h-3 w-3" />
                                <span>{review.service.serviceName}</span>
                              </div>
                            )}
                          </div>

                          {review.imageUrl && (
                            <div className="mb-4 aspect-video rounded-lg overflow-hidden border bg-gray-100">
                              <img
                                src={review.imageUrl}
                                alt="Review attachment"
                                className="w-full h-full object-cover"
                              />
                            </div>
                          )}
                          <Quote className="h-8 w-8 text-blue-600 mb-2" />
                          <p className="text-muted-foreground mb-4 line-clamp-4">
                            {review.story ||
                              review.content ||
                              'Dịch vụ tuyệt vời!'}
                          </p>
                          <div className="flex items-center gap-3 mt-auto">
                            <div className="h-12 w-12 rounded-full border bg-white overflow-hidden flex items-center justify-center font-bold text-blue-600">
                              {review.user.avatarUrl ? (
                                <img
                                  src={review.user.avatarUrl}
                                  alt={review.user.fullName}
                                  className="h-full w-full object-cover"
                                />
                              ) : (
                                review.user.fullName.charAt(0)
                              )}
                            </div>
                            <div>
                              <h4 className="font-bold">
                                {review.user.fullName}
                              </h4>
                            </div>
                          </div>
                        </CardContent>
                      </Card>
                    </CarouselItem>
                  ))
                ) : (
                  <div className="w-full text-center py-12 text-muted-foreground">
                    Chưa có đánh giá nào. Hãy là người đầu tiên chia sẻ!
                  </div>
                )}
              </CarouselContent>
              <CarouselPrevious className="left-0" />
              <CarouselNext className="right-0" />
            </Carousel>
          )}
        </div>
      </section>

      {/* Review Form */}
      <section className="py-16">
        <div className="container mx-auto px-4">
          <div className="max-w-3xl mx-auto">
            <Card>
              <CardHeader className="text-center">
                <CardTitle className="text-2xl">
                  {search.bookingId
                    ? `Đánh giá lịch hẹn #${search.bookingId}`
                    : 'Chia sẻ câu chuyện của bạn'}
                </CardTitle>
                <CardDescription>
                  Hãy chia sẻ trải nghiệm của bạn tại 30Shine để chúng tôi có
                  thể phục vụ bạn tốt hơn
                </CardDescription>
              </CardHeader>
              <CardContent>
                {/* Booking info banner */}
                {search.bookingId && (bookingBranch || bookingServiceNames.length > 0) && (
                  <div className="mb-6 p-4 bg-blue-50 border border-blue-200 rounded-lg space-y-2">
                    <p className="text-sm font-semibold text-blue-800">
                      Thông tin lịch hẹn #{search.bookingId}
                    </p>
                    {bookingBranch && (
                      <div className="flex items-center gap-2 text-sm text-blue-700">
                        <MapPin className="h-4 w-4" />
                        <span>
                          <strong>Chi nhánh:</strong> {bookingBranch.name}
                          {bookingBranch.address &&
                            ` - ${bookingBranch.address}`}
                        </span>
                      </div>
                    )}
                    {bookingServiceNames.length > 0 && (
                      <div className="flex items-start gap-2 text-sm text-blue-700">
                        <Scissors className="h-4 w-4 mt-0.5" />
                        <span>
                          <strong>Dịch vụ:</strong>{' '}
                          {bookingServiceNames.join(', ')}
                        </span>
                      </div>
                    )}
                  </div>
                )}

                <form className="space-y-4" onSubmit={handleSubmit}>
                  <div className="grid grid-cols-1 gap-4 sm:grid-cols-2">
                    <div className="space-y-2">
                      <label htmlFor="name" className="text-sm font-medium">
                        Họ và tên
                      </label>
                      <Input
                        id="name"
                        placeholder="Nguyễn Văn A"
                        value={user?.fullName || ''}
                        disabled
                      />
                    </div>
                    <div className="space-y-2">
                      <label htmlFor="phone" className="text-sm font-medium">
                        Số điện thoại
                      </label>
                      <Input
                        id="phone"
                        placeholder="0912 345 678"
                        value={user?.phone || ''}
                        disabled
                      />
                    </div>
                  </div>
                  <div className="space-y-2">
                    <label htmlFor="email" className="text-sm font-medium">
                      Email
                    </label>
                    <Input
                      id="email"
                      type="email"
                      placeholder="example@gmail.com"
                      value={user?.email || ''}
                      disabled
                    />
                  </div>
                  {!user && (
                    <div className="p-3 bg-yellow-50 text-yellow-700 text-sm rounded-md border border-yellow-200">
                      Anh vui lòng đăng nhập để có thể gửi đánh giá và chia sẻ
                      câu chuyện nhé!
                    </div>
                  )}
                  <div className="space-y-2">
                    <label htmlFor="branch" className="text-sm font-medium">
                      Chi nhánh đã sử dụng dịch vụ
                    </label>
                    <select
                      className="w-full rounded-md border border-input bg-background px-3 py-2"
                      value={selectedBranchId || ''}
                      onChange={(e) =>
                        setSelectedBranchId(Number(e.target.value) || null)
                      }
                      disabled={!user}
                    >
                      <option value="">Chọn chi nhánh</option>
                      {branches.map((branch) => (
                        <option key={branch.id} value={branch.id}>
                          {branch.name}
                        </option>
                      ))}
                    </select>
                  </div>
                  <div className="space-y-2">
                    <label htmlFor="service" className="text-sm font-medium">
                      Dịch vụ đã sử dụng
                    </label>
                    <select
                      className="w-full rounded-md border border-input bg-background px-3 py-2"
                      value={selectedServiceId || ''}
                      onChange={(e) =>
                        setSelectedServiceId(Number(e.target.value) || null)
                      }
                      disabled={!user}
                    >
                      <option value="">Chọn dịch vụ</option>
                      {services?.map((service) => (
                        <option key={service.id} value={service.id}>
                          {service.serviceName}
                        </option>
                      ))}
                    </select>
                  </div>
                  <div className="space-y-2">
                    <label htmlFor="rating" className="text-sm font-medium">
                      Đánh giá của bạn
                    </label>
                    <div className="flex items-center gap-1">
                      {[1, 2, 3, 4, 5].map((i) => (
                        <Star
                          key={i}
                          className={`h-8 w-8 cursor-pointer ${
                            i <= rating
                              ? 'fill-yellow-400 text-yellow-400'
                              : 'text-gray-300'
                          } hover:text-yellow-400 transition-colors`}
                          onClick={() => user && setRating(i)}
                        />
                      ))}
                    </div>
                  </div>
                  <div className="space-y-2">
                    <label htmlFor="story" className="text-sm font-medium">
                      Câu chuyện của bạn
                    </label>
                    <Textarea
                      id="story"
                      placeholder="Chia sẻ trải nghiệm của bạn tại 30Shine..."
                      rows={4}
                      value={story}
                      onChange={(e) => setStory(e.target.value)}
                      disabled={!user}
                    />
                  </div>
                  <div className="space-y-2">
                    <label className="text-sm font-medium">
                      Hình ảnh (nếu có)
                    </label>
                    <div
                      className="border-2 border-dashed rounded-lg p-6 text-center cursor-pointer hover:border-blue-500 transition-colors bg-gray-50/50"
                      onClick={() => user && fileInputRef.current?.click()}
                    >
                      <input
                        type="file"
                        className="hidden"
                        accept="image/*"
                        onChange={handleFileChange}
                        ref={fileInputRef}
                        disabled={!user}
                      />

                      {previewUrl ? (
                        <div className="relative inline-block w-full max-w-[200px] aspect-square rounded-lg overflow-hidden border shadow-sm">
                          <img
                            src={previewUrl}
                            alt="Preview"
                            className="w-full h-full object-cover"
                          />
                          <button
                            type="button"
                            className="absolute top-1 right-1 p-1 bg-red-500 text-white rounded-full hover:bg-red-600 shadow-md"
                            onClick={(e) => {
                              e.stopPropagation()
                              setSelectedFile(null)
                              setPreviewUrl(null)
                            }}
                          >
                            <X className="h-4 w-4" />
                          </button>
                        </div>
                      ) : (
                        <div className="flex flex-col items-center">
                          <Upload className="mx-auto h-12 w-12 text-muted-foreground" />
                          <p className="mt-2 text-sm text-gray-600 font-medium">
                            {user
                              ? 'Click để tải ảnh lên'
                              : 'Vui lòng đăng nhập để tải ảnh'}
                          </p>
                          <p className="text-xs text-muted-foreground mt-1">
                            Hỗ trợ JPG, PNG, WebP (Tối đa 5MB)
                          </p>
                        </div>
                      )}
                    </div>
                  </div>
                  <Button
                    type="submit"
                    className="w-full bg-blue-600 hover:bg-blue-700"
                    disabled={!user || submitMutation.isPending}
                  >
                    {submitMutation.isPending ? 'Đang gửi...' : 'Gửi đánh giá'}
                  </Button>
                </form>
              </CardContent>
            </Card>
          </div>
        </div>
      </section>
    </div>
  )
}
