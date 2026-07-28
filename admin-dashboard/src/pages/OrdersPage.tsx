import { useEffect, useState } from 'react'
import { API } from '../services/api'
import { Order } from '../types'
import { Loader2, Filter, ChevronRight, ChevronLeft } from 'lucide-react'

export default function OrdersPage() {
  const [orders, setOrders] = useState<Order[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [statusFilter, setStatusFilter] = useState('')
  const [page, setPage] = useState(1)
  const [totalPages, setTotalPages] = useState(1)
  const [total, setTotal] = useState(0)

  const fetchOrders = async (pageNum: number, status: string) => {
    try {
      setLoading(true)
      const params: any = { page: pageNum, limit: 10 }
      if (status) params.status = status
      const response = await API.orders.list(params)
      const payload = response.data
      setOrders(payload.data)
      setTotalPages(payload.meta?.totalPages || 1)
      setTotal(payload.meta?.total || 0)
      setPage(payload.meta?.page || 1)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل تحميل الطلبات')
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchOrders(1, statusFilter)
  }, [statusFilter])

  const statusBadge = (status: string) => {
    const colors: Record<string, string> = {
      pending: 'bg-amber-100 text-amber-700',
      accepted: 'bg-blue-100 text-blue-700',
      picked_up: 'bg-purple-100 text-purple-700',
      in_progress: 'bg-indigo-100 text-indigo-700',
      delivered: 'bg-green-100 text-green-700',
      completed: 'bg-green-100 text-green-700',
      cancelled: 'bg-red-100 text-red-700',
    }
    const labels: Record<string, string> = {
      pending: 'قيد الانتظار',
      accepted: 'مقبول',
      picked_up: 'تم الاستلام',
      in_progress: 'قيد التنفيذ',
      delivered: 'تم التوصيل',
      completed: 'مكتمل',
      cancelled: 'ملغي',
    }
    return (
      <span className={`px-2 py-1 rounded-full text-xs font-medium ${colors[status] || 'bg-gray-100 text-gray-700'}`}>
        {labels[status] || status}
      </span>
    )
  }

  const truncateId = (id: string) => (id.length > 8 ? `${id.slice(0, 8)}...` : id)

  const formatDate = (date: string) => new Date(date).toLocaleDateString('ar-EG')

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between flex-wrap gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-800">إدارة الطلبات</h1>
          <p className="text-slate-500 mt-1">إجمالي الطلبات: {total}</p>
        </div>
        <div className="flex items-center gap-2">
          <Filter size={18} className="text-slate-400" />
          <select
            value={statusFilter}
            onChange={(e) => setStatusFilter(e.target.value)}
            className="border rounded-lg px-3 py-2 outline-none focus:ring-2 focus:ring-indigo-500"
          >
            <option value="">كل الحالات</option>
            <option value="pending">قيد الانتظار</option>
            <option value="accepted">مقبول</option>
            <option value="picked_up">تم الاستلام</option>
            <option value="in_progress">قيد التنفيذ</option>
            <option value="delivered">تم التوصيل</option>
            <option value="completed">مكتمل</option>
            <option value="cancelled">ملغي</option>
          </select>
        </div>
      </div>

      {error && <div className="bg-red-50 text-red-600 p-4 rounded-lg">{error}</div>}

      {loading ? (
        <div className="flex items-center justify-center h-64">
          <Loader2 className="animate-spin text-indigo-600" size={32} />
        </div>
      ) : (
        <>
          <div className="bg-white rounded-xl shadow-sm border overflow-hidden">
            <div className="overflow-x-auto">
              <table className="w-full text-right">
                <thead className="bg-slate-50 text-slate-600 text-sm">
                  <tr>
                    <th className="px-4 py-3 font-medium">رقم الطلب</th>
                    <th className="px-4 py-3 font-medium">العميل</th>
                    <th className="px-4 py-3 font-medium">الكابتن</th>
                    <th className="px-4 py-3 font-medium">الحالة</th>
                    <th className="px-4 py-3 font-medium">السعر الإجمالي</th>
                    <th className="px-4 py-3 font-medium">رسوم التوصيل</th>
                    <th className="px-4 py-3 font-medium">المسافة</th>
                    <th className="px-4 py-3 font-medium">تاريخ الإنشاء</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                  {orders.map((order) => (
                    <tr key={order.id} className="hover:bg-slate-50">
                      <td className="px-4 py-3 text-slate-800 font-mono text-sm" title={order.id}>
                        {truncateId(order.id)}
                      </td>
                      <td className="px-4 py-3 text-slate-600">{order.customer?.fullName || '-'}</td>
                      <td className="px-4 py-3 text-slate-600">{order.captain?.fullName || '-'}</td>
                      <td className="px-4 py-3">{statusBadge(order.status)}</td>
                      <td className="px-4 py-3 text-slate-800 font-medium">{Number(order.totalPrice || 0).toLocaleString()} ر.س</td>
                      <td className="px-4 py-3 text-slate-600">{Number(order.deliveryFee || 0).toLocaleString()} ر.س</td>
                      <td className="px-4 py-3 text-slate-600">{Number(order.distance || 0).toFixed(1)} كم</td>
                      <td className="px-4 py-3 text-slate-600">{formatDate(order.createdAt)}</td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            {orders.length === 0 && (
              <div className="text-center text-slate-500 py-12">لا توجد طلبات</div>
            )}
          </div>

          {totalPages > 1 && (
            <div className="flex items-center justify-center gap-2">
              <button
                onClick={() => fetchOrders(page - 1, statusFilter)}
                disabled={page <= 1}
                className="flex items-center gap-1 px-3 py-2 border rounded-lg disabled:opacity-50 hover:bg-slate-50"
              >
                <ChevronRight size={18} />
                السابق
              </button>
              <span className="px-3 py-2 text-slate-600">
                صفحة {page} من {totalPages}
              </span>
              <button
                onClick={() => fetchOrders(page + 1, statusFilter)}
                disabled={page >= totalPages}
                className="flex items-center gap-1 px-3 py-2 border rounded-lg disabled:opacity-50 hover:bg-slate-50"
              >
                التالي
                <ChevronLeft size={18} />
              </button>
            </div>
          )}
        </>
      )}
    </div>
  )
}
