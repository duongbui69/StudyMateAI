import { menu } from '../data/menu'

const Group = ({ text }) => <p className="px-3 pt-3 pb-1 text-[11px] font-semibold uppercase tracking-wider text-slate-400">{text}</p>

export default function Sidebar({ isAdmin, view, open, onSelect }) {
  const item = ([id, label, icon]) => (
    <button key={id} onClick={() => onSelect(id)}
      className={`w-full flex items-center gap-3 px-3 py-2.5 rounded-xl text-sm font-medium ${view === id ? 'bg-primary-50 text-primary-700' : 'text-slate-600 hover:bg-slate-100'}`}>
      <i className={`fa-solid ${icon} w-5 ${id === 'billing' ? 'text-amber-500' : ''}`} />{label}
    </button>
  )
  return (
    <aside className={`${open ? 'flex' : 'hidden'} lg:flex fixed lg:static inset-y-0 left-0 z-40 w-64 flex-col bg-white border-r border-slate-200`}>
      <div className="h-16 shrink-0 flex items-center gap-2.5 px-5 border-b border-slate-200">
        <div className="w-9 h-9 rounded-xl bg-primary-600 text-white flex items-center justify-center"><i className="fa-solid fa-graduation-cap" /></div>
        <div><h1 className="font-bold leading-tight">StudyMate <span className="text-primary-600">AI</span></h1><p className="text-[11px] text-slate-500">Trợ lý học tập thông minh</p></div>
      </div>
      <nav className="flex-1 overflow-y-auto p-3 space-y-1">
        <Group text="Học tập chính" />{menu.slice(0, 6).map(item)}
        <Group text="Tài khoản & Hệ thống" />{menu.slice(6).filter(([id]) => id !== 'admin' || isAdmin).map(item)}
      </nav>
      <div className="p-4 border-t border-slate-200">
        <div className="rounded-xl p-3.5 text-white bg-gradient-to-br from-primary-600 to-indigo-700">
          <p className="flex justify-between text-xs font-semibold">Gói hiện tại: Pro <i className="fa-solid fa-bolt text-amber-300" /></p>
          <p className="text-[11px] opacity-80 my-2">Còn 18/50 tài liệu & 45 phút video AI</p>
          <button onClick={() => onSelect('billing')} className="w-full py-1.5 bg-white text-primary-700 rounded-lg text-xs font-semibold">Nâng cấp Premium</button>
        </div>
      </div>
    </aside>
  )
}
