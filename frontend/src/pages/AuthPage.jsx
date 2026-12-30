import { useEffect, useRef, useState } from 'react'
import './AuthPage.css'
import { authRequest } from '../authApi'
import GoogleButton from '../Login'

const titles = {
  link: 'Liên kết Google', login: 'Đăng nhập', register: 'Đăng ký', forgot: 'Quên mật khẩu',
  verify: 'Xác thực email', reset: 'Đặt lại mật khẩu',
}
const paths = { login: 'login', register: 'register', forgot: 'forgot-password', verify: 'verify-email', reset: 'reset-password' }

export default function AuthPage({ onLogin }) {
  const [mode, setMode] = useState('login')
  const [email, setEmail] = useState('')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const [notice, setNotice] = useState('')
  const [cooldowns, setCooldowns] = useState({})
  const [now, setNow] = useState(Date.now)
  const emailInput = useRef(null)
  const [otp, setOtp] = useState('')
  const purpose = mode === 'forgot' ? 'reset' : mode
  const cooldown = cooldowns[purpose]
  const seconds = cooldown?.email === email.trim().toLowerCase()
    ? Math.max(0, Math.ceil((cooldown.until - now) / 1000)) : 0
  const googleToken = useRef(null)
  const pending = useRef(false)
  const otpStep = mode === 'verify' || mode === 'reset'
  const newPassword = mode === 'register' || mode === 'reset'

  useEffect(() => {
    if (!seconds) return
    const timer = setTimeout(() => setNow(Date.now()), 1000)
    return () => clearTimeout(timer)
  }, [seconds])

  function changeMode(next, message = '', wait = 0) {
    setNow(Date.now())
    if (next !== 'link') googleToken.current = null
    setOtp('')
    setMode(next)
    setNotice(message)
    setError('')
    if (wait) {
      const start = Date.now()
      setNow(start)
      setCooldowns(previous => ({
        ...previous,
        [next]: { email: email.trim().toLowerCase(), until: start + wait * 1000 },
      }))
    }
  }

  async function send(path, body) {
    if (pending.current) return
    pending.current = true
    setBusy(true)
    setNotice('')
    setError('')
    try {
      const data = await authRequest(path, body)
      if (path === 'login' || path === 'google') {
        if (!data.accessToken || !(Date.parse(data.expiresAt) > Date.now())) {
          throw new Error('Phiên đăng nhập không hợp lệ. Hãy kiểm tra giờ trên máy.')
        }
        onLogin(data)
      } else if (path === 'register' || path === 'resend-otp') {
        changeMode('verify', path === 'resend-otp' ? 'Hãy kiểm tra email và dùng mã mới nhất.' : '', 60)
      } else if (path === 'forgot-password') {
        changeMode('reset', 'Nếu tài khoản đủ điều kiện, bạn sẽ nhận được mã qua email.', 60)
      } else {
        changeMode('login', data.message)
      }
    } catch (err) {
      if (path === 'login' && err.code === 'EMAIL_NOT_VERIFIED') {
        changeMode('verify', 'Email chưa được xác thực. Nếu mã cũ đã hết hạn, hãy chọn Gửi lại OTP.')
      } else if (path === 'google' && err.code === 'GOOGLE_LINK_REQUIRED') {
        googleToken.current = body.idToken
        changeMode('link')
      } else {
        setError(err.message)
      }
    } finally {
      pending.current = false
      setBusy(false)
    }
  }

  function resend() {
    if (!emailInput.current.reportValidity()) return
    send(mode === 'verify' ? 'resend-otp' : 'forgot-password', { email })
  }

  function submit(event) {
    event.preventDefault()
    if (mode === 'forgot' && seconds > 0) return
    const body = Object.fromEntries(new FormData(event.currentTarget))
    if (mode === 'link') {
      return send('google', { idToken: googleToken.current, linkPassword: body.linkPassword })
    }
    const password = body.newPassword ?? body.password
    if (newPassword && password !== body.confirmPassword) return setError('Mật khẩu nhập lại không khớp.')
    if (newPassword && new TextEncoder().encode(password).length > 72) return setError('Mật khẩu vượt quá 72 byte UTF-8.')
    send(paths[mode], body)
  }

  const login = mode === 'login'
  const register = mode === 'register'
  const descriptions = {
    login: 'Chào mừng bạn quay lại StudyMate AI.',
    register: 'Tạo tài khoản và xác thực email bằng mã OTP.',
    verify: 'Nhập mã gồm 6 chữ số trong email đăng ký. Mã có hiệu lực 10 phút.',
    reset: 'Nhập mã OTP trong email và chọn mật khẩu mới. Mã có hiệu lực 10 phút.',
    forgot: 'Nhập email đã đăng ký để nhận mã đặt lại mật khẩu.',
    link: 'Nhập mật khẩu StudyMate AI của bạn một lần để liên kết với tài khoản Google vừa chọn.',
  }


  return (
    <main className="auth-shell">
      <div className="auth-panel">
        <aside>
          <div className="auth-logo"><span>✦</span> StudyMate <b>AI</b></div>
          <div className="auth-art">
            <svg viewBox="0 0 400 275" fill="none" aria-hidden="true">
              <circle cx="200" cy="144" r="122" fill="#ffffff0e" stroke="#ffffff30"/>
              <circle cx="200" cy="144" r="91" stroke="#ffffff45" strokeDasharray="3 7"/>
              <ellipse cx="200" cy="232" rx="134" ry="14" fill="#212079" opacity=".28"/>
              <path d="M58 131L190 157Q200 164 210 157L342 131L325 213L214 230Q200 241 186 230L75 213Z" fill="#262583" stroke="#a7aaff" strokeWidth="4"/>
              <path d="M200 222Q155 193 84 202L70 119Q138 104 200 151Q262 104 330 119L316 202Q245 193 200 222" fill="#c4cbff"/>
              <path d="M200 222Q162 184 95 191L83 104Q151 98 200 151" fill="white"/>
              <path d="M200 222Q238 184 305 191L317 104Q249 98 200 151" fill="#eff3ff"/>
              <path d="M109 128Q144 129 176 151M112 144Q140 144 162 158M291 128Q256 129 224 151M288 144Q260 144 238 158" stroke="#afb8ff" strokeWidth="5" strokeLinecap="round"/>
              <path d="M268 108L264 154L274 144L282 151L286 105Z" fill="#ffb858"/>
              <path d="M200 18Q207 66 251 73Q207 79 200 128Q193 79 149 73Q193 66 200 18" fill="#ffe39d"/>
              <path d="M114 49L119 62L133 67L119 72L114 85L109 72L95 67L109 62ZM312 43L318 60L335 66L318 72L312 89L306 72L289 66L306 60Z" fill="#b9f3ee"/>
              <circle cx="59" cy="91" r="5" fill="#ffd888"/><circle cx="355" cy="178" r="5" fill="#c0f7ed"/>
            </svg>
            <h2>Học theo cách của bạn.</h2>
            <p>Tóm tắt tài liệu, hỏi đáp với AI và luyện tập bằng những bài kiểm tra của riêng bạn.</p>
          </div>
        </aside>
        <section>
          <div className="auth-content">
            <h1>{titles[mode]}</h1>
            <p className="auth-desc">{descriptions[mode]}</p>
            {notice && <p role="status">{notice}</p>}
            <form key={mode} onSubmit={submit}>
              {register && <label>Họ và tên<input name="fullName" autoComplete="name" required minLength={2} maxLength={150} placeholder="Nguyễn Văn An" /></label>}
              {mode !== 'link' && <label>Email<input ref={emailInput} name="email" type="email" required maxLength={254} autoComplete="email" placeholder="ban@example.com"
                value={email} onChange={e => setEmail(e.target.value)} readOnly={busy} /></label>}
              {otpStep && <div>
                <label htmlFor="otp">Mã OTP</label>
                <div className="otp-cells">
                  <input id="otp" name="otp" value={otp} required inputMode="numeric" pattern="[0-9]{6}" autoComplete="one-time-code"
                    onChange={e => setOtp(e.target.value.replace(/\D/g, '').slice(0, 6))} />
                  {Array.from({ length: 6 }, (_, i) => <span aria-hidden="true" key={i} className={i === Math.min(5, otp.length) ? 'current' : ''}>{otp[i]}</span>)}
                </div>
                <div className="auth-row">Chưa nhận được mã?
                  <button type="button" disabled={busy || seconds > 0 || !email} onClick={resend}>Gửi lại OTP{seconds > 0 ? ' (' + seconds + 's)' : ''}</button>
                </div>
              </div>}
              {(login || newPassword || mode === 'link') && <Password name={mode === 'link' ? 'linkPassword' : mode === 'reset' ? 'newPassword' : 'password'}
                label={mode === 'reset' ? 'Mật khẩu mới' : mode === 'link' ? 'Mật khẩu StudyMate AI' : 'Mật khẩu'} fresh={newPassword} />}
              {newPassword && <Password name="confirmPassword" label="Xác nhận mật khẩu" fresh />}
              {(login || mode === 'link') && <div className="auth-forgot"><button type="button" disabled={busy} onClick={() => changeMode('forgot')}>Quên mật khẩu?</button></div>}
              {error && <p role="alert">{error}</p>}
              <button disabled={busy || (mode === 'forgot' && seconds > 0)} className="auth-submit">{busy ? 'Đang xử lý…' : mode === 'forgot' ? (seconds ? `Gửi lại sau ${seconds}s` : 'Gửi mã OTP') : titles[mode]}</button>
            </form>
            {(login || register) && <>
              <div className="auth-or">hoặc</div>
              <GoogleButton onToken={idToken => send('google', { idToken })} />
            </>}
            <footer>
              {login ? <>Chưa có tài khoản? <button type="button" disabled={busy} onClick={() => changeMode('register')}>Đăng ký</button></> : <>{register ? 'Đã có tài khoản? ' : ''}<button type="button" disabled={busy} onClick={() => changeMode('login')}>Đăng nhập</button></>}
              {mode === 'forgot' && <div><button type="button" disabled={busy} onClick={() => changeMode('reset')}>Đã có mã đặt lại mật khẩu</button></div>}
            </footer>
          </div>
        </section>
      </div>
    </main>
  )
}

function Password({ name, label, fresh }) {
  const [show, setShow] = useState(false)
  return <div>
    <label htmlFor={name}>{label}</label>
    <div className="auth-pass">
      <input id={name} name={name} type={show ? 'text' : 'password'} required minLength={fresh ? 8 : 1}
        autoComplete={fresh ? 'new-password' : 'current-password'} placeholder={name === 'confirmPassword' ? 'Nhập lại mật khẩu' : fresh ? 'Ít nhất 8 ký tự' : 'Nhập mật khẩu'} />
      <button type="button" aria-label={(show ? 'Ẩn ' : 'Hiện ') + label.toLowerCase()} onClick={() => setShow(!show)}>
        <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.7">
          <path d="M2 12Q12 -3 22 12Q12 27 2 12Z"/><circle cx="12" cy="12" r="3"/>{show && <path d="M3 3L21 21"/>}
        </svg>
      </button>
    </div>
  </div>
}
