import { useState } from 'react'
import { Card, Title, Tabs, btn, input } from '../ui'

const steps = { 'Kịch bản slide': 'Slide 1: Chuẩn hóa dữ liệu. Slide 2: Dạng chuẩn 3NF.', 'Giọng đọc TTS': '', 'Phụ đề': 'Tự động đồng bộ phụ đề .SRT theo giọng đọc.', 'Xuất video': 'Ghép slide, giọng đọc và phụ đề bằng FFmpeg.' }

export default function VideoPage({ showToast }) {
  const [step, setStep] = useState('Kịch bản slide')
  return (
    <section className="space-y-4">
      <Title>Video bài giảng</Title>
      <Tabs items={Object.keys(steps)} value={step} onChange={setStep} />
      <Card className="space-y-3">
        {step === 'Giọng đọc TTS' ? <select className={input}><option>Giọng nữ miền Bắc</option><option>Giọng nam miền Nam</option><option>English (US)</option></select> : <p>{steps[step]}</p>}
        <button onClick={() => showToast('Đang xuất video (mô phỏng)')} className={btn}>Xuất video</button>
      </Card>
      <Card className="flex justify-between items-center text-sm">Tổng quan về RAG.mp4 • 05:20<button onClick={() => showToast('Đang tải xuống (mô phỏng)')} className={btn}>Tải về</button></Card>
    </section>
  )
}
