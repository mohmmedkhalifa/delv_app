import { useEffect, useState } from 'react'
import { API } from '../services/api'
import { Complaint } from '../types'
import { Eye, Loader2, X as XIcon, Filter } from 'lucide-react'

export default function ComplaintsPage() {
  const [complaints, setComplaints] = useState<Complaint[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [statusFilter, setStatusFilter] = useState('')
  const [page, setPage] = useState(1)
  const [totalPages, setTotalPages] = useState(1)
  const [total, setTotal] = useState(0)
  const [detailModal, setDetailModal] = useState<Complaint | null>(null)
  const [reviewNote, setReviewNote] = useState('')
  const [actionLoading, setActionLoading] = useState<string | null>(null)

  const fetchComplaints = async (pageNum: number, status: string) => {
    try {
      setLoading(true)
      const params: any = { page: pageNum, limit: 10 }
      if (status) params.status = status
      const response = await API.complaints.list(params)
      const payload = response.data
      setComplaints(payload.data)
      setTotalPages(payload.meta?.totalPages || 1)
      setTotal(payload.meta?.total || 0)
      setPage(payload.meta?.page || 1)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل تحميل الشكاوى')
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchComplaints(1, statusFilter)
  }, [statusFilter])

  const handleReview = async (id: string, status: string) => {
    setActionLoading(id)
    try {
      await API.complaints.review(id, { status, resolutionNotes: reviewNote })
      setDetailModal(null)
      setReviewNote('')
      fetchComplaints(page, statusFilter)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل المراجعة')
    } finally {
      setActionLoading(null)
    }
  }

  const statusBadge = (status: string) => {
    const colors: Record<string, string> = {
      pending: 'bg-amber-100 text-amber-700',
      reviewing: 'bg-blue-100 text-blue-700',
      resolved: 'bg-green-100 text-green-700',
      rejected: 'bg-red-100 text-red-700',
    }
    const labels: Record<string, string> = {
      pending: 'قيد الانتظار',
      reviewing: 'قيد المراجعة',
      resolved: 'تم الحل',
      rejected: 'مرفوض',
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
          <h1 className="text-2xl font-bold text-slate-800">إدارة الشكاوى</h1>
          <p className="text-slate-500 mt-1">إجمالي الشكاوى: {total}</p>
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
            <option value="reviewing">قيد المراجعة</option>
            <option value="resolved">تم الحل</option>
            <option value="rejected">مرفوض</option>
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
                    <th className="px-4 py-3 font-medium">العنوان</th>
                    <th className="px-4 py-3 font-medium">الفئة</th>
                    <th className="px-4 py-3 font-medium">نوع المشتكي</th>
                    <th className="px-4 py-3 font-medium">الحالة</th>
                    <th className="px-4 py-3 font-medium">تاريخ الإنشاء</th>
                    <th className="px-4 py-3 font-medium">إجراءات</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                  {complaints.map((complaint) => (
                    <tr key={complaint.id} className="hover:bg-slate-50">
                      <td className="px-4 py-3 text-slate-800 font-medium">{complaint.title}</td>
                      <td className="px-4 py-3 text-slate-600">{complaint.category}</td>
                      <td className="px-4 py-3 text-slate-600">
                        {complaint.complainantType === 'user' ? 'مستخدم' : complaint.complainantType === 'captain' ? 'كابتن' : complaint.complainantType}
                      </td>
                      <td className="px-4 py-3">{statusBadge(complaint.status)}</td>
                      <td className="px-4 py-3 text-slate-600">{formatDate(complaint.createdAt)}</td>
                      <td className="px-4 py-3">
                        <button
                          onClick={() => {
                            setDetailModal(complaint)
                            setReviewNote(complaint.resolutionNotes || '')
                          }}
                          className="flex items-center gap-1 text-indigo-600 hover:bg-indigo-50 px-2 py-1 rounded text-sm"
                        >
                          <Eye size={16} />
                          عرض / مراجعة
                        </button>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            {complaints.length === 0 && (
              <div className="text-center text-slate-500 py-12">لا توجد شكاوى</div>
            )}
          </div>

          {totalPages > 1 && (
            <div className="flex items-center justify-center gap-2">
              <button
                onClick={() => fetchComplaints(page - 1, statusFilter)}
                disabled={page <= 1}
                className="px-3 py-2 border rounded-lg disabled:opacity-50 hover:bg-slate-50"
              >
                السابق
              </button>
              <span className="px-3 py-2 text-slate-600">
                صفحة {page} من {totalPages}
              </span>
              <button
                onClick={() => fetchComplaints(page + 1, statusFilter)}
                disabled={page >= totalPages}
                className="px-3 py-2 border rounded-lg disabled:opacity-50 hover:bg-slate-50"
              >
                التالي
              </button>
            </div>
          )}
        </>
      )}

      {/* Detail / Review Modal */}
      {detailModal && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
          <div className="bg-white rounded-xl shadow-xl w-full max-w-lg p-6 max-h-[90vh] overflow-y-auto">
            <div className="flex items-center justify-between mb-4">
              <h3 className="text-lg font-bold text-slate-800">تفاصيل الشكوى</h3>
              <button onClick={() => setDetailModal(null)}>
                <XIcon size={20} className="text-slate-400" />
              </button>
            </div>
            <div className="space-y-3 text-sm">
              <div>
                <span className="text-slate-500">العنوان: </span>
                <span className="text-slate-800 font-medium">{detailModal.title}</span>
              </div>
              <div>
                <span className="text-slate-500">الفئة: </span>
                <span className="text-slate-800">{detailModal.category}</span>
              </div>
              <div>
                <span className="text-slate-500">نوع المشتكي: </span>
                <span className="text-slate-800">
                  {detailModal.complainantType === 'user' ? 'مستخدم' : 'كابتن'}
                </span>
              </div>
              <div>
                <span className="text-slate-500">المشتكي: </span>
                <span className="text-slate-800">
                  {detailModal.complainant?.fullName || detailModal.captain?.fullName || '-'}
                </span>
              </div>
              <div>
                <span className="text-slate-500">الوصف: </span>
                <p className="text-slate-800 mt-1 bg-slate-50 p-3 rounded-lg">{detailModal.description}</p>
              </div>
              {detailModal.evidence && (
                <div>
                  <span className="text-slate-500">الدليل: </span>
                  <a
                    href={detailModal.evidence}
                    target="_blank"
                    rel="noopener noreferrer"
                    className="text-indigo-600 hover:underline"
                  >
                    عرض الدليل
                  </a>
                </div>
              )}
              <div>
                <span className="text-slate-500">الحالة: </span>
                {statusBadge(detailModal.status)}
              </div>

              <div className="pt-2 border-t">
                <label className="block text-sm font-medium text-slate-600 mb-1.5">ملاحظات الحل</label>
                <textarea
                  value={reviewNote}
                  onChange={(e) => setReviewNote(e.target.value)}
                  rows={3}
                  placeholder="أدخل ملاحظات الحل..."
                  className="w-full border rounded-lg px-3 py-2 outline-none focus:ring-2 focus:ring-indigo-500"
                />
                <div className="flex gap-2 mt-3">
                  {actionLoading === detailModal.id ? (
                    <div className="flex items-center justify-center w-full py-2">
                      <Loader2 className="animate-spin text-indigo-600" size={20} />
                    </div>
                  ) : (
                    <>
                      <button
                        onClick={() => handleReview(detailModal.id, 'reviewing')}
                        className="bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm flex-1"
                      >
                        قيد المراجعة
                      </button>
                      <button
                        onClick={() => handleReview(detailModal.id, 'resolved')}
                        className="bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg text-sm flex-1"
                      >
                        تم الحل
                      </button>
                      <button
                        onClick={() => handleReview(detailModal.id, 'rejected')}
                        className="bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg text-sm flex-1"
                      >
                        رفض
                      </button>
                    </>
                  )}
                </div>
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}
