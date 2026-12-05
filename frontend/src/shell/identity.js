import { reactive } from 'vue'
import http from '../api/http'
import { captureHandoff } from './handoff'

/** 当前操作人。有谷器跳转票则换成工作台账号，没有票时用本机演示人 */
export const identity = reactive({
  id: 'demo-li',
  name: '李技术',
  code: 'li-tech',
  title: '技术员',
  roles: ['admin'],
  entries: ['draw', 'order', 'qc', 'report', 'delivery'],
  admin: true,
  can: (action) => allow(identity, action)
})

function allow(actor, action) {
  if (actor.admin) return true
  if (!action) return true
  if (action === 'actors') return false
  return (actor.entries || []).includes(action)
}

function apply(me) {
  identity.id = me.goociUid || me.id || identity.id
  identity.name = me.name || '未命名'
  identity.code = me.goociUid || identity.id
  identity.title = me.title || ''
  identity.roles = me.roles || []
  identity.entries = me.entries || []
  identity.admin = !!me.admin
  identity.can = (action) => allow(identity, action)
}

export async function loadActor() {
  captureHandoff()
  try {
    apply(await http.get('/me'))
  } catch {
    /* 保持演示人 */
  }
  return identity
}
