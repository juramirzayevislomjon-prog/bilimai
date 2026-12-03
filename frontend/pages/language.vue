<script setup lang="ts">
import { BookOpenCheck, ChartColumn, ClipboardCheck, GraduationCap, Languages, LoaderCircle, MessagesSquare, CirclePlay, Target } from 'lucide-vue-next'
const { api } = useApi()
const toast = useToast()
const profiles = ref<any[]>([])
const lang = ref<'en' | 'ru'>('en')
const busy = ref('')
const history = ref<any[]>([])
const LEVELS = ['A1', 'A2', 'B1', 'B2', 'C1']
const FLAGS: Record<string, string> = { en: '🇬🇧', ru: '🇷🇺' }
const LEVEL_DESC: Record<string, string> = {
  A1: 'Boshlang‘ich', A2: 'Elementar', B1: 'O‘rta', B2: 'O‘rtadan yuqori', C1: 'Ilg‘or',
}

const profile = computed(() => profiles.value.find((p) => p.language === lang.value))
const levelIdx = computed(() => LEVELS.indexOf(profile.value?.level || ''))
const langHistory = computed(() => history.value.filter((a) => a.quiz_title.toLowerCase().startsWith(lang.value === 'en' ? 'ingliz' : 'rus')))

async function load() {
  ;[profiles.value, history.value] = await Promise.all([
    api('/language/profile/'),
    api('/attempts/').then((r: any[]) => r.filter((a) => a.quiz_kind.startsWith('lang_'))),
  ])
}

async function start(kind: 'placement' | 'lesson') {
  busy.value = kind
  try {
    const quiz = await api(`/language/${kind}/`, { method: 'POST', body: { language: lang.value } })
    await navigateTo(`/quiz/${quiz.id}`)
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = ''
  }
}
onMounted(load)
</script>

<template>
  <div>
    <PageHeader title="Chet tillarini o‘rganish" subtitle="Diagnostika → tavsiyaviy daraja → darajaga mos darslar va AI bilan amaliyot" :icon="Languages">
      <div class="segmented">
        <button v-for="l in (['en', 'ru'] as Array<'en' | 'ru'>)" :key="l" :class="{ on: lang === l }" @click="lang = l">{{ FLAGS[l] }} {{ LANG_NAMES[l] }}</button>
      </div>
    </PageHeader>

    <div class="card glow fade-up">
      <div class="row between">
        <div class="row" style="gap: 16px">
          <div style="font-size: 44px">{{ FLAGS[lang] }}</div>
          <div>
            <span class="xs muted">Tavsiyaviy daraja · rasmiy CEFR sertifikati emas</span>
            <h2 style="font-size: 26px">{{ profile?.level ? `${profile.level} — ${LEVEL_DESC[profile.level]}` : 'Daraja aniqlanmagan' }}</h2>
          </div>
        </div>
        <div class="row">
          <span class="badge gray"><Target :size="12" /> Diagnostika: {{ profile?.placement_score != null ? `${profile.placement_score}%` : '—' }}</span>
          <span class="badge gray"><BookOpenCheck :size="12" /> {{ profile?.lessons_completed ?? 0 }} dars</span>
        </div>
      </div>
      <div class="row nowrap mt" style="gap: 8px; margin-top: 22px">
        <div v-for="(l, i) in LEVELS" :key="l" class="grow center-text">
          <div style="height: 10px; border-radius: 99px; transition: background .4s" :style="{ background: i <= levelIdx ? 'var(--grad)' : 'var(--surface-3)' }" />
          <div class="xs mt-sm" :style="{ fontWeight: i === levelIdx ? 800 : 500, color: i === levelIdx ? 'var(--primary)' : 'var(--muted)' }">{{ l }}</div>
        </div>
      </div>
    </div>

    <div class="grid g2" style="margin-top: 18px">
      <div class="card hover">
        <div class="stat-ic tone-blue" style="margin-bottom: 14px"><ClipboardCheck :size="22" /></div>
        <h2>1. Diagnostik test</h2>
        <p class="muted small mt-sm">10 ta savol A1 dan C1 gacha. Natija asosida darajangiz aniqlanadi.</p>
        <button class="btn btn-primary" :disabled="!!busy" @click="start('placement')">
          <LoaderCircle v-if="busy === 'placement'" :size="17" class="spin" /><CirclePlay v-else :size="17" /> {{ profile?.level ? 'Qayta topshirish' : 'Testni boshlash' }}
        </button>
      </div>
      <div class="card hover">
        <div class="stat-ic tone-green" style="margin-bottom: 14px"><GraduationCap :size="22" /></div>
        <h2>2. {{ (profile?.lessons_completed || 0) + 1 }}-dars</h2>
        <p class="muted small mt-sm">Grammatika, lug‘at va amaliy mashqlar, so‘ng dars testi va xatolar tahlili.</p>
        <button class="btn btn-primary" :disabled="!profile?.level || !!busy" @click="start('lesson')">
          <LoaderCircle v-if="busy === 'lesson'" :size="17" class="spin" /><CirclePlay v-else :size="17" /> Darsni boshlash
        </button>
        <p v-if="!profile?.level" class="xs muted mt-sm">Avval diagnostik testni topshiring</p>
      </div>
    </div>

    <div class="grid g-side" style="margin-top: 18px; grid-template-columns: minmax(0, 2fr) minmax(0, 1fr)">
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><MessagesSquare :size="18" /></div><div><h2>3. Yozma amaliyot</h2><span class="xs muted">AI bilan shu tilda suhbatlashing</span></div></div></div>
        <ChatBox :key="lang" mode="language" :language="lang" compact
                 :placeholder="lang === 'en' ? 'Write in English…' : 'Напишите по-русски…'"
                 :hero-title="lang === 'en' ? 'Let’s practice English!' : 'Давайте практиковаться!'"
                 hero-text="Yozing — AI xatolaringizni muloyimlik bilan tuzatadi va izoh beradi."
                 :suggestions="lang === 'en' ? ['Tell me about your day', 'Check my sentence: I goes to school'] : ['Расскажите о себе', 'Проверьте: Я идти в магазин']" />
      </div>
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><ChartColumn :size="18" /></div><h2>Natijalar</h2></div></div>
        <NuxtLink v-for="a in langHistory" :key="a.id" :to="`/attempts/${a.id}`" class="list-item link" style="color: inherit">
          <div class="grow"><b class="small">{{ a.quiz_title.split('—')[1] || a.quiz_title }}</b><div class="xs muted">{{ relTime(a.created_at) }}</div></div>
          <b :class="scoreClass(a.score)">{{ Math.round(a.score) }}%</b>
        </NuxtLink>
        <EmptyState v-if="!langHistory.length" :icon="ChartColumn" title="Hali natija yo‘q" />
      </div>
    </div>
  </div>
</template>
