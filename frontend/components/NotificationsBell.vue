<script setup lang="ts">
import { Bell, BellOff, FileClock, HeartHandshake, Hourglass } from 'lucide-vue-next'

const auth = useAuth()
const { api } = useApi()
const open = ref(false)
const items = ref<{ icon: any; tone: string; title: string; text: string; to: string; at?: string }[]>([])
const pendingLinks = useState<number>('pending-links', () => 0)
const root = ref<HTMLElement | null>(null)

async function load() {
  const role = auth.user.value?.role
  try {
    if (role === 'student') {
      const links = (await api('/student/link-requests/')).filter((l: any) => l.status === 'pending')
      pendingLinks.value = links.length
      items.value = links.map((l: any) => ({
        icon: HeartHandshake, tone: 'tone-violet', title: `${l.parent.full_name || l.parent.username} bog‘lanmoqchi`,
        text: `${l.relation || 'Ota-ona'} — akademik natijalaringizni ko‘rish uchun ruxsat so‘ramoqda`, to: '/student/parents', at: l.created_at,
      }))
    } else if (role === 'teacher') {
      const drafts = (await api('/quizzes/')).filter((q: any) => q.status === 'draft')
      items.value = drafts.map((q: any) => ({
        icon: FileClock, tone: 'tone-amber', title: 'Test e’lon qilinmagan', text: `“${q.title}” qoralama holatida`,
        to: `/teacher/quizzes/${q.id}`, at: q.created_at,
      }))
    } else if (role === 'parent') {
      const links = (await api('/parent/links/')).filter((l: any) => l.status === 'pending')
      items.value = links.map((l: any) => ({
        icon: Hourglass, tone: 'tone-blue', title: 'Tasdiq kutilmoqda', text: `${l.student.full_name || l.student.username} so‘rovingizni hali tasdiqlamadi`,
        to: '/parent', at: l.created_at,
      }))
    }
  } catch {}
}

function outside(e: MouseEvent) {
  if (root.value && !root.value.contains(e.target as Node)) open.value = false
}
onMounted(() => {
  load()
  document.addEventListener('click', outside)
})
onBeforeUnmount(() => document.removeEventListener('click', outside))
const route = useRoute()
watch(() => route.path, () => { open.value = false; load() })
</script>

<template>
  <div ref="root" style="position: relative">
    <button class="icon-btn" title="Bildirishnomalar" @click="open = !open">
      <Bell :size="18" />
      <span v-if="items.length" class="dot" />
    </button>
    <Transition name="fade">
      <div v-if="open" class="dropdown">
        <div class="dropdown-head"><span>Bildirishnomalar</span><span v-if="items.length" class="badge">{{ items.length }}</span></div>
        <NuxtLink v-for="(n, i) in items" :key="i" :to="n.to" class="dd-item" @click="open = false">
          <div class="li-ic" :class="n.tone" style="width: 36px; height: 36px"><component :is="n.icon" :size="17" /></div>
          <div class="grow">
            <b class="small" style="display: block">{{ n.title }}</b>
            <span class="xs muted">{{ n.text }}</span>
            <div class="xs muted" style="opacity: .7">{{ relTime(n.at) }}</div>
          </div>
        </NuxtLink>
        <EmptyState v-if="!items.length" :icon="BellOff" title="Hammasi joyida" text="Yangi bildirishnoma yo‘q" />
      </div>
    </Transition>
  </div>
</template>
