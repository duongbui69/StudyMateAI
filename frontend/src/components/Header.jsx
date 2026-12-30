export default function Header({ role, user, onMenu, onProfile, onLogout }) {
  const initials = user.split(' ').slice(-2).map(w => w[0]).join('').toUpperCase()
  return (
    <header className="h-16 shrink-0 bg-white border-b border-slate-200 flex items-center gap-3 px-4 sm:px-6">
      <button onClick={onMenu} className="lg:hidden p-2"><i className="fa-solid fa-bars" /></button>
      <div className="relative flex-1 min-w-0 max-w-md hidden sm:block">
        <i className="fa-solid fa-magnifying-glass absolute left-3.5 top-3 text-sm text-slate-400" />
        <input placeholder="Tìm tài liệu, từ vựng, câu hỏi AI..." className="w-full pl-10 pr-4 py-2 bg-slate-100 rounded-xl text-sm outline-none" />
      </div>
      <button className="ml-auto relative p-2 text-slate-500"><i className="fa-regular fa-bell text-lg" /><span className="absolute top-1.5 right-1.5 w-2 h-2 rounded-full bg-rose-500" /></button>
      <button onClick={onLogout} className="px-3 py-2 text-sm font-medium text-slate-700 rounded-xl hover:bg-slate-100"><i className="fa-solid fa-right-from-bracket mr-1.5 text-slate-400" />Đăng xuất</button>
      <button onClick={onProfile} className="flex items-center gap-2.5 py-1 pl-1 pr-3 rounded-xl border border-slate-200">
        <span className="w-8 h-8 rounded-lg bg-primary-100 text-primary-700 font-bold text-sm flex items-center justify-center">{initials}</span>
        <span className="hidden md:block text-left"><span className="block text-xs font-semibold">{user}</span><span className="block text-[11px] text-slate-500">{role === 'Admin' ? 'Quản trị viên' : 'Người dùng'}</span></span>
        <i className="fa-solid fa-chevron-down text-[10px] text-slate-400" />
      </button>
    </header>
  )
}
