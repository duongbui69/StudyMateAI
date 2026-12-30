import { useEffect, useRef, useState } from 'react'
import { authRequest } from './authApi'

let googleScript
function loadGoogle() {
  if (!googleScript) {
    googleScript = new Promise((resolve, reject) => {
      const script = document.createElement('script')
      script.src = 'https://accounts.google.com/gsi/client'
      script.onload = resolve
      script.onerror = () => { googleScript = null; reject(new Error('Google')) }
      document.head.appendChild(script)
    })
  }
  return googleScript
}

export default function GoogleButton({ onToken }) {
  const button = useRef(null)
  const handler = useRef(onToken)
  const [notice, setNotice] = useState('')

  useEffect(() => { handler.current = onToken }, [onToken])

  useEffect(() => {
    let active = true
    async function setup() {
      const { clientId } = await authRequest('google/client-id')
      if (!active) return
      if (!clientId) {
        setNotice('Máy chủ chưa cấu hình đăng nhập Google.')
        return
      }
      await loadGoogle()
      if (!active) return
      const googleId = window.google.accounts.id
      googleId.initialize({
        client_id: clientId,
        callback: ({ credential }) => {
          if (active && credential) handler.current(credential)
        },
      })
      googleId.renderButton(button.current, {
        theme: 'outline', size: 'large', text: 'continue_with', locale: 'vi',
        width: Math.min(340, button.current.clientWidth),
      })
    }
    setup().catch(() => {
      if (active) setNotice('Không tải được đăng nhập Google. Hãy kiểm tra API và kết nối mạng.')
    })
    return () => { active = false }
  }, [])

  return <div className="mt-3">
    <div ref={button} />
    {notice && <p className="text-sm text-slate-500" role="status">{notice}</p>}
  </div>
}
