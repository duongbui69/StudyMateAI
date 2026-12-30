import { StrictMode } from 'react'
import { createRoot } from 'react-dom/client'
import './index.css'
import App from './App.jsx'
import Login from './Login.jsx'

const isLogin = window.location.pathname === '/login'
if (isLogin) document.title = 'Đăng nhập | StudyMate AI'

createRoot(document.getElementById('root')).render(
  <StrictMode>
    {isLogin ? <Login /> : <App />}
  </StrictMode>,
)
