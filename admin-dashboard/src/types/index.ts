export interface User {
  id: string
  fullName: string
  phone: string
  email?: string
  role: string
  status: string
  rating?: number
  totalOrders?: number
  averageRating?: number
  createdAt: string
}

export interface Captain {
  id: string
  fullName: string
  phone: string
  email?: string
  vehicleType: string
  vehicleModel?: string
  status: string
  available: boolean
  rating: number
  totalOrders: number
  completedOrders: number
  commissionRate: number
  isSubscribed: boolean
  subscriptionExpiresAt?: string
  createdAt: string
}

export interface Order {
  id: string
  customerId: string
  captainId?: string
  status: string
  pickupAddress?: string
  deliveryAddress?: string
  totalPrice: number
  deliveryFee: number
  distance: number
  duration: number
  rating?: number
  createdAt: string
  customer?: User
  captain?: Captain
}

export interface Subscription {
  id: string
  captainId: string
  paymentProofImage?: string
  paymentMethod: string
  amount: number
  senderName?: string
  transactionDate?: string
  status: string
  reviewNote?: string
  createdAt: string
  captain?: Captain
}

export interface Complaint {
  id: string
  complainantId: string
  complainantType: string
  category: string
  title: string
  description: string
  evidence?: string
  status: string
  resolutionNotes?: string
  createdAt: string
  complainant?: User
  captain?: Captain
}

export interface DashboardStats {
  users: number
  captains: number
  activeCaptains: number
  orders: number
  revenue: number
  pendingSubscriptions: number
  complaints: number
  frozenAccounts: number
}

export interface PaginatedResponse<T> {
  data: T[]
  meta: {
    total: number
    page: number
    limit: number
    totalPages: number
    hasMore: boolean
  }
}
