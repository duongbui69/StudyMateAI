import { Title, btn, input } from '../ui'

export default function ProfilePage({ user, setUser, showToast }) {
  return (
    <form onSubmit={e => { e.preventDefault(); setUser(e.target.name.value); e.target.password.value = ''; showToast('Đã lưu hồ sơ') }} className="max-w-md space-y-3">
      <Title>Hồ sơ cá nhân</Title>
      <input name="name" required defaultValue={user} className={input} />
      <input name="password" type="password" minLength={6} placeholder="Mật khẩu mới (tùy chọn)" className={input} />
      <button className={btn}>Lưu thay đổi</button>
    </form>
  )
}
