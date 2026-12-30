import { useEffect, useState } from 'react'
import Sidebar from './components/Sidebar'
import Header from './components/Header'
import DocumentsPage from './pages/DocumentsPage'
import QuizPage from './pages/QuizPage'
import AuthPage from './pages/AuthPage'
import DashboardPage from './pages/DashboardPage'
import ChatPage from './pages/ChatPage'
import LanguagePage from './pages/LanguagePage'
import VideoPage from './pages/VideoPage'
import BillingPage from './pages/BillingPage'
import AdminPage from './pages/AdminPage'
import ProfilePage from './pages/ProfilePage'

// Thêm trang mới: import rồi khai báo ở đây
const pages = {
  dashboard: DashboardPage, documents: DocumentsPage, chat: ChatPage, quiz: QuizPage,
  language: LanguagePage, video: VideoPage, billing: BillingPage, admin: AdminPage, profile: ProfilePage,
}

export default function App() {
  const [view, setView] = useState('dashboard')
  const [open, setOpen] = useState(false)
  const [toast, setToast] = useState('')
  const [session, setSession] = useState(null)
  const user = session?.fullName
  const isAdmin = session?.roleName === 'Admin'

  useEffect(() => {
    if (!session) return
    const timer = setTimeout(() => setSession(null), Math.max(0, Date.parse(session.expiresAt) - Date.now()))
    return () => clearTimeout(timer)
  }, [session])

  function logout() {
    window.google?.accounts.id.disableAutoSelect()
    setSession(null)
    setToast('')
    setOpen(false)
  }
  const Page = pages[view]

  function showToast(message) {
    setToast(message)
    setTimeout(() => setToast(''), 3000)
  }

  const toastBox = toast && <div className="fixed bottom-5 right-5 z-50 bg-slate-900 text-white px-4 py-3 rounded-xl text-sm">{toast}</div>

  if (!session) return <AuthPage onLogin={data => {
    setSession(data)
    setView('dashboard')
    setOpen(false)
  }} />

  return (
    <div className="flex h-screen overflow-hidden">
      <Sidebar isAdmin={isAdmin} view={view} open={open} onSelect={id => { setView(id); setOpen(false) }} />
      <div className="flex-1 flex flex-col min-w-0">
        <Header role={session.roleName} user={user} onMenu={() => setOpen(!open)} onProfile={() => setView('profile')} onLogout={logout} />
        <main className="flex-1 overflow-y-auto p-4 sm:p-6">
          <Page showToast={showToast} go={setView} user={user} email={session.email} />
        </main>
      </div>
      {toastBox}
    </div>
  )
}
