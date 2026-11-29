import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// 生产构建由 Gin 同域托管；开发时把 /api 代理到本机 Gin
export default defineConfig({
  plugins: [react()],
  server: {
    host: '127.0.0.1',
    port: 5173,
    proxy: {
      '/api': 'http://127.0.0.1:8080',
      '/health': 'http://127.0.0.1:8080',
    },
  },
})
