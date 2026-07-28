import axios from 'axios'

const API_BASE_URL = import.meta.env.VITE_API_URL || 'http://localhost:3000'

const api = axios.create({
  baseURL: API_BASE_URL,
  headers: {
    'Content-Type': 'application/json',
  },
})

api.interceptors.request.use((config) => {
  const token = localStorage.getItem('admin_token')
  if (token) {
    config.headers.Authorization = `Bearer ${token}`
  }
  return config
})

api.interceptors.response.use(
  (response) => response,
  (error) => {
    if (error.response?.status === 401) {
      localStorage.removeItem('admin_token')
      localStorage.removeItem('admin_user')
      window.location.href = '/login'
    }
    return Promise.reject(error)
  },
)

export default api

export const API = {
  auth: {
    login: (phone: string, password: string) =>
      api.post('/users/login', { phone, password }),
  },
  dashboard: {
    get: () => api.get('/admin/dashboard'),
    reports: (type: string) => api.get(`/admin/reports?type=${type}`),
    userStats: () => api.get('/admin/users/stats'),
  },
  users: {
    list: (params?: any) => api.get('/users', { params }),
    get: (id: string) => api.get(`/users/${id}`),
    freeze: (id: string, data: any) => api.patch(`/users/${id}/freeze`, data),
    unfreeze: (id: string) => api.patch(`/users/${id}/unfreeze`),
    updateStatus: (id: string, status: string) => api.patch(`/users/${id}/status`, { status }),
  },
  captains: {
    list: (params?: any) => api.get('/captains', { params }),
    get: (id: string) => api.get(`/captains/${id}`),
    approve: (id: string) => api.patch(`/captains/${id}/approve`),
    reject: (id: string, reason?: string) => api.patch(`/captains/${id}/reject`, { reason }),
    freeze: (id: string, data: any) => api.patch(`/captains/${id}/freeze`, data),
    unfreeze: (id: string) => api.patch(`/captains/${id}/unfreeze`),
  },
  subscriptions: {
    list: (params?: any) => api.get('/subscriptions', { params }),
    get: (id: string) => api.get(`/subscriptions/${id}`),
    review: (id: string, data: any) => api.patch(`/subscriptions/${id}/review`, data),
    stats: () => api.get('/subscriptions/stats'),
  },
  complaints: {
    list: (params?: any) => api.get('/complaints', { params }),
    get: (id: string) => api.get(`/complaints/${id}`),
    review: (id: string, data: any) => api.patch(`/complaints/${id}/review`, data),
    stats: () => api.get('/complaints/stats'),
  },
  orders: {
    list: (params?: any) => api.get('/orders', { params }),
    get: (id: string) => api.get(`/orders/${id}`),
    adminStats: () => api.get('/orders/admin/stats'),
  },
  notifications: {
    list: (page?: number) => api.get('/notifications', { params: { page } }),
    unreadCount: () => api.get('/notifications/unread-count'),
    markRead: (id: string) => api.patch(`/notifications/${id}/read`),
    markAllRead: () => api.patch('/notifications/read-all'),
  },
}
