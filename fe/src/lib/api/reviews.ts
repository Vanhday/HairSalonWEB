import apiClient from '@/lib/api'

export interface Review {
  id: number
  userId: number
  branchId?: number
  serviceId?: number
  rating: number
  content?: string
  story?: string
  imageUrl?: string
  createdAt: string
  user: {
    fullName: string
    avatarUrl?: string
  }
  branch?: {
    name: string
  }
  service?: {
    serviceName: string
  }
}

export interface CreateReviewData {
  branchId?: number
  serviceId?: number
  rating: number
  content?: string
  story?: string
  imageUrl?: string
}

export const reviewsApi = {
  createReview: (data: CreateReviewData) => {
    return apiClient.post('/api/reviews', data)
  },
  getReviews: (params?: { branchId?: number; serviceId?: number; limit?: number; page?: number }) => {
    return apiClient.get<{
      success: true
      data: Review[]
      meta: {
        total: number
        page: number
        limit: number
      }
    }>('/api/reviews', { params })
  },
}
