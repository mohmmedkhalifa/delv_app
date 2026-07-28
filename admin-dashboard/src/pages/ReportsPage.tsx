import { useEffect, useState } from 'react'
import { API } from '../services/api'
import {
  DollarSign,
  Package,
  CreditCard,
  MessageSquare,
  Users,
  Loader2,
  FileBarChart,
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

const reportTypes = [
  { type: 'revenue', label: 'تقرير الإيرادات', icon: DollarSign, color: 'bg-emerald-500' },
  { type: 'deliveries', label: 'تقرير التوصيلات', icon: Package, color: 'bg-indigo-500' },
  { type: 'subscriptions', label: 'تقرير الاشتراكات', icon: CreditCard, color: 'bg-amber-500' },
  { type: 'complaints', label: 'تقرير الشكاوى', icon: MessageSquare, color: 'bg-red-500' },
  { type: 'user-growth', label: 'تقرير نمو المستخدمين', icon: Users, color: 'bg-blue-500' },
]

export default function ReportsPage() {
  const [activeReport, setActiveReport] = useState('')
  const [reportData, setReportData] = useState<any>(null)
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState('')

  const generateReport = async (type: string) => {
    try {
      setLoading(true)
      setError('')
      setActiveReport(type)
      const response = await API.dashboard.reports(type)
      setReportData(response.data.data)
    } catch (err: any) {
      setError(err.response?.data?.message || 'فشل تحميل التقرير')
    } finally {
      setLoading(false)
    }
  }

  const renderTable = (data: any[]) => {
    if (!Array.isArray(data) || data.length === 0) return <div className="text-center text-slate-500 py-8">لا توجد بيانات</div>
    const columns = Object.keys(data[0])
    return (
      <div className="bg-white rounded-xl shadow-sm border overflow-hidden">
        <div className="overflow-x-auto">
          <table className="w-full text-right">
            <thead className="bg-slate-50 text-slate-600 text-sm">
              <tr>
                {columns.map((col) => (
                  <th key={col} className="px-4 py-3 font-medium">
                    {col}
                  </th>
                ))}
              </tr>
            </thead>
            <tbody className="divide-y divide-slate-100">
              {data.map((row, idx) => (
                <tr key={idx} className="hover:bg-slate-50">
                  {columns.map((col) => (
                    <td key={col} className="px-4 py-3 text-slate-700">
                      {typeof row[col] === 'number'
                        ? row[col].toLocaleString()
                        : String(row[col] ?? '-')}
                    </td>
                  ))}
                </tr>
              ))}
            </tbody>
          </table>
        </div>
      </div>
    )
  }

  const renderChart = (data: any[]) => {
    if (!Array.isArray(data) || data.length === 0) return null
    const keys = Object.keys(data[0])
    const xKey = keys[0]
    const dataKeys = keys.slice(1)
    return (
      <div className="bg-white rounded-xl shadow-sm border p-6">
        <ResponsiveContainer width="100%" height={350}>
          <BarChart data={data}>
            <CartesianGrid strokeDasharray="3 3" />
            <XAxis dataKey={xKey} />
            <YAxis />
            <Tooltip />
            <Legend />
            {dataKeys.map((key, idx) => (
              <Bar
                key={key}
                dataKey={key}
                name={key}
                fill={['#6366f1', '#10b981', '#f59e0b', '#ef4444', '#3b82f6'][idx % 5]}
                radius={[4, 4, 0, 0]}
              />
            ))}
          </BarChart>
        </ResponsiveContainer>
      </div>
    )
  }

  return (
    <div className="space-y-6">
      <div>
        <h1 className="text-2xl font-bold text-slate-800">التقارير</h1>
        <p className="text-slate-500 mt-1">إنشاء وعرض تقارير المنصة</p>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-3 gap-4">
        {reportTypes.map((report) => {
          const Icon = report.icon
          return (
            <button
              key={report.type}
              onClick={() => generateReport(report.type)}
              className={`bg-white rounded-xl shadow-sm border p-5 flex items-center gap-4 hover:shadow-md transition-shadow text-right ${
                activeReport === report.type ? 'ring-2 ring-indigo-500' : ''
              }`}
            >
              <div className={`w-12 h-12 rounded-lg flex items-center justify-center ${report.color}`}>
                <Icon size={24} className="text-white" />
              </div>
              <div>
                <p className="font-semibold text-slate-800">{report.label}</p>
                <p className="text-sm text-slate-500">انقر لإنشاء التقرير</p>
              </div>
            </button>
          )
        })}
      </div>

      {loading && (
        <div className="flex items-center justify-center h-64">
          <Loader2 className="animate-spin text-indigo-600" size={32} />
        </div>
      )}

      {error && <div className="bg-red-50 text-red-600 p-4 rounded-lg">{error}</div>}

      {!loading && reportData && (
        <div className="space-y-4">
          <div className="flex items-center gap-2">
            <FileBarChart size={20} className="text-indigo-600" />
            <h2 className="text-lg font-semibold text-slate-800">
              {reportTypes.find((r) => r.type === activeReport)?.label}
            </h2>
          </div>

          {Array.isArray(reportData)
            ? renderChart(reportData)
            : renderTable(Array.isArray(reportData?.data) ? reportData.data : [reportData])}
          {Array.isArray(reportData) && renderTable(reportData)}
        </div>
      )}
    </div>
  )
}
