import { useState } from 'react'

const initial = [
  { id: 1, name: 'Giáo trình Cơ sở dữ liệu nâng cao.pdf', category: 'Giáo trình', size: '4.2 MB' },
  { id: 2, name: 'Slide Bài giảng Trí tuệ nhân tạo.pdf', category: 'Bài giảng', size: '2.8 MB' },
  { id: 3, name: 'Tổng hợp Ngữ pháp IELTS B2.docx', category: 'Ngoại ngữ', size: '1.1 MB' },
  { id: 4, name: 'Đề cương ôn tập Mạng máy tính.pdf', category: 'Đề cương', size: '850 KB' },
]
const filters = ['Tất cả', 'Giáo trình', 'Bài giảng', 'Đề cương', 'Ngoại ngữ']

export default function DocumentsPage({ showToast }) {
  const [docs, setDocs] = useState(initial)
  const [filter, setFilter] = useState('Tất cả')
  const [query, setQuery] = useState('')
  const shown = docs.filter(d => (filter === 'Tất cả' || d.category === filter) && d.name.toLowerCase().includes(query.toLowerCase()))

  function upload(e) {
    const file = e.target.files[0]
    if (!file) return
    setDocs([{ id: Date.now(), name: file.name, category: 'Giáo trình', size: (file.size / 1048576).toFixed(2) + ' MB' }, ...docs])
    showToast(`Đã tải lên "${file.name}"`)
  }

  return (
    <section className="space-y-5">
      <h2 className="text-2xl font-bold">Quản lý tài liệu</h2>
      <label className="block border-2 border-dashed border-indigo-300 rounded-2xl p-8 text-center cursor-pointer">
        <i className="fa-solid fa-cloud-arrow-up text-2xl text-primary-600" />
        <p className="font-semibold">Chọn tài liệu từ máy tính</p>
        <input type="file" accept=".pdf,.docx,.doc,.txt" onChange={upload} className="hidden" />
      </label>
      <div className="flex flex-wrap gap-2">
        {filters.map(f => (
          <button key={f} onClick={() => setFilter(f)} className={`px-3.5 py-1.5 rounded-xl text-xs font-semibold ${filter === f ? 'bg-primary-600 text-white' : 'bg-white border border-slate-200'}`}>{f}</button>
        ))}
        <input value={query} onChange={e => setQuery(e.target.value)} placeholder="Tìm kiếm tài liệu..." className="ml-auto px-3 py-2 border border-slate-200 rounded-xl text-sm" />
      </div>
      <div className="bg-white rounded-2xl border border-slate-200 divide-y divide-slate-100 text-sm">
        {shown.map(d => (
          <div key={d.id} className="flex items-center gap-3 px-5 py-3.5">
            <i className={`fa-solid ${d.name.endsWith('.pdf') ? 'fa-file-pdf text-rose-500' : 'fa-file-word text-blue-500'}`} />
            <span className="flex-1 font-medium">{d.name}</span>
            <span className="text-xs text-slate-500">{d.category} • {d.size}</span>
            <button onClick={() => { setDocs(docs.filter(x => x.id !== d.id)); showToast('Đã xóa tài liệu') }} className="text-slate-400 hover:text-rose-600"><i className="fa-solid fa-trash-can" /></button>
          </div>
        ))}
      </div>
    </section>
  )
}
