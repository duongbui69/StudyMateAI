import { useState } from 'react'
import { btn, input, Card } from '../ui'

const titles = { login: 'Đăng nhập', register: 'Đăng ký', forgot: 'Quên mật khẩu' }

export default function AuthPage({ onLogin, showToast }) {
  const [mode, setMode] = useState('login')
  function submit(e) {
    e.preventDefault()
    const f = Object.fromEntries(new FormData(e.target))
    if (mode === 'register' && f.password !== f.confirm) return showToast('Mật khẩu nhập lại không khớp')
    if (mode === 'login') return onLogin(f.email.split('@')[0])
    showToast(mode === 'register' ? 'Đăng ký thành công, hãy đăng nhập' : 'Đã gửi liên kết khôi phục (mô phỏng)')
    setMode('login')
  }
  return (
    <div className="min-h-screen flex items-center justify-center p-4">
      <Card className="w-full max-w-sm">
        <h1 className="text-xl font-bold mb-4">StudyMate AI • {titles[mode]}</h1>
        <form key={mode} onSubmit={submit} className="space-y-3">
          {mode === 'register' && <input name="name" required placeholder="Họ và tên" className={input} />}
          <input name="email" type="email" required placeholder="Email" className={input} />
          {mode !== 'forgot' && <input name="password" type="password" required minLength={6} placeholder="Mật khẩu (từ 6 ký tự)" className={input} />}
          {mode === 'register' && <input name="confirm" type="password" required placeholder="Nhập lại mật khẩu" className={input} />}
          <button className={`${btn} w-full`}>{mode === 'forgot' ? 'Gửi liên kết' : titles[mode]}</button>
        </form>
        {mode === 'login' && <button onClick={() => onLogin('Người dùng Google')} className="w-full mt-3 py-2 border border-slate-200 rounded-xl text-sm"><i className="fa-brands fa-google mr-2" />Tiếp tục với Google</button>}
        <div className="mt-4 flex justify-between text-xs text-primary-600">
          {Object.keys(titles).filter(m => m !== mode).map(m => <button key={m} onClick={() => setMode(m)}>{titles[m]}</button>)}
        </div>
      </Card>
    </div>
  )
}
