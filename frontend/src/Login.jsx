import { useEffect, useRef, useState } from 'react'
import './Login.css'

let googleScript
function loadGoogle() {
  if (!googleScript) {
    googleScript = new Promise((resolve, reject) => {
      const script = document.createElement('script')
      script.src = 'https://accounts.google.com/gsi/client'
      script.onload = resolve
      script.onerror = reject
      document.head.appendChild(script)
    })
  }
  return googleScript
}

export default function Login() {
  const button = useRef(null)
  const [session, setSession] = useState(null)
  const [notice, setNotice] = useState('')
  const [error, setError] = useState('')
  const [busy, setBusy] = useState(false)

  async function signIn(path, body) {
    setBusy(true)
    setError('')
    try {
      const response = await fetch('/api/auth/' + path, {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(body),
      })
      if (response.status === 429) throw new Error('Vui lòng thử lại sau một phút.')
      const data = await response.json()
      if (!response.ok || !data.accessToken) throw new Error(data.message || 'Không thể đăng nhập.')
      setSession(data)
    } catch (err) {
      setError(err instanceof SyntaxError ? 'Không kết nối được API.' : err.message)
    } finally {
      setBusy(false)
    }
  }

  useEffect(() => {
    if (session) return
    let active = true
    async function setup() {
      const response = await fetch('/api/auth/google/client-id')
      if (!response.ok) throw new Error()
      const { clientId } = await response.json()
      if (!active) return
      if (!clientId) {
        setNotice('Chưa cấu hình Google Client ID trên máy chủ.')
        return
      }
      await loadGoogle()
      if (!active) return
      const googleId = window.google.accounts.id
      googleId.initialize({
        client_id: clientId,
        callback: ({ credential }) => {
          if (active) signIn('google', { idToken: credential })
        },
      })
      googleId.renderButton(button.current, {
        theme: 'outline', size: 'large', text: 'continue_with', locale: 'vi',
        width: Math.min(360, button.current.clientWidth),
      })
      setNotice('')
    }
    setup().catch(() => {
      if (active) setNotice('Không tải được đăng nhập Google. Kiểm tra API và kết nối mạng.')
    })
    return () => { active = false }
  }, [session])

  function submit(event) {
    event.preventDefault()
    const form = new FormData(event.currentTarget)
    signIn('login', { email: form.get('email'), password: form.get('password') })
  }

  return (
    <main className="login-page">
      <section className="login-card">
        <div className="brand"><span>✦</span> StudyMate AI</div>
        {session ? <>
          <h1>Chào {session.fullName}!</h1>
          <p>{session.email}</p>
          <button className="primary" onClick={() => {
            window.google?.accounts.id.disableAutoSelect()
            setSession(null)
          }}>Đăng xuất</button>
        </> : <>
          <h1>Đăng nhập</h1>
          <div className="google-button" ref={button} />
          {notice && <p role="status">{notice}</p>}
          <div className="divider">hoặc dùng email</div>
          <form onSubmit={submit}>
            <label>Email<input type="email" name="email" autoComplete="username" required /></label>
            <label>Mật khẩu<input type="password" name="password" autoComplete="current-password" required /></label>
            <button className="primary" disabled={busy}>{busy ? 'Đang đăng nhập…' : 'Đăng nhập'}</button>
          </form>
          {error && <p role="alert">{error}</p>}
        </>}
      </section>
    </main>
  )
}
