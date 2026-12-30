import { useState } from 'react'
import { Title, Tabs, Table } from '../ui'

const data = {
  'Thống kê': [['Chỉ số', 'Giá trị'], [['Người dùng', '4.820'], ['Doanh thu tháng', '84,5 triệu'], ['Tài liệu xử lý', '19.412']]],
  'Người dùng': [['Tên', 'Email', 'Gói'], [['Nguyễn Minh', 'minh.nguyen@edu.vn', 'Pro'], ['Trần Thảo Vy', 'vy.tran@gmail.com', 'Premium']]],
  'Tài liệu': [['Tài liệu', 'Trạng thái'], [['CSDL nâng cao.pdf', 'Hợp lệ']]],
  'Gói dịch vụ': [['Gói', 'Giá'], [['Free', '0đ'], ['Pro', '99.000đ'], ['Premium', '199.000đ']]],
  'Giao dịch': [['Mã', 'Số tiền', 'Trạng thái'], [['VNP14029384', '99.000đ', 'Thành công']]],
}

export default function AdminPage() {
  const [tab, setTab] = useState('Thống kê')
  return <section className="space-y-4"><Title>Quản trị hệ thống</Title><Tabs items={Object.keys(data)} value={tab} onChange={setTab} /><Table head={data[tab][0]} rows={data[tab][1]} /></section>
}
