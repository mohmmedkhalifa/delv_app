import { useEffect, useState } from 'react'
import { API } from '../services/api'
import { DashboardStats } from '../types'
import {
  Users,
  Bike,
  UserCheck,
  Package,
  DollarSign,
  CreditCard,
  MessageSquare,
  Snowflake,
  TrendingUp,
} from 'lucide-react'
import {
  BarChart,
  Bar,
  XAxis,
  YAxis,
  CartesianGrid,
  Tooltip,
  ResponsiveContainer,
  Legend,
} from 'recharts'

interface StatCardProps {
  title: string
  value: number | string
  icon: React.ElementType
  color: string
}

function StatCard({ title, value, icon: Icon, color }: StatCardProps) {
  return (
    <div className="bg-white rounded-xl shadow-sm border p-5 flex items-center gap-4">
      <div className={`w-12 h-12 rounded-lg flex items-center justify-center ${color}`}>
        <Icon size={24} className="text-white" />
      </div>
      <div>
        <p className="text-sm text-slate-500">{title}</p>
        <p className="text-2xl font-bold text-slate-800">{value}</p>
      </div>
    </div>
  )
}

export default function DashboardPage() {
  const [stats, setStats] = useState<DashboardStats | null>(null)
  const [loading, setLoading] = useState(true)
  const [error, setError] = useState('')

  useEffect(() => {
    const fetchStats = async () => {
      try {
        setLoading(true)
        const response = await API.dashboard.get()
        setStats(response.data.data.dashboard)
      } catch (err: any) {
        setError(err.response?.data?.message || 'فشل تحميل البيانات')
      } finally {
        setLoading(false)
      }
    }
    fetchStats()
  }, [])

  if (loading) {
    return (
      <div className="flex items-center justify-center h-64">
        <div className="text-slate-500">جاري التحميل...</div>
      </div>
    )
  }

  if (error) {
    return (
      <div className="bg-red-50 text-red-600 p-4 rounded-lg text-center">{error}</div>
    )
  }

  if (!stats) return null

  const chartData = [
    { name: 'قيد الانتظار', value: stats.pendingSubscriptions, fill: '#f59e0b' },
    { name: 'الشكاوى', value: stats.complaints, fill: '#ef4444' },
    { name: 'الكابتنز النشطين', value: stats.activeCaptains, fill: '#10b981' },
    { name: 'الحسابات المجمدة', value: stats.frozenAccounts, fill: '#6366f1' },
    { name: 'المستخدمين', value: stats.users, fill: '#3b82f6' },
    { name: 'الطلبات', value: stats.orders, fill: '#8b5cf6' },
  ]

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-slate-800">لوحة التحكم</h1>
        <p className="text-slate-500 mt-1">نظرة عامة على أداء المنصة</p>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        <StatCard title="المستخدمين" value={stats.users} icon={Users} color="bg-blue-500" />
        <StatCard title="الكابتنز" value={stats.captains} icon={Bike} color="bg-purple-500" />
        <StatCard title="الكابتنز النشطين" value={stats.activeCaptains} icon={UserCheck} color="bg-green-500" />
        <StatCard title="الطلبات" value={stats.orders} icon={Package} color="bg-indigo-500" />
        <StatCard
          title="الإيرادات"
          value={`${Number(stats.revenue || 0).toLocaleString()} ر.س`}
          icon={DollarSign}
          color="bg-emerald-500"
        />
        <StatCard title="اشتراكات معلقة" value={stats.pendingSubscriptions} icon={CreditCard} color="bg-amber-500" />
        <StatCard title="الشكاوى" value={stats.complaints} icon={MessageSquare} color="bg-red-500" />
        <StatCard title="حسابات مجمدة" value={stats.frozenAccounts} icon={Snowflake} color="bg-slate-500" />
      </div>

      <div className="bg-white rounded-xl shadow-sm border p-6">
        <div className="flex items-center gap-2 mb-4">
          <TrendingUp size={20} className="text-indigo-600" />
          <h2 className="text-lg font-semibold text-slate-800">الإحصائيات حسب الحالة</h2>
        </div>
        <ResponsiveContainer width="100%" height={350}>
          <BarChart data={chartData}>
            <CartesianGrid strokeDasharray="3 3" />
            <XAxis dataKey="name" />
            <YAxis />
            <Tooltip />
            <Legend />
            <Bar dataKey="value" name="العدد" radius={[4, 4, 0, 0]} />
          </BarChart>
        </ResponsiveContainer>
      </div>
    </div>
  )
}
