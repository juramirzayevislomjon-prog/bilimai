<script setup lang="ts">
import { Bot, Check, Copy, Eraser, SendHorizontal, Sparkles } from 'lucide-vue-next'

const props = withDefaults(
  defineProps<{
    topic?: number | null; mode?: string; language?: string; placeholder?: string
    suggestions?: string[]; compact?: boolean; heroTitle?: string; heroText?: string
  }>(),
  { topic: null, mode: 'general', language: '', placeholder: 'Savolingizni yozing…', suggestions: () => [], compact: false,
    heroTitle: 'Qanday yordam bera olaman?', heroText: 'Savol bering — tushuntirib beraman, misollar keltiraman va bilimingizni sinab ko‘ramiz.' },
)
const { api } = useApi()
const toast = useToast()
const { confirm } = useConfirm()
const auth = useAuth()
const ai = useAiStatus()
onMounted(() => ai.load())
const msgs = ref<{ role: string; content: string; created_at?: string }[]>([])
const text = ref('')
const busy = ref(false)
const loading = ref(true)
const copied = ref<number | null>(null)
const box = ref<HTMLElement | null>(null)
const ta = ref<HTMLTextAreaElement | null>(null)

const query = computed(() => {
  const q: Record<string, any> = { mode: props.topic ? 'topic' : props.mode }
  if (props.topic) q.topic = props.topic
  if (props.language) q.language = props.language
  return q
})

async function scroll() {
  await nextTick()
  if (box.value) box.value.scrollTop = box.value.scrollHeight
}
function autosize() {
  if (!ta.value) return
  ta.value.style.height = 'auto'
  ta.value.style.height = `${Math.min(ta.value.scrollHeight, 160)}px`
}

async function load() {
  loading.value = true
  try {
    msgs.value = await api('/ai/chat/', { query: query.value })
  } finally {
    loading.value = false
    scroll()
  }
}

async function send(preset?: string) {
  const message = (preset ?? text.value).trim()
  if (!message || busy.value) return
  msgs.value.push({ role: 'user', content: message, created_at: new Date().toISOString() })
  text.value = ''
  nextTick(autosize)
  busy.value = true
  scroll()
  try {
    msgs.value.push(await api('/ai/chat/', { method: 'POST', body: { message, ...query.value } }))
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = false
    scroll()
    ta.value?.focus()
  }
}

function onKey(e: KeyboardEvent) {
  if (e.key === 'Enter' && !e.shiftKey) {
    e.preventDefault()
    send()
  }
}

async function copy(i: number) {
  await navigator.clipboard.writeText(msgs.value[i].content)
  copied.value = i
  setTimeout(() => (copied.value = null), 1500)
}

async function clear() {
  if (!(await confirm({ title: 'Suhbat tarixini tozalash?', text: 'Bu suhbatdagi barcha xabarlar o‘chiriladi.', okText: 'Tozalash', danger: true }))) return
  await api('/ai/chat/', { method: 'DELETE', query: query.value })
  msgs.value = []
  toast.success('Suhbat tozalandi')
}

watch(query, load)
onMounted(load)
</script>

<template>
  <div class="chat" :class="{ compact }">
    <div class="row between" style="margin-bottom: 10px">
      <div class="row" style="gap: 8px">
        <span class="badge grad"><Sparkles :size="12" /> {{ ai.status.value?.configured ? ai.label.value : 'AI · demo' }}</span>
        <span class="xs muted">Javoblar xato bo‘lishi mumkin — muhim ma’lumotni manbadan tekshiring</span>
      </div>
      <button v-if="msgs.length" class="btn btn-ghost btn-sm" @click="clear"><Eraser :size="15" /> Tozalash</button>
    </div>

    <div ref="box" class="msgs">
      <template v-if="loading">
        <div class="skeleton" style="height: 54px; width: 60%" />
        <div class="skeleton" style="height: 40px; width: 40%; align-self: flex-end" />
      </template>
      <div v-else-if="!msgs.length" class="chat-hero fade-up">
        <div class="bot-av"><Sparkles :size="28" /></div>
        <h2>{{ heroTitle }}</h2>
        <p class="muted mt-sm">{{ heroText }}</p>
        <div v-if="suggestions.length" class="suggest">
          <button v-for="s in suggestions" :key="s" class="chip" @click="send(s)"><Sparkles :size="13" /> {{ s }}</button>
        </div>
      </div>
      <div v-for="(m, i) in msgs" :key="i" class="msg-row" :class="m.role">
        <div v-if="m.role === 'assistant'" class="bot-av"><Bot :size="17" /></div>
        <div v-else class="avatar sm">{{ initials(auth.user.value?.full_name) }}</div>
        <div style="max-width: 100%; min-width: 0; flex: 1; display: flex; flex-direction: column" :style="{ alignItems: m.role === 'user' ? 'flex-end' : 'flex-start' }">
          <div class="msg" :class="m.role">
            <Md v-if="m.role === 'assistant'" :text="m.content" />
            <template v-else><span style="white-space: pre-wrap">{{ m.content }}</span></template>
          </div>
          <div class="msg-actions">
            <span class="xs muted" style="padding: 4px">{{ relTime(m.created_at) }}</span>
            <button v-if="m.role === 'assistant'" class="btn btn-ghost btn-sm btn-icon" title="Nusxalash" @click="copy(i)">
              <component :is="copied === i ? Check : Copy" :size="14" />
            </button>
          </div>
        </div>
      </div>
      <div v-if="busy" class="msg-row">
        <div class="bot-av"><Bot :size="17" /></div>
        <div class="msg assistant"><span class="typing"><i /><i /><i /></span></div>
      </div>
    </div>

    <div class="composer">
      <textarea ref="ta" v-model="text" rows="1" :placeholder="placeholder" :disabled="busy" @input="autosize" @keydown="onKey" />
      <button class="send-btn" :disabled="busy || !text.trim()" title="Yuborish (Enter)" @click="send()"><SendHorizontal :size="18" /></button>
    </div>
    <div class="xs muted" style="margin-top: 6px; text-align: center"><kbd>Enter</kbd> — yuborish · <kbd>Shift + Enter</kbd> — yangi qator</div>
  </div>
</template>
