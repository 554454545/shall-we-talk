import { useState } from 'react'

export default function App() {
  const [message, setMessage] = useState('')
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState('')

  async function fetchHello() {
    setLoading(true)
    setError('')
    try {
      const res = await fetch('/api/hello')
      if (!res.ok) {
        throw new Error('请求失败：' + res.status)
      }
      const data = await res.json()
      setMessage(data.message || '（没有返回 message 字段）')
    } catch (err) {
      setMessage('')
      setError(err.message || '请求失败')
    } finally {
      setLoading(false)
    }
  }

  return (
    <main className="page">
      <h1>最小前后端示例</h1>
      <p>点击按钮，向 Gin 接口 GET /api/hello 发起请求。</p>
      <button type="button" onClick={fetchHello} disabled={loading}>
        {loading ? '请求中…' : '向后端问好'}
      </button>
      {message ? <p className="result">{message}</p> : null}
      {error ? <p className="error">{error}</p> : null}
    </main>
  )
}
