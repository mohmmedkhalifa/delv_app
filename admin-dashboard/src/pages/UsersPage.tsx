import { useEffect, useState } from 'react'
import { API } from '../services/api'
import { User, PaginatedResponse } from '../types'
import { Snowflake, Sun, ChevronRight, ChevronLeft, Star, Filter, Loader2 } from 'lucide-react'

export default function UsersPage() {
  const [users, setUsers] = useState<User[]>([])
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')
  const [page, setPage] = useState(1)
  const [totalPages, setTotalPages] = useState(1)
  const [total, setTotal] = useState(0)
  const [statusFilter, setStatusFilter] = useState('')
  const [actionLoading, setActionLoading] = useState<string | null>(null)

  const fetchUsers = async (pageNum: number, status: string) => {
    try {
      setLoading(true)
      const params: any = { page: pageNum, limit: 10 }
      if (status) params.status = status
      const response = await API.users.list(params)
      const payload = response.data
      setUsers(payload.data)
      setTotalPages(payload.meta?.totalPages || 1)
      setTotal(payload.meta?.total || 0)
      setPage(payload.meta?.page || 1)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل تحميل المستخدمين')
    } finally {
      setLoading(false)
    }
  }

  useEffect(() => {
    fetchUsers(1, statusFilter)
  }, [statusFilter])

  const handleFreeze = async (id: string) => {
    setActionLoading(id)
    try {
      await API.users.freeze(id, { reason: 'تجميد بواسطة المدير' })
      fetchUsers(page, statusFilter)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل التجميد')
    } finally {
      setActionLoading(null)
    }
  }

  const handleUnfreeze = async (id: string) => {
    setActionLoading(id)
    try {
      await API.users.unfreeze(id)
      fetchUsers(page, statusFilter)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل إلغاء التجميد')
    } finally {
      setActionLoading(null)
    }
  }

  const handleStatusChange = async (id: string, status: string) => {
    setActionLoading(id)
    try {
      await API.users.updateStatus(id, status)
      fetchUsers(page, statusFilter)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل تغيير الحالة')
    } finally {
      setActionLoading(null)
    }
  }

  const statusBadge = (status: string) => {
    const colors: Record<string, string> = {
      active: 'bg-green-100 text-green-700',
      frozen: 'bg-blue-100 text-blue-700',
      inactive: 'bg-slate-100 text-slate-700',
      suspended: 'bg-red-100 text-red-700',
    }
    const labels: Record<string, string> = {
      active: 'نشط',
      frozen: 'مجمد',
      inactive: 'غير نشط',
      suspended: 'موقوف',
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
          <h1 className="text-2xl font-bold text-slate-800">إدارة المستخدمين</h1>
          <p className="text-slate-500 mt-1">إجمالي المستخدمين: {total}</p>
        </div>
        <div className="flex items-center gap-2">
          <Filter size={18} className="text-slate-400" />
          <select
            value={statusFilter}
            onChange={(e) => setStatusFilter(e.target.value)}
            className="border rounded-lg px-3 py-2 outline-none focus:ring-2 focus:ring-indigo-500"
          >
            <option value="">كل الحالات</option>
            <option value="active">نشط</option>
            <option value="frozen">مجمد</option>
            <option value="inactive">غير نشط</option>
            <option value="suspended">موقوف</option>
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
                    <th className="px-4 py-3 font-medium">الدور</th>
                    <th className="px-4 py-3 font-medium">الحالة</th>
                    <th className="px-4 py-3 font-medium">التقييم</th>
                    <th className="px-4 py-3 font-medium">تاريخ الإنشاء</th>
                    <th className="px-4 py-3 font-medium">إجراءات</th>
                  </tr>
                </thead>
                <tbody className="divide-y divide-slate-100">
                  {users.map((user) => (
                    <tr key={user.id} className="hover:bg-slate-50">
                      <td className="px-4 py-3 text-slate-800">{user.fullName}</td>
                      <td className="px-4 py-3 text-slate-600">{user.phone}</td>
                      <td className="px-4 py-3 text-slate-600">{user.role}</td>
                      <td className="px-4 py-3">{statusBadge(user.status)}</td>
                      <td className="px-4 py-3">
                        <div className="flex items-center gap-1 text-slate-600">
                          <Star size={14} className="text-amber-400" />
                          {Number(user.averageRating || 0).toFixed(1)}
                        </div>
                      </td>
                      <td className="px-4 py-3 text-slate-600">{formatDate(user.createdAt)}</td>
                      <td className="px-4 py-3">
                        <div className="flex items-center gap-2 flex-wrap">
                          {actionLoading === user.id ? (
                            <Loader2 className="animate-spin text-indigo-600" size={18} />
                          ) : user.status === 'frozen' ? (
                            <button
                              onClick={() => handleUnfreeze(user.id)}
                              className="flex items-center gap-1 text-green-600 hover:bg-green-50 px-2 py-1 rounded text-sm"
                              title="إلغاء التجميد"
                            >
                              <Sun size={16} />
                              إلغاء التجميد
                            </button>
                          ) : (
                            <button
                              onClick={() => handleFreeze(user.id)}
                              className="flex items-center gap-1 text-blue-600 hover:bg-blue-50 px-2 py-1 rounded text-sm"
                              title="تجميد"
                            >
                              <Snowflake size={16} />
                              تجميد
                            </button>
                          )}
                          <select
                            value=""
                            onChange={(e) => e.target.value && handleStatusChange(user.id, e.target.value)}
                            className="border rounded px-2 py-1 text-sm outline-none focus:ring-1 focus:ring-indigo-500"
                          >
                            <option value="">تغيير الحالة</option>
                            <option value="active">نشط</option>
                            <option value="inactive">غير نشط</option>
                            <option value="suspended">موقوف</option>
                          </select>
                        </div>
                      </td>
                    </tr>
                  ))}
                </tbody>
              </table>
            </div>
            {users.length === 0 && (
              <div className="text-center text-slate-500 py-12">لا يوجد مستخدمين</div>
            )}
          </div>

          {totalPages > 1 && (
            <div className="flex items-center justify-center gap-2">
              <button
                onClick={() => fetchUsers(page - 1, statusFilter)}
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
                onClick={() => fetchUsers(page + 1, statusFilter)}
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
