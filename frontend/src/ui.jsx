export const btn = 'px-4 py-2 rounded-xl bg-primary-600 text-white text-sm font-semibold'
export const input = 'w-full px-3 py-2.5 bg-white border border-slate-200 rounded-xl text-sm'
export const Card = ({ className = '', children }) => <div className={`bg-white p-5 rounded-2xl border border-slate-200 ${className}`}>{children}</div>
export const Title = ({ children }) => <h2 className="text-2xl font-bold">{children}</h2>
export const Tabs = ({ items, value, onChange }) => (
  <div className="flex flex-wrap gap-2">{items.map(t => <button key={t} onClick={() => onChange(t)} className={value === t ? btn : 'px-4 py-2 rounded-xl bg-white border border-slate-200 text-sm'}>{t}</button>)}</div>
)
export const Table = ({ head, rows }) => (
  <Card className="overflow-x-auto"><table className="w-full text-sm text-left">
    <thead><tr>{head.map(h => <th key={h} className="py-2 pr-4 text-slate-500">{h}</th>)}</tr></thead>
    <tbody>{rows.map((r, i) => <tr key={i} className="border-t border-slate-100">{r.map((c, j) => <td key={j} className="py-2.5 pr-4">{c}</td>)}</tr>)}</tbody>
  </table></Card>
)
