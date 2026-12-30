import { useState } from 'react'
import { Card, Title, Tabs, Table, btn } from '../ui'

const words = [['Ubiquitous', 'Có mặt khắp nơi'], ['Pragmatic', 'Thực tế'], ['Resilient', 'Kiên cường'], ['Coherent', 'Mạch lạc']]
const grammar = [['Điều kiện loại 3', 'If + had + V3, would have + V3'], ['Rút gọn mệnh đề quan hệ', 'V-ing / V3']]

export default function LanguagePage({ showToast }) {
  const [tab, setTab] = useState('Từ vựng')
  const [i, setI] = useState(0)
  const [flip, setFlip] = useState(false)
  return (
    <section className="space-y-4">
      <Title>Học ngoại ngữ</Title>
      <Tabs items={['Từ vựng', 'Ngữ pháp', 'Flashcard', 'Bài tập']} value={tab} onChange={setTab} />
      {tab === 'Từ vựng' && <Table head={['Từ', 'Nghĩa']} rows={words} />}
      {tab === 'Ngữ pháp' && <Table head={['Chủ điểm', 'Cấu trúc']} rows={grammar} />}
      {tab === 'Flashcard' && <div className="max-w-md space-y-3">
        <button onClick={() => setFlip(!flip)} className="w-full h-56 rounded-3xl bg-white border-2 border-indigo-200 text-3xl font-bold">{words[i][flip ? 1 : 0]}</button>
        <button onClick={() => { setI((i + 1) % words.length); setFlip(false) }} className={`${btn} w-full`}>Thẻ tiếp theo</button>
      </div>}
      {tab === 'Bài tập' && <Card className="space-y-2"><p className="font-bold">"Resilient" nghĩa là gì?</p>
        {['Dễ tổn thương', 'Kiên cường', 'Mơ hồ'].map(o => <button key={o} onClick={() => showToast(o === 'Kiên cường' ? 'Chính xác!' : 'Chưa đúng')} className="block w-full text-left p-3 border border-slate-200 rounded-xl">{o}</button>)}
      </Card>}
    </section>
  )
}
