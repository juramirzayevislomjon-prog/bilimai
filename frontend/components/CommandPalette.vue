<script setup lang="ts">
import { ArrowRight, CornerDownLeft, LogOut, Moon, Search, Sun } from 'lucide-vue-next'

const open = useState('palette-open', () => false)
const nav = useNav()
const auth = useAuth()
const { theme, toggle } = useTheme()
const q = ref('')
const idx = ref(0)
const input = ref<HTMLInputElement | null>(null)

const items = computed(() => {
  const list = [
    ...nav.value.flatMap((s) => s.items.map((i) => ({ group: s.title, label: i.label, desc: i.desc, icon: i.icon, run: () => navigateTo(i.to) }))),
    { group: 'Amallar', label: theme.value === 'dark' ? 'Yorug‘ rejimga o‘tish' : 'Qorong‘i rejimga o‘tish', desc: 'Interfeys mavzusi', icon: theme.value === 'dark' ? Sun : Moon, run: toggle },
    { group: 'Amallar', label: 'Tizimdan chiqish', desc: 'Sessiyani yakunlash', icon: LogOut, run: auth.logout },
  ]
  const s = q.value.trim().toLowerCase()
  return s ? list.filter((i) => `${i.label} ${i.desc}`.toLowerCase().includes(s)) : list
})

watch(open, async (v) => {
  if (v) {
    q.value = ''
    idx.value = 0
    await nextTick()
    input.value?.focus()
  }
})
watch(q, () => (idx.value = 0))

function run(i: number) {
  const it = items.value[i]
  if (!it) return
  open.value = false
  it.run()
}
function onKey(e: KeyboardEvent) {
  if (e.key === 'ArrowDown') { e.preventDefault(); idx.value = (idx.value + 1) % Math.max(items.value.length, 1) }
  else if (e.key === 'ArrowUp') { e.preventDefault(); idx.value = (idx.value - 1 + items.value.length) % Math.max(items.value.length, 1) }
  else if (e.key === 'Enter') { e.preventDefault(); run(idx.value) }
  else if (e.key === 'Escape') open.value = false
}
</script>

<template>
  <Transition name="fade">
    <div v-if="open" class="modal-wrap" @mousedown.self="open = false">
      <div class="modal palette" @keydown="onKey">
        <div class="palette-input">
          <Search :size="19" />
          <input ref="input" v-model="q" placeholder="Sahifa yoki amalni qidiring…" />
          <kbd>Esc</kbd>
        </div>
        <div class="palette-list">
          <template v-for="(it, i) in items" :key="it.label">
            <div v-if="i === 0 || items[i - 1].group !== it.group" class="palette-group">{{ it.group }}</div>
            <div class="palette-item" :class="{ on: i === idx }" @mouseenter="idx = i" @click="run(i)">
              <div class="li-ic tone-violet" style="width: 34px; height: 34px; border-radius: 10px"><component :is="it.icon" :size="17" /></div>
              <div class="grow"><b class="small" style="display: block">{{ it.label }}</b><span class="xs muted">{{ it.desc }}</span></div>
              <ArrowRight :size="16" class="arrow" />
            </div>
          </template>
          <div v-if="!items.length" class="empty small">Hech narsa topilmadi</div>
        </div>
        <div class="palette-foot">
          <span><kbd>↑</kbd> <kbd>↓</kbd> tanlash</span>
          <span><kbd><CornerDownLeft :size="10" /></kbd> ochish</span>
          <span style="margin-left: auto"><kbd>⌘K</kbd> ochish/yopish</span>
        </div>
      </div>
    </div>
  </Transition>
</template>
