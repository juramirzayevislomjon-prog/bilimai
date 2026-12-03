<script setup lang="ts">
import { ArrowRight, BookOpen, ChartLine, CircleCheck, ClipboardList, Flame, Languages, Sparkles, Target, Trophy, UserRound } from 'lucide-vue-next'
const { api } = useApi()
const auth = useAuth()
const subjects = ref<any[] | null>(null)
const topics = ref<Record<number, any[]>>({})
const progress = ref<any>(null)

onMounted(async () => {
  const [s, p, all] = await Promise.all([api('/subjects/'), api('/student/progress/'), api('/topics/')])
  const map: Record<number, any[]> = {}
  for (const t of all) (map[t.subject] ||= []).push(t)
  topics.value = map
  progress.value = p
  subjects.value = s
})

const bestMap = computed(() => {
  const m: Record<number, number> = {}
  for (const s of progress.value?.subjects || []) for (const t of s.topics) m[t.id] = t.best
  return m
})
const subjectMastery = (id: number) => progress.value?.subjects.find((s: any) => s.id === id)?.mastery ?? null
const nextTopic = computed(() => {
  for (const s of subjects.value || []) for (const t of topics.value[s.id] || []) if (bestMap.value[t.id] == null) return { ...t, subjectName: s.name }
  return null
})
</script>

<template>
  <div>
    <PageHeader :title="`${greeting()}, ${firstName(auth.user.value?.full_name) || auth.user.value?.username}! 👋`" :icon="Sparkles">
      <template #subtitle>{{ auth.user.value?.institution }} · {{ auth.user.value?.course }}-kurs · {{ auth.user.value?.group }}-guruh</template>
      <NuxtLink to="/student/progress" class="btn"><ChartLine :size="17" /> Progressim</NuxtLink>
    </PageHeader>

    <div class="grid g4">
      <StatCard :icon="Target" label="O‘zlashtirish" :value="progress?.mastery ?? null" suffix="%" tone="violet" />
      <StatCard :icon="ClipboardList" label="Topshirilgan testlar" :value="progress?.attempts_count ?? null" tone="blue" />
      <StatCard :icon="Trophy" label="Guruhdagi o‘rin" :value="progress?.rating?.position ?? null" :suffix="progress?.rating ? `/${progress.rating.total}` : ''" tone="amber" />
      <StatCard :icon="Flame" label="Zaif mavzular" :value="progress?.weak_topics.length ?? null" :tone="progress?.weak_topics.length ? 'red' : 'green'" />
    </div>

    <div class="grid g2" style="margin-top: 18px">
      <NuxtLink v-if="nextTopic" :to="`/student/topics/${nextTopic.id}`" class="card hover glow" style="color: inherit">
        <div class="row nowrap" style="gap: 16px">
          <div class="bot-av" style="width: 50px; height: 50px; border-radius: 16px"><Sparkles :size="22" /></div>
          <div class="grow"><span class="xs muted">Keyingi qadam · {{ nextTopic.subjectName }}</span><h3>{{ nextTopic.title }}</h3><span class="small muted">Hali boshlanmagan — diagnostik testdan boshlang</span></div>
          <ArrowRight :size="20" class="muted" />
        </div>
      </NuxtLink>
      <NuxtLink v-else-if="progress?.weak_topics[0]" :to="`/student/topics/${progress.weak_topics[0].id}`" class="card hover glow" style="color: inherit">
        <div class="row nowrap" style="gap: 16px">
          <div class="li-ic tone-red" style="width: 50px; height: 50px; border-radius: 16px"><Flame :size="22" /></div>
          <div class="grow"><span class="xs muted">Tavsiya · e’tibor talab qiladi</span><h3>{{ progress.weak_topics[0].title }}</h3><span class="small muted">Eng yaxshi natija: {{ progress.weak_topics[0].best }}%</span></div>
          <ArrowRight :size="20" class="muted" />
        </div>
      </NuxtLink>
      <div v-else class="card"><div class="row nowrap" style="gap: 16px"><div class="li-ic tone-green" style="width: 50px; height: 50px"><CircleCheck :size="22" /></div><div><h3>Barcha mavzular o‘zlashtirildi</h3><span class="small muted">Ajoyib natija!</span></div></div></div>
      <div class="grid g2" style="gap: 18px">
        <NuxtLink to="/assistant" class="card hover" style="color: inherit"><div class="stat-ic tone-violet" style="margin-bottom: 10px"><Sparkles :size="20" /></div><b>AI yordamchi</b><div class="xs muted">Istalgan savolni bering</div></NuxtLink>
        <NuxtLink to="/language" class="card hover" style="color: inherit"><div class="stat-ic tone-cyan" style="margin-bottom: 10px"><Languages :size="20" /></div><b>Til o‘rganish</b><div class="xs muted">{{ progress?.languages.map((l: any) => `${l.language.toUpperCase()} ${l.level}`).join(' · ') || 'Darajangizni aniqlang' }}</div></NuxtLink>
      </div>
    </div>

    <div class="row between" style="margin: 28px 0 12px"><h2>Fanlarim</h2><span class="badge gray">{{ subjects?.length ?? 0 }}</span></div>
    <div v-if="!subjects" class="grid g2"><div v-for="i in 4" :key="i" class="skeleton" style="height: 220px" /></div>
    <div v-else class="grid g2">
      <div v-for="(s, si) in subjects" :key="s.id" class="card fade-up" style="padding: 0; overflow: hidden" :style="{ animationDelay: `${si * 0.05}s` }">
        <div style="padding: 20px 22px 14px; display: flex; gap: 14px; align-items: center">
          <div class="li-ic" :style="{ background: SUBJECT_GRADS[si % SUBJECT_GRADS.length], color: '#fff', width: '46px', height: '46px', borderRadius: '14px' }"><BookOpen :size="21" /></div>
          <div class="grow" style="min-width: 0">
            <h3 class="truncate">{{ s.name }}</h3>
            <span class="xs muted row" style="gap: 4px"><UserRound :size="12" /> {{ s.teacher.full_name }}</span>
          </div>
          <ProgressRing :value="subjectMastery(s.id)" :size="58" :stroke="6" />
        </div>
        <div style="padding: 0 14px 12px">
          <NuxtLink v-for="(t, i) in topics[s.id] || []" :key="t.id" :to="`/student/topics/${t.id}`" class="list-item link" style="color: inherit; margin: 0">
            <div class="row nowrap" style="gap: 12px; min-width: 0">
              <span class="li-ic" style="width: 28px; height: 28px; border-radius: 8px; font-size: 12px; font-weight: 800"
                    :class="bestMap[t.id] == null ? '' : bestMap[t.id] >= 80 ? 'tone-green' : bestMap[t.id] >= 60 ? 'tone-amber' : 'tone-red'"
                    :style="bestMap[t.id] == null ? 'background: var(--surface-2); color: var(--muted)' : ''">
                <CircleCheck v-if="bestMap[t.id] >= 80" :size="15" /><template v-else>{{ i + 1 }}</template>
              </span>
              <span class="small truncate">{{ t.title }}</span>
            </div>
            <span v-if="bestMap[t.id] == null" class="badge gray">Yangi</span>
            <b v-else class="small" :class="scoreClass(bestMap[t.id])">{{ Math.round(bestMap[t.id]) }}%</b>
          </NuxtLink>
          <EmptyState v-if="!(topics[s.id] || []).length" :icon="BookOpen" title="Mavzular hali qo‘shilmagan" />
        </div>
      </div>
    </div>
    <div v-if="subjects && !subjects.length" class="card"><EmptyState :icon="BookOpen" title="Fanlar topilmadi" text="Profilda muassasa va guruh to‘g‘ri kiritilganini tekshiring" /></div>
  </div>
</template>
