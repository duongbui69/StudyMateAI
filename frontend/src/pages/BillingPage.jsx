import { useState } from 'react'
import { Card, Title, Table, btn } from '../ui'

const plans = [['Free', '0đ', '5 tài liệu, 50 lượt hỏi/tháng'], ['Pro', '99.000đ', '50 tài liệu, 1.000 lượt hỏi, 60 phút video'], ['Premium', '199.000đ', 'Không giới hạn tài liệu, 300 phút video']]

export default function BillingPage({ showToast }) {
  const [pay, setPay] = useState(null)
  return (
    <section className="space-y-4">
      <Title>Gói dịch vụ & Thanh toán</Title>
      <Card>Hạn mức: 18/50 tài liệu • 320/1000 lượt hỏi • 45/60 phút video</Card>
      <div className="grid md:grid-cols-3 gap-4">{plans.map(p => <Card key={p[0]} className="space-y-2"><h3 className="font-bold">{p[0]}</h3><p className="text-2xl font-bold">{p[1]}</p><p className="text-sm text-slate-500">{p[2]}</p>{p[0] !== 'Free' && <button onClick={() => setPay(p)} className={btn}>Mua qua VNPay</button>}</Card>)}</div>
      {pay && <Card className="text-center space-y-3"><i className="fa-solid fa-qrcode text-8xl" /><p>Gói {pay[0]} • {pay[1]}</p>
        <button onClick={() => { setPay(null); showToast('Thanh toán thành công (mô phỏng)') }} className={btn}>Xác nhận đã thanh toán</button> <button onClick={() => setPay(null)}>Hủy</button></Card>}
      <Table head={['Mã giao dịch', 'Gói', 'Số tiền', 'Ngày']} rows={[['VNP14029384', 'Pro', '99.000đ', '01/12/2026']]} />
    </section>
  )
}
