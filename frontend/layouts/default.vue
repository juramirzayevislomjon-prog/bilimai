<script setup lang="ts">
import { Bell, Bot, ChevronRight, LogOut, Menu, Moon, PanelLeftClose, PanelLeftOpen, Search, Sparkles, Sun, X } from 'lucide-vue-next'

const auth = useAuth()
const nav = useNav()
const route = useRoute()
const { theme, toggle } = useTheme()
const collapsed = useState('sb-collapsed', () => localStorage.getItem('bilim-sb') === '1')
const mobileOpen = ref(false)
const paletteOpen = useState('palette-open', () => false)

watch(collapsed, (v) => localStorage.setItem('bilim-sb', v ? '1' : '0'))
watch(() => route.fullPath, () => (mobileOpen.value = false))

const allItems = computed(() => nav.value.flatMap((s) => s.items.map((i) => ({ ...i, section: s.title }))))
function isActive(to: string) {
  if (route.path === to) return true
  return route.path.startsWith(to + '/') && !allItems.value.some((i) => i.to !== to && i.to.length > to.length && route.path.startsWith(i.to))
}
const current = computed(() => allItems.value.find((i) => isActive(i.to)))

function onKey(e: KeyboardEvent) {
  if ((e.metaKey || e.ctrlKey) && e.key.toLowerCase() === 'k') {
    e.preventDefault()
    paletteOpen.value = !paletteOpen.value
  }
}
onMounted(() => window.addEventListener('keydown', onKey))
onBeforeUnmount(() => window.removeEventListener('keydown', onKey))
</script>

<template>
  <div class="shell" :class="{ collapsed, 'mobile-open': mobileOpen }">
    <aside class="sidebar">
      <NuxtLink to="/dashboard" class="brand">
        <div class="brand-mark"><Sparkles :size="20" /></div>
        <div class="brand-text">BILIM AI<small>aqlli ta’lim ekotizimi</small></div>
      </NuxtLink>

      <nav>
        <template v-for="s in nav" :key="s.title">
          <div class="nav-section">{{ s.title }}</div>
          <NuxtLink v-for="i in s.items" :key="i.to" :to="i.to" class="nav-item" :class="{ active: isActive(i.to) }" :title="collapsed ? i.label : undefined">
            <component :is="i.icon" :size="19" :stroke-width="2" />
            <span>{{ i.label }}</span>
            <span v-if="i.badge" class="count">{{ i.badge }}</span>
          </NuxtLink>
        </template>
      </nav>

      <div v-if="auth.user.value?.role !== 'parent'" class="ai-promo">
        <Bot :size="22" />
        <b>AI yordamchi</b>
        <p>Istalgan mavzuni sodda tilda tushuntirib beradi.</p>
        <NuxtLink to="/assistant" class="btn btn-sm">Savol berish <ChevronRight :size="14" /></NuxtLink>
      </div>

      <div v-if="auth.user.value" class="user-card">
        <NuxtLink to="/profile" class="row nowrap grow" style="gap: 10px; color: inherit">
          <img v-if="auth.user.value.avatar_url" :src="auth.user.value.avatar_url" class="avatar" alt="" />
          <div v-else class="avatar">{{ initials(auth.user.value.full_name || auth.user.value.username) }}</div>
          <div class="user-meta">
            <b class="truncate">{{ auth.user.value.full_name || auth.user.value.username }}</b>
            <span class="xs muted">{{ ROLE_NAMES[auth.user.value.role] }}</span>
          </div>
        </NuxtLink>
        <button class="btn btn-ghost btn-icon user-meta" style="flex: 0" title="Chiqish" @click="auth.logout()"><LogOut :size="17" /></button>
      </div>
    </aside>
    <Transition name="fade"><div v-if="mobileOpen" class="backdrop" @click="mobileOpen = false" /></Transition>

    <div class="content">
      <header class="topbar">
        <button class="icon-btn mobile-only" @click="mobileOpen = !mobileOpen"><component :is="mobileOpen ? X : Menu" :size="19" /></button>
        <button class="icon-btn desktop-only" :title="collapsed ? 'Menyuni ochish' : 'Menyuni yig‘ish'" @click="collapsed = !collapsed">
          <component :is="collapsed ? PanelLeftOpen : PanelLeftClose" :size="18" />
        </button>
        <div class="crumbs desktop-only">
          <span>{{ current?.section || 'BILIM AI' }}</span>
          <ChevronRight :size="14" />
          <b>{{ current?.label || '' }}</b>
        </div>
        <AiStatusBadge style="margin-left: auto" />
        <button class="search-btn" style="margin-left: 0" @click="paletteOpen = true">
          <Search :size="16" /><span>Qidirish yoki o‘tish…</span><kbd>⌘K</kbd>
        </button>
        <button class="icon-btn" :title="theme === 'dark' ? 'Yorug‘ rejim' : 'Qorong‘i rejim'" @click="toggle">
          <Transition name="fade" mode="out-in"><component :is="theme === 'dark' ? Sun : Moon" :key="theme" :size="18" /></Transition>
        </button>
        <NotificationsBell />
      </header>
      <main class="main"><slot /></main>
    </div>
    <CommandPalette />
    <ConfirmDialog />
    <Toaster />
  </div>
</template>
