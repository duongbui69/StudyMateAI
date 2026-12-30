export async function authRequest(path, body) {
  let response
  try {
    response = await fetch('/api/auth/' + path, body ? {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify(body),
    } : {})
  } catch {
    throw new Error('Không kết nối được máy chủ. Hãy kiểm tra kết nối mạng.')
  }

  const data = await response.json().catch(() => null)
  if (response.status === 429) throw new Error(data?.message || 'Vui lòng thử lại sau một phút.')
  if (!data) throw new Error('API không phản hồi. Hãy kiểm tra backend.')
  if (!response.ok) {
    const validation = Object.values(data.errors || {}).flat()[0]
    const error = new Error(data.message || validation || data.detail || 'Không thể thực hiện yêu cầu.')
    error.code = data.code
    throw error
  }
  return data
}
