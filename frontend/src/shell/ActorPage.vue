<template>
  <section class="qc-page">
    <div class="qc-hd">
      <h1>身份权限</h1>
      <span class="muted">账号在谷器工作台，这里只配能进哪些入口</span>
      <div class="sp">
        <button class="qc-btn primary" :disabled="!identity.admin" @click="save">保存</button>
      </div>
    </div>
    <div class="qc-hint">
      人不在本系统登录。从工作台点图文档 / 质量检验 / 订单管理 / 报告生成器跳进来后，会出现在右侧。
      第一个进来的人自动是管理员。没配角色的人进得来，左侧没有业务菜单。
    </div>

    <div class="qc-split">
      <div class="qc-box">
        <h4>角色</h4>
        <div class="qc-tbl" style="border:none;border-radius:0">
          <table>
            <thead>
              <tr>
                <th>角色</th>
                <th v-for="entry in ENTRIES" :key="entry.code">{{ entry.name }}</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="role in roles" :key="role.code">
                <td>{{ role.name }}{{ role.admin ? '（全开）' : '' }}</td>
                <td v-for="entry in ENTRIES" :key="entry.code">
                  <input
                    type="checkbox"
                    :checked="role.admin || role.entries.includes(entry.code)"
                    :disabled="role.admin || !identity.admin"
                    @change="toggleEntry(role, entry.code, $event.target.checked)"
                  >
                </td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>

      <div class="qc-box">
        <h4>从工作台进来的人</h4>
        <div class="qc-tbl" style="border:none;border-radius:0">
          <table>
            <thead>
              <tr>
                <th>姓名</th>
                <th>手机</th>
                <th>职务</th>
                <th>角色</th>
              </tr>
            </thead>
            <tbody>
              <tr v-for="row in people" :key="row.id">
                <td>{{ row.name }}</td>
                <td>{{ row.mobile || '—' }}</td>
                <td>{{ row.title || '—' }}</td>
                <td>
                  <label v-for="role in roles" :key="role.code" style="margin-right:10px">
                    <input
                      type="checkbox"
                      :checked="row.roles.includes(role.code)"
                      :disabled="!identity.admin"
                      @change="toggleRole(row, role.code, $event.target.checked)"
                    >
                    {{ role.name }}
                  </label>
                </td>
              </tr>
              <tr v-if="!people.length">
                <td colspan="4" class="empty">还没有人从谷器工作台跳进来</td>
              </tr>
            </tbody>
          </table>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup>
import { onMounted, ref } from 'vue'
import http from '../api/http'
import { identity } from './identity'
import '../packages/qc/qc.css'

const ENTRIES = [
  { code: 'draw', name: '图文档' },
  { code: 'order', name: '订单' },
  { code: 'qc', name: '质检' },
  { code: 'report', name: '报告' },
  { code: 'delivery', name: '发货' }
]

const roles = ref([])
const people = ref([])

function toggleEntry(role, code, on) {
  const set = new Set(role.entries)
  if (on) set.add(code)
  else set.delete(code)
  role.entries = [...set]
}

function toggleRole(row, code, on) {
  const set = new Set(row.roles)
  if (on) set.add(code)
  else set.delete(code)
  row.roles = [...set]
}

async function load() {
  if (!identity.admin) return
  try {
    roles.value = await http.get('/roles')
    people.value = await http.get('/actors')
  } catch {
    roles.value = []
    people.value = []
  }
}

async function save() {
  for (const role of roles.value) {
    await http.put(`/roles/${role.id}`, { name: role.name, entries: role.entries })
  }
  for (const row of people.value) {
    await http.put(`/actors/${row.id}/roles`, { roleCodes: row.roles })
  }
  await load()
}

onMounted(load)
</script>
