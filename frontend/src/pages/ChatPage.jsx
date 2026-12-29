import { useState } from 'react'
import { Card, Title, Tabs, btn, input } from '../ui'

const summaries = {
  'Ngắn gọn': 'Chuẩn hóa giảm dư thừa; chỉ mục tăng tốc truy vấn; giao dịch tuân thủ ACID.',
  'Trung bình': 'Tài liệu gồm ba phần: chuẩn hóa lược đồ, lập chỉ mục và quản lý giao dịch đồng thời.',
  'Chi tiết': '1NF yêu cầu thuộc tính nguyên tố; 2NF bỏ phụ thuộc bộ phận; 3NF bỏ phụ thuộc bắc cầu. Clustered Index sắp xếp dữ liệu vật lý. ACID gồm nguyên tử, nhất quán, cô lập, bền vững.',
}

export default function ChatPage() {
  const [tab, setTab] = useState('Hỏi đáp')
  const [level, setLevel] = useState('Ngắn gọn')
  const [text, setText] = useState('')
  const [asked, setAsked] = useState([])
  function send(e) {
    e.preventDefault()
    if (text.trim()) setAsked([...asked, text.trim()])
    setText('')
  }
  return (
    <section className="space-y-4">
      <Title>Tóm tắt & Hỏi đáp AI</Title>
      <select className={input}><option>Giáo trình Cơ sở dữ liệu nâng cao.pdf</option><option>Slide Bài giảng Trí tuệ nhân tạo.pdf</option></select>
      <Tabs items={['Hỏi đáp', 'Tóm tắt']} value={tab} onChange={setTab} />
      {tab === 'Tóm tắt' ? <><Tabs items={Object.keys(summaries)} value={level} onChange={setLevel} /><Card>{summaries[level]}</Card></> : <>
        <Card className="min-h-64 space-y-3 text-sm">
          {asked.length === 0 && <p className="text-slate-500">Hãy đặt câu hỏi về tài liệu.</p>}
          {asked.map((q, i) => <div key={i} className="space-y-2"><p className="ml-auto w-fit bg-primary-600 text-white p-3 rounded-2xl">{q}</p><p className="w-fit bg-slate-100 p-3 rounded-2xl">Câu trả lời mẫu (chưa nối AI). <i>Nguồn: trang 18</i></p></div>)}
        </Card>
        <form onSubmit={send} className="flex gap-2"><input value={text} onChange={e => setText(e.target.value)} placeholder="Nhập câu hỏi..." className={input} /><button className={btn}>Gửi</button></form>
        <Card className="text-sm"><h3 className="font-bold">Lịch sử hỏi đáp</h3>{asked.map((q, i) => <p key={i}>{q}</p>)}</Card>
      </>}
    </section>
  )
}
