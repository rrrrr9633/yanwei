<template>
  <div class="shell">
    <header class="top">
      <div class="brand">
        <span class="mark">延</span>
        <span class="name">延伟电力</span>
      </div>
      <div class="who">{{ identity.name }}{{ identity.title ? ' · ' + identity.title : '' }}</div>
    </header>

    <aside class="rail">
      <nav>
        <section v-for="group in groups" :key="group.code" class="g">
          <h2>{{ group.name }}</h2>
          <router-link
            v-for="item in group.items"
            :key="item.code"
            :to="item.path"
            class="item"
            :class="{ on: current === item.code }"
          >
            <NavIcon :code="item.code" />
            <span>{{ item.name }}</span>
          </router-link>
        </section>
      </nav>
    </aside>

    <main class="stage">
      <div v-if="tabs.length" class="work-tabs">
        <button
          v-for="tab in tabs"
          :key="tab.key"
          type="button"
          class="work-tab"
          :class="{ on: tab.key === activeKey }"
          @click="router.push(tab.path)"
        >
          <span>{{ tab.title }}</span>
          <i v-if="tabs.length > 1" class="x" @click.stop="close(tab.key)">×</i>
        </button>
      </div>
      <div class="work-stack">
        <div
          v-for="tab in tabs"
          :key="tab.key"
          class="work-layer"
          :class="{ show: tab.key === activeKey }"
        >
          <component :is="paneOf(tab.path)" />
        </div>
      </div>
    </main>
  </div>
</template>

<script setup>
import { computed, provide, ref, watch } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import http from '../api/http'
import { FALLBACK_NAV } from '../data/navFallback'
import { identity, loadActor } from '../shell/identity'
import NavIcon from '../components/NavIcon.vue'
import { cacheKey, useWorkspace } from '../shell/workspace'

const route = useRoute()
const router = useRouter()
const tree = ref(FALLBACK_NAV)
provide('navTree', tree)
const groups = computed(() => tree.value.groups || [])
const { tabs, open, close } = useWorkspace(route, router, groups)
const activeKey = computed(() => cacheKey(route))
const current = computed(() => {
  const path = route.path
  for (const group of groups.value) {
    for (const item of group.items || []) {
      if (item.path === path) return item.code
      if (item.path !== '/' && path.startsWith(item.path + '/')) return item.code
    }
  }
  return String(route.params.code || '')
})

function paneOf(path) {
  const recs = router.resolve(path).matched
  if (recs.length < 2) return null
  return recs[recs.length - 1]?.components?.default
}

function landingPath(code) {
  for (const group of groups.value) {
    const hit = (group.items || []).find((item) => item.code === code)
    if (hit) return hit.path
  }
  return groups.value[0]?.items?.[0]?.path || '/'
}

function entryOf() {
  if (typeof route.query.entry === 'string' && route.query.entry) return route.query.entry
  const built = import.meta.env.VITE_ENTRY
  return typeof built === 'string' ? built : ''
}

async function load() {
  await loadActor()
  const entry = entryOf()
  try {
    tree.value = await http.get('/nav', { params: entry ? { entry } : {} })
  } catch {
    tree.value = FALLBACK_NAV
  }
  if (route.path === '/' && tree.value.landingCode) {
    router.replace(landingPath(tree.value.landingCode))
  }
}

watch(() => route.query.entry, load, { immediate: true })
watch(
  () => route.path,
  () => open(route),
  { immediate: true }
)
</script>
