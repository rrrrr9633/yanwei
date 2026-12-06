import axios from 'axios'
import { handoffToken } from '../shell/handoff'

const http = axios.create({
  baseURL: `${import.meta.env.BASE_URL}api`,
  timeout: 8000
})

http.interceptors.request.use((config) => {
  const token = handoffToken()
  if (token) config.headers['X-Yanwei-Handoff'] = token
  return config
})

http.interceptors.response.use((res) => {
  const body = res.data
  if (body && typeof body === 'object' && 'code' in body) {
    if (body.code !== 0) return Promise.reject(new Error(body.message || '请求失败'))
    return body.data
  }
  return body
})

export default http
