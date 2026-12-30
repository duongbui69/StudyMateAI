import { Title, Card } from '../ui'

export default function ProfilePage({ user, email }) {
  return (
    <section className="max-w-md space-y-3">
      <Title>Hồ sơ cá nhân</Title>
      <Card>
        <p className="font-semibold">{user}</p>
        <p className="text-sm text-slate-600">{email}</p>
      </Card>
    </section>
  )
}
