<script setup lang="ts">
import { KIND_ICONS, KIND_TONES } from '~/utils/icons'
import { KIND_NAMES } from '~/utils/format'
import { ArrowRight, BookOpen, Bot, CircleCheck, ClipboardCheck, ExternalLink, FolderOpen, GraduationCap, History, ListChecks, LoaderCircle, Play, Sparkles } from 'lucide-vue-next'
const route = useRoute()
const { api, openFile } = useApi()
const toast = useToast()
const topic = ref<any>(null)
const materials = ref<any[]>([])
const quizzes = ref<any[]>([])
const attempts = ref<any[]>([])
const mode = ref<'' | 'know' | 'learn'>('')
const step = ref(1)
const lesson = ref('')
const busy = ref(false)

onMounted(async () => {
  const id = route.params.id
  const [t, m, q, a] = await Promise.all([
    api(`/topics/${id}/`),
    api('/materials/', { query: { topic: id } }),
    api('/quizzes/', { query: { topic: id, kind: 'teacher' } }),
    api('/attempts/'),
  ])
  topic.value = t
  materials.value = m
  quizzes.value = q
  attempts.value = a.filter((x: any) => x.topic_id === Number(id))
  if (route.query.mode === 'learn') learn()
})

async function learn() {
  mode.value = 'learn'
  step.value = 1
  if (lesson.value) return
  busy.value = true
  try {
    lesson.value = (await api(`/topics/${topic.value.id}/lesson/`, { method: 'POST' })).lesson
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = false
  }
}
const best = computed(() => (attempts.value.length ? Math.max(...attempts.value.map((a) => a.score)) : null))
const steps = ['Tushuntirish', 'Materiallar', 'AI bilan savol-javob', 'Yakuniy test']
const suggestions = computed(() => topic.value ? [`${topic.value.title}: asosiy tushunchalar`, 'Sodda misol bilan tushuntiring', 'Meni 3 ta savol bilan sinab ko‘ring'] : [])
</script>

<template>
  <div v-if="topic">
    <PageHeader :title="topic.title" :icon="BookOpen" back="/student" back-label="Fanlarim">
      <template #subtitle>{{ topic.subject_name }}<template v-if="topic.description"> · {{ topic.description }}</template></template>
      <span v-if="best !== null" class="badge" :class="best >= 80 ? 'green' : best >= 60 ? 'amber' : 'red'" style="padding: 8px 12px">Eng yaxshi: {{ Math.round(best) }}%</span>
    </PageHeader>

    <div class="grid g2">
      <button class="choice-card" :class="{ on: mode === 'know' }" @click="mode = 'know'">
        <div class="cc-ic" style="background: linear-gradient(135deg,#10b981,#06b6d4)"><ClipboardCheck :size="26" /></div>
        <b>Bilaman</b>
        <span>Diagnostik testni boshlash, xatolarni aniqlash va mos topshiriqlarni olish</span>
      </button>
      <button class="choice-card" :class="{ on: mode === 'learn' }" @click="learn">
        <div class="cc-ic" style="background: var(--grad)"><GraduationCap :size="26" /></div>
        <b>Bilmayman</b>
        <span>Mavzuni AI yordamida bosqichma-bosqich o‘rganish, so‘ng yakuniy test</span>
      </button>
    </div>

    <Transition name="fade" mode="out-in">
      <div v-if="mode === 'learn'" key="learn" style="margin-top: 18px">
        <div class="card" style="padding: 16px 22px">
          <div class="steps">
            <div v-for="(s, i) in steps" :key="s" class="step" :class="{ on: step >= i + 1 }" style="cursor: pointer" :style="i === steps.length - 1 ? 'flex: 0 0 auto' : ''" @click="step = i + 1">
              <span class="n"><CircleCheck v-if="step > i + 1" :size="15" /><template v-else>{{ i + 1 }}</template></span>
              <span class="desktop-only">{{ s }}</span>
              <span v-if="i < steps.length - 1" class="ln" />
            </div>
          </div>
        </div>

        <div v-if="step === 1" class="card" style="margin-top: 18px">
          <div class="card-head"><div class="ttl"><div class="bot-av" style="width: 36px; height: 36px"><Sparkles :size="18" /></div><div><h2>AI tushuntirishi</h2><span class="xs muted">O‘qituvchi materiali asosida</span></div></div></div>
          <div v-if="busy" class="stack">
            <div class="row small muted" style="gap: 8px"><LoaderCircle :size="16" class="spin" /> AI dars tayyorlamoqda…</div>
            <div class="skeleton" style="height: 18px; width: 40%" /><div class="skeleton" style="height: 14px" /><div class="skeleton" style="height: 14px; width: 85%" /><div class="skeleton" style="height: 14px; width: 70%" />
          </div>
          <Md v-else :text="lesson" />
          <div class="row" style="justify-content: flex-end; margin-top: 16px"><button class="btn btn-primary" @click="step = 2">Keyingi: materiallar <ArrowRight :size="17" /></button></div>
        </div>

        <div v-if="step === 2" class="card" style="margin-top: 18px">
          <div class="card-head"><div class="ttl"><div class="ic"><FolderOpen :size="18" /></div><h2>Ma’ruza va taqdimotlar</h2></div></div>
          <div class="grid g2" style="gap: 12px">
            <button v-for="m in materials" :key="m.id" class="card hover flat row nowrap" style="padding: 14px; text-align: left; cursor: pointer; font: inherit; color: inherit; gap: 12px" @click="openFile(`/materials/${m.id}/download/`)">
              <div class="li-ic" :class="KIND_TONES[m.kind]"><component :is="KIND_ICONS[m.kind]" :size="19" /></div>
              <div class="grow" style="min-width: 0"><b class="small truncate" style="display: block">{{ m.title }}</b><span class="xs muted">{{ KIND_NAMES[m.kind] }} · {{ fmtSize(m.size) }}</span></div>
              <ExternalLink :size="15" class="muted" />
            </button>
          </div>
          <EmptyState v-if="!materials.length" :icon="FolderOpen" title="Material yo‘q" />
          <div class="row" style="justify-content: flex-end; margin-top: 16px"><button class="btn btn-primary" @click="step = 3">Keyingi: AI bilan savol-javob <ArrowRight :size="17" /></button></div>
        </div>

        <div v-if="step === 3" class="card" style="margin-top: 18px">
          <div class="card-head">
            <div class="ttl"><div class="ic"><Bot :size="18" /></div><div><h2>AI bilan savol-javob</h2><span class="xs muted">Javoblar shu mavzu manbalariga tayanadi</span></div></div>
            <button class="btn btn-primary btn-sm" @click="step = 4">Yakuniy test <ArrowRight :size="15" /></button>
          </div>
          <ChatBox :topic="topic.id" compact :suggestions="suggestions" placeholder="Mavzu bo‘yicha savol bering…" hero-title="Tushunmagan joyingizni so‘rang" />
        </div>
      </div>
    </Transition>

    <div v-if="mode === 'know' || (mode === 'learn' && step === 4)" class="card fade-up" style="margin-top: 18px">
      <div class="card-head"><div class="ttl"><div class="ic"><ListChecks :size="18" /></div><h2>{{ mode === 'know' ? 'Diagnostik test' : 'Yakuniy test' }}</h2></div></div>
      <div v-for="q in quizzes" :key="q.id" class="list-item">
        <div class="row nowrap" style="gap: 14px">
          <div class="li-ic tone-violet"><ListChecks :size="19" /></div>
          <div><b>{{ q.title }}</b>
            <div class="xs muted row" style="gap: 8px">{{ q.questions_count }} savol · {{ DIFF_NAMES[q.difficulty] }}<template v-if="q.best_score != null"> · eng yaxshi: <b :class="scoreClass(q.best_score)">{{ q.best_score }}%</b></template></div>
          </div>
        </div>
        <NuxtLink :to="`/quiz/${q.id}`" class="btn btn-primary"><Play :size="16" /> {{ q.best_score == null ? 'Boshlash' : 'Qayta topshirish' }}</NuxtLink>
      </div>
      <EmptyState v-if="!quizzes.length" :icon="ListChecks" title="Test hali e’lon qilinmagan" text="O‘qituvchi testni e’lon qilganda shu yerda paydo bo‘ladi" />
    </div>

    <div v-if="attempts.length" class="card" style="margin-top: 18px">
      <div class="card-head"><div class="ttl"><div class="ic"><History :size="18" /></div><h2>Mening natijalarim</h2></div></div>
      <NuxtLink v-for="a in attempts" :key="a.id" :to="`/attempts/${a.id}`" class="list-item link" style="color: inherit">
        <div><b class="small">{{ a.quiz_title }}</b><div class="xs muted">{{ relTime(a.created_at) }} · {{ a.correct_count }}/{{ a.total }}</div></div>
        <ScoreBar :value="a.score" width="200px" />
      </NuxtLink>
    </div>
  </div>
  <div v-else class="stack"><div class="skeleton" style="height: 70px; width: 50%" /><div class="grid g2"><div class="skeleton" style="height: 170px" /><div class="skeleton" style="height: 170px" /></div></div>
</template>
