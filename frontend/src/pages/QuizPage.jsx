import { useState } from 'react'
import { quiz } from '../data/quiz'

export default function QuizPage({ showToast }) {
  const [answers, setAnswers] = useState({})
  const [done, setDone] = useState(false)
  const correct = quiz.filter((item, i) => answers[i] === item.ans).length
  const score = ((correct / quiz.length) * 10).toFixed(1)

  return (
    <section className="space-y-5">
      <h2 className="text-2xl font-bold">Kiểm tra & Đánh giá {done && <span className="text-emerald-600">• {score}/10</span>}</h2>
      {quiz.map((item, i) => (
        <div key={item.q} className="bg-white p-5 rounded-2xl border border-slate-200 space-y-2">
          <p className="font-semibold">Câu {i + 1}: {item.q}</p>
          {item.opts.map((opt, j) => (
            <label key={opt} className={`flex gap-3 p-3 rounded-xl border text-sm ${done && j === item.ans ? 'border-emerald-500 bg-emerald-50' : 'border-slate-200'}`}>
              <input type="radio" name={`q${i}`} disabled={done} checked={answers[i] === j} onChange={() => setAnswers({ ...answers, [i]: j })} />{opt}
            </label>
          ))}
        </div>
      ))}
      <div className="flex justify-end gap-3">
        <button onClick={() => { setAnswers({}); setDone(false) }} className="px-4 py-2.5 bg-slate-100 rounded-xl text-sm">Làm lại</button>
        <button onClick={() => { setDone(true); showToast(`Điểm của bạn: ${score}/10`) }} className="px-6 py-2.5 bg-primary-600 text-white rounded-xl text-sm font-semibold">Nộp bài</button>
      </div>
    </section>
  )
}
