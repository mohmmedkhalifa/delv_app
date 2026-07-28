import { useEffect, useState } from 'react'
import { API } from '../services/api'
import { Captain, PaginatedResponse } from '../types'
import { Check, X, Snowflake, Sun, Star, Filter, Loader2, ChevronRight, ChevronLeft, Bike } from 'lucide-react'

export default function CaptainsPage() {
  const [captains, setCaptains] = useState<Captain[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [page, setPage] = useState(1)
  const [totalPages, setTotalPages] = useState(1)
  const [total, setTotal] = useState(0)
  const [statusFilter, setStatusFilter] = useState('')
  const [actionLoading, setActionLoading] = useState<string | null>(null)

  const fetchCaptains = async (pageNum: number, status: string) => {
    try {
      setLoading(true)
      const params: any = { page: pageNum, limit: 10 }
      if (status) params.status = status
      const response = await API.captains.list(params)
      const payload = response.data
      setCaptains(payload.data)
      setTotalPages(payload.meta?.totalPages || 1)
      setTotal(payload.meta?.total || 0)
      setPage(payload.meta?.page || 1)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل تحميل الكابتنز')
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchCaptains(1, statusFilter)
  }, [statusFilter])

  const handleAction = async (id: string, action: 'approve' | 'reject' | 'freeze' | 'unfreeze') => {
    setActionLoading(id)
    try {
      if (action === 'approve') await API.captains.approve(id)
      else if (action === 'reject') await API.captains.reject(id, 'مرفوض بواسطة المدير')
      else if (action === 'freeze') await API.captains.freeze(id, { reason: 'تجميد بواسطة المدير' })
      else if (action === 'unfreeze') await API.captains.unfreeze(id)
      fetchCaptains(page, statusFilter)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل الإجراء')
    } finally {
      setActionLoading(null)
    }
  }

  const statusBadge = (status: string) => {
    const colors: Record<string, string> = {
      pending: 'bg-amber-100 text-amber-700',
      approved: 'bg-green-100 text-green-700',
      rejected: 'bg-red-100 text-red-700',
      frozen: 'bg-blue-100 text-blue-700',
      active: 'bg-green-100 text-green-700',
      inactive: 'bg-slate-100 text-slate-700',
    }
    const labels: Record<string, string> = {
      pending: 'قيد المراجعة',
      approved: 'مقبول',
      rejected: 'مرفوض',
      frozen: 'مجمد',
      active: 'نشط',
      inactive: 'غير نشط',
    }
    return (
      <span className={`px-2 py-1 rounded-full text-xs font-medium ${colors[status] || 'bg-gray-100 text-gray-700'}`}>
        {labels[status] || status}
      </span>
    )
  }

  const formatDate = (date: string) => new Date(date).toLocaleDateString('ar-EG')

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between flex-wrap gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-800">إدارة الكابتنز</h1>
          <p className="text-slate-500 mt-1">إجمالي الكابتنز: {total}</p>
        </div>
        <div className="flex items-center gap-2">
          <Filter size={18} className="text-slate-400" />
          <select
            value={statusFilter}
            onChange={(e) => setStatusFilter(e.target.value)}
            className="border rounded-lg px-3 py-2 outline-none focus:ring-2 focus:ring-indigo-500"
          >
            <option value="">كل الحالات</option>
            <option value="pending">قيد المراجعة</option>
            <option value="approved">مقبول</option>
            <option value="rejected">مرفوض</option>
            <option value="frozen">مجمد</option>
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
                    <th className="px-4 py-3 font-medium">الاسم</th>
                    <th className="px-4 py-3 font-medium">الهاتف</th>
                    <th className="px-4 py-3 font-medium">نوع المركبة</th>
                    <th className="px-4 py-3 font-medium">الحالة</th>
                    <th className="px-4 py-3 font-medium">متاح</th>
                    <th className="px-4 py-3 font-medium">التقييم</th>
                    <th className="px-4 py-3 font-medium">مشترك</th>
                    <th className="px-4 py-3 font-medium">إجراءات</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                  {captains.map((captain) => (
                    <tr key={captain.id} className="hover:bg-slate-50">
                      <td className="px-4 py-3 text-slate-800">{captain.fullName}</td>
                      <td className="px-4 py-3 text-slate-600">{captain.phone}</td>
                      <td className="px-4 py-3 text-slate-600">{captain.vehicleType}</td>
                      <td className="px-4 py-3">{statusBadge(captain.status)}</td>
                      <td className="px-4 py-3">
                        <span
                          className={`px-2 py-1 rounded-full text-xs font-medium ${
                            captain.available ? 'bg-green-100 text-green-700' : 'bg-slate-100 text-slate-600'
                          }`}
                        >
                          {captain.available ? 'متاح' : 'غير متاح'}
                        </span>
                      </td>
                      <td className="px-4 py-3">
                        <div className="flex items-center gap-1 text-slate-600">
                          <Star size={14} className="text-amber-400" />
                          {Number(captain.rating || 0).toFixed(1)}
                        </div>
                      </td>
                      <td className="px-4 py-3">
                        <span
                          className={`px-2 py-1 rounded-full text-xs font-medium ${
                            captain.isSubscribed ? 'bg-emerald-100 text-emerald-700' : 'bg-slate-100 text-slate-600'
                          }`}
                        >
                          {captain.isSubscribed ? 'مشترك' : 'غير مشترك'}
                        </span>
                      </td>
                      <td className="px-4 py-3">
                        <div className="flex items-center gap-1 flex-wrap">
                          {actionLoading === captain.id ? (
                            <Loader2 className="animate-spin text-indigo-600" size={18} />
                          ) : (
                            <>
                              {captain.status === 'pending' && (
                                <>
                                  <button
                                    onClick={() => handleAction(captain.id, 'approve')}
                                    className="flex items-center gap-1 text-green-600 hover:bg-green-50 px-2 py-1 rounded text-sm"
                                  >
                                    <Check size={16} />
                                    قبول
                                  </button>
                                  <button
                                    onClick={() => handleAction(captain.id, 'reject')}
                                    className="flex items-center gap-1 text-red-600 hover:bg-red-50 px-2 py-1 rounded text-sm"
                                  >
                                    <X size={16} />
                                    رفض
                                  </button>
                                </>
                              )}
                              {captain.status === 'frozen' ? (
                                <button
                                  onClick={() => handleAction(captain.id, 'unfreeze')}
                                  className="flex items-center gap-1 text-green-600 hover:bg-green-50 px-2 py-1 rounded text-sm"
                                >
                                  <Sun size={16} />
                                  إلغاء التجميد
                                </button>
                              ) : (
                                captain.status !== 'rejected' && (
                                  <button
                                    onClick={() => handleAction(captain.id, 'freeze')}
                                    className="flex items-center gap-1 text-blue-600 hover:bg-blue-50 px-2 py-1 rounded text-sm"
                                  >
                                    <Snowflake size={16} />
                                    تجميد
                                  </button>
                                )
                              )}
                            </>
                          )}
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            {captains.length === 0 && (
              <div className="text-center text-slate-500 py-12">لا يوجد كابتنز</div>
            )}
          </div>

          {totalPages > 1 && (
            <div className="flex items-center justify-center gap-2">
              <button
                onClick={() => fetchCaptains(page - 1, statusFilter)}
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
                onClick={() => fetchCaptains(page + 1, statusFilter)}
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
