import { useState } from 'react'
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
  const [user, setUser] = useState('')
  const Page = pages[view]

  function showToast(message) {
    setToast(message)
    setTimeout(() => setToast(''), 3000)
  }

  const toastBox = toast && <div className="fixed bottom-5 right-5 z-50 bg-slate-900 text-white px-4 py-3 rounded-xl text-sm">{toast}</div>

  if (!user) return <><AuthPage showToast={showToast} onLogin={name => { setUser(name); setView('dashboard') }} />{toastBox}</>

  return (
    <div className="flex h-screen overflow-hidden">
      <Sidebar view={view} open={open} onSelect={id => { setView(id); setOpen(false) }} />
      <div className="flex-1 flex flex-col min-w-0">
        <Header user={user} onMenu={() => setOpen(!open)} onProfile={() => setView('profile')} onLogout={() => setUser('')} />
        <main className="flex-1 overflow-y-auto p-4 sm:p-6">
          <Page showToast={showToast} go={setView} user={user} setUser={setUser} />
        </main>
      </div>
      {toastBox}
    </div>
  )
}
