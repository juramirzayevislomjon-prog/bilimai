<script setup lang="ts">
import { ArrowLeft, Brain, CircleCheck, CircleX, Dumbbell, Languages, Lightbulb, ListChecks, LoaderCircle, RotateCcw, Sparkles, Target } from 'lucide-vue-next'
const route = useRoute()
const { api } = useApi()
const auth = useAuth()
const toast = useToast()
const a = ref<any>(null)
const busy = ref(false)
const filter = ref<'all' | 'wrong' | 'right'>('all')

onMounted(async () => {
  try {
    a.value = await api(`/attempts/${route.params.id}/`)
  } catch (e) {
    toast.error(errMsg(e))
  }
})

const isOwner = computed(() => a.value && a.value.student?.id === auth.user.value?.id)
const mistakes = computed(() => (a.value?.review || []).filter((r: any) => !r.is_correct).length)
const review = computed(() => (a.value?.review || []).filter((r: any) => filter.value === 'all' || (filter.value === 'wrong' ? !r.is_correct : r.is_correct)))
const verdict = computed(() => {
  const s = a.value?.score ?? 0
  if (s >= 90) return { emoji: '🏆', text: 'Mukammal natija!' }
  if (s >= 75) return { emoji: '🎉', text: 'Ajoyib, siz mavzuni yaxshi bilasiz!' }
  if (s >= 60) return { emoji: '💪', text: 'Yaxshi! Bir oz mashq — va a’lo bo‘ladi' }
  return { emoji: '📚', text: 'Mavzuni qayta ko‘rib chiqish tavsiya etiladi' }
})
const back = computed(() => {
  if (!a.value) return undefined
  if (a.value.language) return { to: '/language', label: 'Til o‘rganish' }
  if (auth.user.value?.role === 'student' && a.value.topic_id) return { to: `/student/topics/${a.value.topic_id}`, label: a.value.topic_title }
  if (auth.user.value?.role === 'teacher') return { to: '/teacher/results', label: 'Natijalar' }
  return undefined
})
const KEYS = ['A', 'B', 'C', 'D', 'E', 'F']

async function practice() {
  busy.value = true
  try {
    const quiz = await api(`/attempts/${a.value.id}/practice/`, { method: 'POST' })
    toast.success('Xatolaringiz asosida mashq testi tayyor!')
    await navigateTo(`/quiz/${quiz.id}`)
  } catch (e) {
    toast.error(errMsg(e))
    busy.value = false
  }
}
</script>

<template>
  <div>
    <template v-if="a">
      <PageHeader :title="a.quiz_title" :back="back?.to" :back-label="back?.label">
        <template #subtitle>
          {{ a.subject_name }}<template v-if="a.topic_title"> · {{ a.topic_title }}</template> · {{ fmtDate(a.created_at) }}
          <template v-if="!isOwner"> · <b>{{ a.student.full_name }}</b></template>
        </template>
        <NuxtLink v-if="isOwner && a.quiz_kind === 'teacher'" :to="`/quiz/${a.quiz}`" class="btn"><RotateCcw :size="16" /> Qayta topshirish</NuxtLink>
      </PageHeader>

      <div class="grid g-side">
        <div class="card glow fade-up" style="display: flex; gap: 28px; align-items: center; flex-wrap: wrap">
          <ProgressRing :value="a.score" :size="160" label="natija" />
          <div class="grow" style="min-width: 220px">
            <div style="font-size: 40px; line-height: 1">{{ verdict.emoji }}</div>
            <h2 style="font-size: 22px; margin: 10px 0 6px">{{ a.level ? `Tavsiyaviy daraja: ${a.level}` : verdict.text }}</h2>
            <p class="muted small">Ball serverda hisoblangan: {{ a.correct_count }} to‘g‘ri / {{ a.total }} savol × 100 = <b>{{ a.score }}%</b></p>
            <div class="row mt-sm">
              <button v-if="isOwner && a.topic_id && mistakes" class="btn btn-primary" :disabled="busy" @click="practice">
                <LoaderCircle v-if="busy" :size="17" class="spin" /><Dumbbell v-else :size="17" /> Xatolar bo‘yicha mashq
              </button>
              <NuxtLink v-if="a.language" to="/language" class="btn btn-primary"><Languages :size="17" /> Darslarga o‘tish</NuxtLink>
            </div>
          </div>
        </div>
        <div class="grid g2" style="gap: 18px">
          <StatCard :icon="CircleCheck" label="To‘g‘ri javoblar" :value="a.correct_count" tone="green" />
          <StatCard :icon="CircleX" label="Xatolar" :value="mistakes" tone="red" />
          <StatCard :icon="ListChecks" label="Jami savollar" :value="a.total" tone="blue" />
          <StatCard :icon="Target" :label="a.level ? 'Daraja' : 'Natija'" :value="a.level || a.score" :suffix="a.level ? '' : '%'" tone="violet" />
        </div>
      </div>

      <div v-if="a.feedback" class="card tint mt" style="margin-top: 18px">
        <div class="card-head">
          <div class="ttl"><div class="bot-av" style="width: 36px; height: 36px"><Brain :size="18" /></div><div><h2>AI tahlili va individual topshiriqlar</h2><span class="xs muted">Bilim bo‘shliqlari va keyingi qadamlar</span></div></div>
          <span class="badge grad"><Sparkles :size="12" /> AI</span>
        </div>
        <Md :text="a.feedback" />
      </div>

      <div class="card" style="margin-top: 18px">
        <div class="card-head">
          <div class="ttl"><div class="ic"><ListChecks :size="18" /></div><h2>Savollar bo‘yicha izoh</h2></div>
          <div class="segmented">
            <button :class="{ on: filter === 'all' }" @click="filter = 'all'">Hammasi · {{ a.review.length }}</button>
            <button :class="{ on: filter === 'wrong' }" @click="filter = 'wrong'"><CircleX :size="14" /> {{ mistakes }}</button>
            <button :class="{ on: filter === 'right' }" @click="filter = 'right'"><CircleCheck :size="14" /> {{ a.correct_count }}</button>
          </div>
        </div>
        <TransitionGroup name="list" tag="div">
          <div v-for="q in review" :key="q.question_id" style="padding: 18px 0; border-bottom: 1px solid var(--border)">
            <div class="row between nowrap" style="align-items: flex-start">
              <b>{{ a.review.indexOf(q) + 1 }}. {{ q.text }}</b>
              <span class="badge" :class="q.is_correct ? 'green' : 'red'"><component :is="q.is_correct ? CircleCheck : CircleX" :size="12" /> {{ q.is_correct ? 'To‘g‘ri' : 'Xato' }}</span>
            </div>
            <div v-for="(c, i) in q.choices" :key="c.id" class="opt static" :class="{ right: c.is_correct, wrong: c.id === q.chosen_id && !c.is_correct }">
              <span class="key"><CircleCheck v-if="c.is_correct" :size="15" /><CircleX v-else-if="c.id === q.chosen_id" :size="15" /><template v-else>{{ KEYS[i] }}</template></span>
              <span class="grow">{{ c.text }}</span>
              <span v-if="c.id === q.chosen_id" class="xs muted">sizning javobingiz</span>
            </div>
            <div v-if="q.explanation" class="explain"><Lightbulb :size="17" style="color: var(--amber)" /> {{ q.explanation }}</div>
          </div>
        </TransitionGroup>
        <EmptyState v-if="!review.length" :icon="CircleCheck" title="Bu bo‘limda savol yo‘q" />
      </div>
    </template>
    <div v-else class="stack"><div class="skeleton" style="height: 220px" /><div class="skeleton" style="height: 300px" /></div>
  </div>
</template>
