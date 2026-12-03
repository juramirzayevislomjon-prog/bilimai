<script setup lang="ts">
import { ArrowLeft, ArrowRight, BookOpen, Clock, Flag, Keyboard, LoaderCircle, Send } from 'lucide-vue-next'
const route = useRoute()
const { api } = useApi()
const toast = useToast()
const { confirm } = useConfirm()
const quiz = ref<any>(null)
const answers = reactive<Record<string, number>>({})
const cur = ref(0)
const busy = ref(false)
const showLesson = ref(false)
const started = Date.now()
const elapsed = ref(0)
let timer: any

const q = computed(() => quiz.value?.questions[cur.value])
const answered = computed(() => Object.keys(answers).length)
const total = computed(() => quiz.value?.questions.length || 0)
const KEYS = ['A', 'B', 'C', 'D', 'E', 'F']
const mmss = computed(() => `${String(Math.floor(elapsed.value / 60)).padStart(2, '0')}:${String(elapsed.value % 60).padStart(2, '0')}`)

onMounted(async () => {
  try {
    quiz.value = await api(`/quizzes/${route.params.id}/`)
    showLesson.value = !!quiz.value.lesson_text
  } catch (e) {
    toast.error(errMsg(e))
  }
  timer = setInterval(() => (elapsed.value = Math.floor((Date.now() - started) / 1000)), 1000)
  window.addEventListener('keydown', onKey)
})
onBeforeUnmount(() => {
  clearInterval(timer)
  window.removeEventListener('keydown', onKey)
})

function choose(cid: number) {
  answers[q.value.id] = cid
  if (cur.value < total.value - 1) setTimeout(() => cur.value++, 280)
}
function onKey(e: KeyboardEvent) {
  if (!quiz.value || showLesson.value || busy.value || (e.target as HTMLElement)?.tagName === 'INPUT') return
  const k = e.key.toUpperCase()
  const i = KEYS.indexOf(k) >= 0 ? KEYS.indexOf(k) : ['1', '2', '3', '4', '5', '6'].indexOf(k)
  if (i >= 0 && q.value?.choices[i]) choose(q.value.choices[i].id)
  else if (e.key === 'ArrowRight' && cur.value < total.value - 1) cur.value++
  else if (e.key === 'ArrowLeft' && cur.value > 0) cur.value--
}

async function submit() {
  const left = total.value - answered.value
  if (left && !(await confirm({ title: `${left} ta savolga javob berilmagan`, text: 'Javobsiz savollar xato hisoblanadi. Baribir topshirasizmi?', okText: 'Topshirish' }))) return
  busy.value = true
  try {
    const attempt = await api(`/quizzes/${quiz.value.id}/submit/`, { method: 'POST', body: { answers } })
    await navigateTo(`/attempts/${attempt.id}`)
  } catch (e) {
    toast.error(errMsg(e))
    busy.value = false
  }
}
</script>

<template>
  <div>
    <template v-if="quiz">
      <PageHeader :title="quiz.title" :back="quiz.topic ? undefined : '/language'" :back-label="quiz.topic ? undefined : 'Til o‘rganish'">
        <template #subtitle>
          <span class="row" style="gap: 8px">
            <span v-if="quiz.topic_title" class="badge gray">{{ quiz.topic_title }}</span>
            <span class="badge gray">{{ total }} ta savol</span>
            <span class="badge" :class="{ green: quiz.difficulty === 'easy', amber: quiz.difficulty === 'medium', red: quiz.difficulty === 'hard' }">{{ DIFF_NAMES[quiz.difficulty] }}</span>
          </span>
        </template>
        <span class="badge gray" style="padding: 8px 12px"><Clock :size="14" /> {{ mmss }}</span>
      </PageHeader>

      <div v-if="showLesson" class="card fade-up">
        <div class="card-head"><div class="ttl"><div class="ic"><BookOpen :size="18" /></div><h2>Dars materiali</h2></div></div>
        <Md :text="quiz.lesson_text" />
        <button class="btn btn-primary btn-lg mt" @click="showLesson = false">Testga o‘tish <ArrowRight :size="18" /></button>
      </div>

      <template v-else>
        <div class="card quiz-top" style="padding: 16px 20px">
          <div class="row between">
            <div class="q-dots">
              <button v-for="(qq, i) in quiz.questions" :key="qq.id" class="q-dot" :class="{ cur: i === cur, done: answers[qq.id] && i !== cur }" @click="cur = i">{{ i + 1 }}</button>
            </div>
            <span class="small muted"><b style="color: var(--text)">{{ answered }}</b> / {{ total }} javob</span>
          </div>
          <div class="bar mt-sm" style="height: 6px"><i :style="{ width: `${(answered / total) * 100}%` }" /></div>
        </div>

        <div class="card mt" style="margin-top: 18px">
          <Transition name="fade" mode="out-in">
            <div :key="cur">
              <span class="badge">Savol {{ cur + 1 }} / {{ total }}</span>
              <div class="q-title">{{ q.text }}</div>
              <button v-for="(c, i) in q.choices" :key="c.id" class="opt" :class="{ sel: answers[q.id] === c.id }" @click="choose(c.id)">
                <span class="key">{{ KEYS[i] }}</span><span class="grow">{{ c.text }}</span>
              </button>
            </div>
          </Transition>
          <div class="row between mt" style="margin-top: 24px">
            <button class="btn" :disabled="cur === 0" @click="cur--"><ArrowLeft :size="17" /> Oldingi</button>
            <span class="xs muted desktop-only row" style="gap: 6px"><Keyboard :size="14" /> <kbd>A</kbd>–<kbd>D</kbd> tanlash · <kbd>←</kbd> <kbd>→</kbd> o‘tish</span>
            <button v-if="cur < total - 1" class="btn" @click="cur++">Keyingi <ArrowRight :size="17" /></button>
            <button v-else class="btn btn-primary" :disabled="busy" @click="submit"><LoaderCircle v-if="busy" :size="17" class="spin" /><Send v-else :size="17" /> Topshirish</button>
          </div>
        </div>
        <div v-if="answered === total && cur < total - 1" class="alert ok mt fade-up" style="justify-content: space-between; align-items: center">
          <span class="row" style="gap: 8px"><Flag :size="17" /> Barcha savollarga javob berildi!</span>
          <button class="btn btn-success btn-sm" :disabled="busy" @click="submit"><Send :size="15" /> Topshirish</button>
        </div>
      </template>
    </template>
    <div v-else class="stack">
      <div class="skeleton" style="height: 60px; width: 50%" />
      <div class="skeleton" style="height: 70px" />
      <div class="skeleton" style="height: 340px" />
    </div>
  </div>
</template>
