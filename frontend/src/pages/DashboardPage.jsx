import { Card } from '../ui'

const stats = [
  ['Tài liệu đã tải', '18', '', 'fa-arrow-trend-up', '+3 tuần này', 'text-emerald-600', 'fa-file-lines', 'bg-indigo-50 text-primary-600'],
  ['Bài kiểm tra', '24', '', 'fa-check-double', 'Hoàn thành 100%', 'text-emerald-600', 'fa-pen-to-square', 'bg-emerald-50 text-emerald-600'],
  ['Điểm trung bình', '8.4', '/10', 'fa-star', '+0.6 so với tháng trước', 'text-amber-600', 'fa-award', 'bg-amber-50 text-amber-600'],
  ['Chuỗi ngày học', '12', ' ngày', 'fa-fire', 'Đang giữ phong độ!', 'text-rose-500', 'fa-fire-flame-curved', 'bg-rose-50 text-rose-500'],
]
const scores = [['T2', 7.5], ['T3', 8], ['T4', 7.8], ['T5', 8.5], ['T6', 8.2], ['T7', 9], ['CN', 8.8]]
const topics = [['CSDL (58%)', 'bg-rose-500'], ['Ngữ pháp B2 (62%)', 'bg-amber-500'], ['AI & RAG (88%)', 'bg-indigo-600'], ['Thuật toán (85%)', 'bg-emerald-500']]
const reviews = [
  ['Chuẩn hóa CSDL (1NF, 2NF, 3NF)', 'Đến hạn lặp lại • Lần 3 • 12 câu hỏi', 'bg-rose-500', 'Ôn ngay', 'quiz'],
  ['Flashcard Từ vựng IELTS Academic', 'Đến hạn lặp lại • 20 thẻ từ mới', 'bg-amber-500', 'Mở thẻ', 'language'],
  ['Giải thuật tìm kiếm RAG & Embedding', 'Gợi ý đọc tóm tắt • 5 phút', 'bg-emerald-500', 'Xem tóm tắt', 'chat'],
]
const questions = [
  ['Cơ sở dữ liệu', 'bg-rose-100 text-rose-700', 'Giải thích sự khác nhau giữa dạng chuẩn 2NF và 3NF trong thiết kế CSDL kèm ví dụ.'],
  ['Ngữ pháp B2', 'bg-amber-100 text-amber-700', 'Phân biệt cấu trúc câu điều kiện loại 2 và loại 3 kèm bài tập ứng dụng.'],
  ['AI & Học máy', 'bg-indigo-100 text-primary-700', 'Làm thế nào để tối ưu độ chính xác khi truy vấn RAG trên tài liệu PDF dài?'],
]

export default function DashboardPage({ go, user }) {
  return (
    <section className="space-y-6">
      <div className="flex flex-wrap items-center justify-between gap-4">
        <div><h2 className="text-2xl font-bold">Xin chào, {user}! 👋</h2><p className="text-sm text-slate-500 mt-1">Theo dõi tiến độ học tập, lỗ hổng kiến thức và lịch ôn tập ngắt quãng hôm nay.</p></div>
        <div className="flex gap-2">
          <button onClick={() => go('documents')} className="px-4 py-2 bg-white border border-slate-200 rounded-xl text-sm font-medium"><i className="fa-solid fa-upload mr-2 text-primary-600" />Tải tài liệu</button>
          <button onClick={() => go('quiz')} className="px-4 py-2 bg-primary-600 text-white rounded-xl text-sm font-medium"><i className="fa-solid fa-wand-magic-sparkles mr-2" />Tạo đề ôn tập</button>
        </div>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-4">
        {stats.map(([label, value, unit, small, note, color, icon, box]) => (
          <Card key={label} className="flex justify-between items-center">
            <div><p className="text-xs text-slate-500">{label}</p><p className="text-2xl font-bold mt-1">{value}<span className="text-sm font-normal text-slate-400">{unit}</span></p><p className={`text-xs mt-1 font-medium ${color}`}><i className={`fa-solid ${small} mr-1`} />{note}</p></div>
            <div className={`w-12 h-12 shrink-0 rounded-2xl flex items-center justify-center text-xl ${box}`}><i className={`fa-solid ${icon}`} /></div>
          </Card>
        ))}
      </div>

      <div className="grid lg:grid-cols-3 gap-6">
        <Card className="lg:col-span-2">
          <div className="flex justify-between"><div><h3 className="font-bold">Biểu đồ tiến độ học tập</h3><p className="text-xs text-slate-500">Điểm trung bình các bài kiểm tra 7 ngày gần đây</p></div><span className="h-fit text-xs px-2.5 py-1 rounded-lg bg-primary-50 text-primary-700">Tuần này</span></div>
          <div className="flex gap-2 mt-6 text-xs text-slate-500">
            <div className="h-64 flex flex-col justify-between -my-2">{[10, 9, 8, 7, 6, 5, 4, 3, 2, 1, 0].map(n => <span key={n} className="h-4 text-right">{n}</span>)}</div>
            <div className="flex-1">
              <div className="h-64 flex items-end border-b border-slate-200">{scores.map(([d, s]) => <div key={d} title={`${d}: ${s}`} className="flex-1 h-full flex items-end justify-center"><div className="w-7 rounded-t-lg bg-primary-600" style={{ height: `${s * 10}%` }} /></div>)}</div>
              <div className="flex mt-3">{scores.map(([d]) => <span key={d} className="flex-1 text-center">{d}</span>)}</div>
            </div>
          </div>
        </Card>
        <Card>
          <h3 className="font-bold">Phát hiện phần yếu</h3><p className="text-xs text-slate-500">Tỷ lệ trả lời đúng theo chủ đề</p>
          <div className="w-48 h-48 mx-auto my-4 rounded-full flex items-center justify-center" style={{ background: 'conic-gradient(#f43f5e 0 19.8%, #f59e0b 0 41%, #4f46e5 0 71%, #10b981 0)' }}><div className="w-32 h-32 rounded-full bg-white" /></div>
          <div className="flex flex-wrap justify-center gap-x-3 gap-y-1 text-[11px] text-slate-500">{topics.map(([t, c]) => <span key={t}><i className={`inline-block w-2.5 h-2.5 mr-1 ${c}`} />{t}</span>)}</div>
          <p className="mt-4 p-3 rounded-xl bg-rose-50 text-xs text-rose-700 leading-relaxed"><i className="fa-solid fa-triangle-exclamation mr-2" />Bạn đang yếu phần <b>Cơ sở dữ liệu (58%)</b> và <b>Ngữ pháp B2 (62%)</b>. Hãy ưu tiên ôn tập hôm nay.</p>
        </Card>
      </div>

      <div className="grid lg:grid-cols-2 gap-6">
        <Card className="space-y-3">
          <div className="flex justify-between"><h3 className="font-bold"><i className="fa-solid fa-calendar-check mr-2 text-primary-600" />Lịch ôn ngắt quãng hôm nay</h3><span className="text-xs text-slate-500">Thuật toán SM-2</span></div>
          {reviews.map(([name, note, dot, action, to], i) => (
            <div key={name} className="flex items-center gap-3 p-3.5 rounded-xl bg-slate-50">
              <span className={`w-2.5 h-2.5 rounded-full ${dot}`} />
              <div className="flex-1"><p className="text-sm font-semibold">{name}</p><p className="text-xs text-slate-500">{note}</p></div>
              <button onClick={() => go(to)} className={`px-3 py-1.5 rounded-lg text-xs font-medium ${i === 0 ? 'bg-primary-600 text-white' : 'bg-white border border-slate-200'}`}>{action}</button>
            </div>
          ))}
        </Card>
        <Card className="space-y-3">
          <h3 className="font-bold"><i className="fa-solid fa-lightbulb mr-2 text-amber-500" />Gợi ý câu hỏi theo phần yếu</h3>
          {questions.map(([tag, color, text]) => (
            <button key={tag} onClick={() => go('chat')} className="block w-full text-left p-3.5 rounded-xl border border-slate-200 hover:border-indigo-400">
              <span className="flex justify-between"><span className={`text-[11px] font-semibold px-2 py-0.5 rounded ${color}`}>{tag}</span><i className="fa-solid fa-arrow-right text-xs text-slate-400" /></span>
              <span className="block mt-1 text-sm font-medium">{text}</span>
            </button>
          ))}
        </Card>
      </div>
    </section>
  )
}
