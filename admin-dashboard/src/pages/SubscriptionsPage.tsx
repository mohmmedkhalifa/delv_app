import { useEffect, useState } from 'react'
import { API } from '../services/api'
import { Subscription } from '../types'
import { Check, X, MessageSquare, Loader2, X as XIcon, ImageIcon } from 'lucide-react'

export default function SubscriptionsPage() {
  const [subscriptions, setSubscriptions] = useState<Subscription[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [statusFilter, setStatusFilter] = useState('')
  const [page, setPage] = useState(1)
  const [totalPages, setTotalPages] = useState(1)
  const [total, setTotal] = useState(0)
  const [actionLoading, setActionLoading] = useState<string | null>(null)
  const [reviewModal, setReviewModal] = useState<Subscription | null>(null)
  const [reviewNote, setReviewNote] = useState('')

  const fetchSubscriptions = async (pageNum: number, status: string) => {
    try {
      setLoading(true)
      const params: any = { page: pageNum, limit: 12 }
      if (status) params.status = status
      const response = await API.subscriptions.list(params)
      const payload = response.data
      setSubscriptions(payload.data)
      setTotalPages(payload.meta?.totalPages || 1)
      setTotal(payload.meta?.total || 0)
      setPage(payload.meta?.page || 1)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل تحميل الاشتراكات')
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchSubscriptions(1, statusFilter)
  }, [statusFilter])

  const handleReview = async (id: string, status: string, note: string) => {
    setActionLoading(id)
    try {
      await API.subscriptions.review(id, { status, reviewNote: note })
      setReviewModal(null)
      setReviewNote('')
      fetchSubscriptions(page, statusFilter)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل المراجعة')
    } finally {
      setActionLoading(null)
    }
  }

  const handleQuickAction = async (id: string, status: string) => {
    setActionLoading(id)
    try {
      await API.subscriptions.review(id, { status })
      fetchSubscriptions(page, statusFilter)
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
      needs_info: 'bg-blue-100 text-blue-700',
    }
    const labels: Record<string, string> = {
      pending: 'قيد الانتظار',
      approved: 'مقبول',
      rejected: 'مرفوض',
      needs_info: 'يحتاج معلومات',
    }
    return (
      <span className={`px-2 py-1 rounded-full text-xs font-medium ${colors[status] || 'bg-gray-100 text-gray-700'}`}>
        {labels[status] || status}
      </span>
    )
  }

  const formatDate = (date: string) => (date ? new Date(date).toLocaleDateString('ar-EG') : '-')

  return (
    <div className="space-y-6">
      <div className="flex items-center justify-between flex-wrap gap-4">
        <div>
          <h1 className="text-2xl font-bold text-slate-800">إدارة الاشتراكات</h1>
          <p className="text-slate-500 mt-1">إجمالي الطلبات: {total}</p>
        </div>
        <select
          value={statusFilter}
          onChange={(e) => setStatusFilter(e.target.value)}
          className="border rounded-lg px-3 py-2 outline-none focus:ring-2 focus:ring-indigo-500"
        >
          <option value="">كل الحالات</option>
          <option value="pending">قيد الانتظار</option>
          <option value="approved">مقبول</option>
          <option value="rejected">مرفوض</option>
          <option value="needs_info">يحتاج معلومات</option>
        </select>
      </div>

      {error && <div className="bg-red-50 text-red-600 p-4 rounded-lg">{error}</div>}

      {loading ? (
        <div className="flex items-center justify-center h-64">
          <Loader2 className="animate-spin text-indigo-600" size={32} />
        </div>
      ) : (
        <>
          <div className="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-4">
            {subscriptions.map((sub) => (
              <div key={sub.id} className="bg-white rounded-xl shadow-sm border overflow-hidden">
                <div className="bg-slate-50 px-4 py-3 flex items-center justify-between">
                  <div className="font-semibold text-slate-800">{sub.captain?.fullName || 'كابتن'}</div>
                  {statusBadge(sub.status)}
                </div>
                <div className="p-4 space-y-3">
                  {sub.paymentProofImage ? (
                    <a
                      href={sub.paymentProofImage}
                      target="_blank"
                      rel="noopener noreferrer"
                      className="block"
                    >
                      <img
                        src={sub.paymentProofImage}
                        alt="إثبات الدفع"
                        className="w-full h-40 object-cover rounded-lg border"
                      />
                    </a>
                  ) : (
                    <div className="w-full h-40 rounded-lg border bg-slate-50 flex flex-col items-center justify-center text-slate-400">
                      <ImageIcon size={32} />
                      <span className="text-sm mt-1">لا توجد صورة</span>
                    </div>
                  )}
                  <div className="space-y-1 text-sm">
                    <div className="flex justify-between">
                      <span className="text-slate-500">اسم المرسل:</span>
                      <span className="text-slate-800">{sub.senderName || '-'}</span>
                    </div>
                    <div className="flex justify-between">
                      <span className="text-slate-500">المبلغ:</span>
                      <span className="text-slate-800 font-medium">{Number(sub.amount || 0).toLocaleString()} ر.س</span>
                    </div>
                    <div className="flex justify-between">
                      <span className="text-slate-500">طريقة الدفع:</span>
                      <span className="text-slate-800">{sub.paymentMethod}</span>
                    </div>
                    <div className="flex justify-between">
                      <span className="text-slate-500">تاريخ المعاملة:</span>
                      <span className="text-slate-800">{formatDate(sub.transactionDate || sub.createdAt)}</span>
                    </div>
                    {sub.reviewNote && (
                      <div className="flex justify-between">
                        <span className="text-slate-500">ملاحظة المراجعة:</span>
                        <span className="text-slate-800">{sub.reviewNote}</span>
                      </div>
                    )}
                  </div>

                  {sub.status === 'pending' && (
                    <div className="flex items-center gap-2 pt-2 border-t">
                      {actionLoading === sub.id ? (
                        <Loader2 className="animate-spin text-indigo-600" size={18} />
                      ) : (
                        <>
                          <button
                            onClick={() => handleQuickAction(sub.id, 'approved')}
                            className="flex items-center gap-1 bg-green-600 hover:bg-green-700 text-white px-3 py-1.5 rounded-lg text-sm flex-1 justify-center"
                          >
                            <Check size={16} />
                            قبول
                          </button>
                          <button
                            onClick={() => handleQuickAction(sub.id, 'rejected')}
                            className="flex items-center gap-1 bg-red-600 hover:bg-red-700 text-white px-3 py-1.5 rounded-lg text-sm flex-1 justify-center"
                          >
                            <X size={16} />
                            رفض
                          </button>
                          <button
                            onClick={() => {
                              setReviewModal(sub)
                              setReviewNote('')
                            }}
                            className="flex items-center gap-1 bg-blue-600 hover:bg-blue-700 text-white px-3 py-1.5 rounded-lg text-sm flex-1 justify-center"
                          >
                            <MessageSquare size={16} />
                            طلب معلومات
                          </button>
                        </>
                      )}
                    </div>
                  )}
                </div>
              </div>
            ))}
          </div>

          {subscriptions.length === 0 && !loading && (
            <div className="text-center text-slate-500 py-12">لا توجد طلبات اشتراك</div>
          )}

          {totalPages > 1 && (
            <div className="flex items-center justify-center gap-2">
              <button
                onClick={() => fetchSubscriptions(page - 1, statusFilter)}
                disabled={page <= 1}
                className="flex items-center gap-1 px-3 py-2 border rounded-lg disabled:opacity-50 hover:bg-slate-50"
              >
                السابق
              </button>
              <span className="px-3 py-2 text-slate-600">
                صفحة {page} من {totalPages}
              </span>
              <button
                onClick={() => fetchSubscriptions(page + 1, statusFilter)}
                disabled={page >= totalPages}
                className="flex items-center gap-1 px-3 py-2 border rounded-lg disabled:opacity-50 hover:bg-slate-50"
              >
                التالي
              </button>
            </div>
          )}
        </>
      )}

      {/* Review Modal */}
      {reviewModal && (
        <div className="fixed inset-0 bg-black/50 flex items-center justify-center z-50 p-4">
          <div className="bg-white rounded-xl shadow-xl w-full max-w-md p-6">
            <div className="flex items-center justify-between mb-4">
              <h3 className="text-lg font-bold text-slate-800">مراجعة الاشتراك</h3>
              <button onClick={() => setReviewModal(null)}>
                <XIcon size={20} className="text-slate-400" />
              </button>
            </div>
            <div className="space-y-4">
              <div>
                <label className="block text-sm font-medium text-slate-600 mb-1.5">ملاحظة المراجعة</label>
                <textarea
                  value={reviewNote}
                  onChange={(e) => setReviewNote(e.target.value)}
                  rows={4}
                  placeholder="أدخل المعلومات المطلوبة من الكابتن..."
                  className="w-full border rounded-lg px-3 py-2 outline-none focus:ring-2 focus:ring-indigo-500"
                />
              </div>
              <div className="flex gap-2">
                <button
                  onClick={() => handleReview(reviewModal.id, 'approved', reviewNote)}
                  className="flex items-center gap-1 bg-green-600 hover:bg-green-700 text-white px-4 py-2 rounded-lg text-sm flex-1 justify-center"
                >
                  <Check size={16} />
                  قبول
                </button>
                <button
                  onClick={() => handleReview(reviewModal.id, 'needs_info', reviewNote)}
                  className="flex items-center gap-1 bg-blue-600 hover:bg-blue-700 text-white px-4 py-2 rounded-lg text-sm flex-1 justify-center"
                >
                  <MessageSquare size={16} />
                  طلب معلومات
                </button>
                <button
                  onClick={() => handleReview(reviewModal.id, 'rejected', reviewNote)}
                  className="flex items-center gap-1 bg-red-600 hover:bg-red-700 text-white px-4 py-2 rounded-lg text-sm flex-1 justify-center"
                >
                  <X size={16} />
                  رفض
                </button>
              </div>
            </div>
          </div>
        </div>
      )}
    </div>
  )
}
