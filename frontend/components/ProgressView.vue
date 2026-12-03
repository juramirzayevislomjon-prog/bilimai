<script setup lang="ts">
import {
  BookOpen, ChartLine, ChevronDown, ClipboardList, Crown, Flame, Languages, Medal, ShieldCheck, Target, TrendingUp, TriangleAlert, Trophy,
} from 'lucide-vue-next'

const props = defineProps<{ data: any; linkAttempts?: boolean; isParent?: boolean }>()
const openSubject = ref<number | null>(props.data.subjects[0]?.id ?? null)

const chart = computed(() =>
  props.data.timeline.map((p: any) => ({
    label: new Date(p.date).toLocaleDateString('uz-UZ', { day: 'numeric', month: 'short' }),
    value: p.score,
  })),
)
const trend = computed(() => {
  const t = props.data.timeline
  if (t.length < 2) return null
  const half = Math.ceil(t.length / 2)
  const avg = (a: any[]) => a.reduce((s, p) => s + p.score, 0) / a.length
  return Math.round(avg(t.slice(half)) - avg(t.slice(0, half)))
})
const medal = (pos: number) => (pos === 1 ? '#f5b301' : pos === 2 ? '#9aa4b8' : pos === 3 ? '#cd7f32' : '')
</script>

<template>
  <div class="stack">
    <div class="grid g-side">
      <div class="card glow" style="display: flex; gap: 26px; align-items: center; flex-wrap: wrap">
        <ProgressRing :value="data.mastery" :size="150" label="o‘zlashtirish" />
        <div class="grow" style="min-width: 220px">
          <span class="badge grad"><Target :size="12" /> Umumiy natija</span>
          <h2 style="font-size: 22px; margin: 10px 0 6px">
            {{ data.mastery == null ? 'Hali test topshirilmagan' : data.mastery >= 80 ? 'A’lo natija! 🎉' : data.mastery >= 60 ? 'Yaxshi, davom eting 💪' : 'E’tibor talab qilinadi' }}
          </h2>
          <p class="muted small">O‘zlashtirish — har bir mavzu bo‘yicha eng yaxshi natijalarning o‘rtachasi. Ball serverda: to‘g‘ri / jami × 100.</p>
          <div class="row mt-sm">
            <span v-if="trend !== null" class="badge" :class="trend >= 0 ? 'green' : 'red'"><TrendingUp :size="12" /> {{ trend >= 0 ? '+' : '' }}{{ trend }}% dinamika</span>
            <span v-if="data.weak_topics.length" class="badge amber"><TriangleAlert :size="12" /> {{ data.weak_topics.length }} zaif mavzu</span>
          </div>
        </div>
      </div>
      <div class="grid g2" style="gap: 18px">
        <StatCard :icon="ClipboardList" label="Topshirilgan testlar" :value="data.attempts_count" tone="blue" />
        <StatCard :icon="Trophy" label="Guruhdagi o‘rin" :value="data.rating?.position ?? null" :suffix="data.rating ? `/${data.rating.total}` : ''" tone="amber" />
        <StatCard :icon="BookOpen" label="Fanlar" :value="data.subjects.length" tone="cyan" />
        <StatCard :icon="Flame" label="Zaif mavzular" :value="data.weak_topics.length" :tone="data.weak_topics.length ? 'red' : 'green'" />
      </div>
    </div>

    <div class="card">
      <div class="card-head">
        <div class="ttl"><div class="ic"><ChartLine :size="18" /></div><div><h2>Rivojlanish dinamikasi</h2><span class="xs muted">So‘nggi test natijalari</span></div></div>
      </div>
      <AreaChart v-if="chart.length" :points="chart" />
      <EmptyState v-else :icon="ChartLine" title="Ma’lumot yo‘q" text="Testlar topshirilgach grafik paydo bo‘ladi" />
    </div>

    <div class="grid g-side">
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><BookOpen :size="18" /></div><h2>Fanlar bo‘yicha o‘zlashtirish</h2></div></div>
        <EmptyState v-if="!data.subjects.length" :icon="BookOpen" title="Hali test topshirilmagan" />
        <div v-for="s in data.subjects" :key="s.id" style="border: 1px solid var(--border); border-radius: 16px; margin-bottom: 10px; overflow: hidden">
          <button class="list-item" style="width: 100%; border: 0; background: var(--surface-2); padding: 14px 16px; cursor: pointer; font: inherit; color: inherit" @click="openSubject = openSubject === s.id ? null : s.id">
            <b class="grow" style="text-align: left">{{ s.name }}</b>
            <ScoreBar :value="s.mastery" width="180px" />
            <ChevronDown :size="17" :style="{ transform: openSubject === s.id ? 'rotate(180deg)' : '', transition: 'transform .2s' }" />
          </button>
          <div v-if="openSubject === s.id" style="padding: 4px 16px">
            <div v-for="t in s.topics" :key="t.id" class="list-item small">
              <div class="grow">
                <div>{{ t.title }}</div>
                <div class="xs muted">{{ t.attempts }} ta urinish<template v-if="t.attempts > 1"> · {{ Math.round(t.first) }}% → {{ Math.round(t.last) }}%</template></div>
              </div>
              <ScoreBar :value="t.best" />
            </div>
          </div>
        </div>
      </div>

      <div class="stack">
        <div class="card">
          <div class="card-head"><div class="ttl"><div class="ic" style="color: var(--amber)"><TriangleAlert :size="18" /></div><h2>Qo‘shimcha e’tibor</h2></div></div>
          <EmptyState v-if="!data.weak_topics.length" :icon="ShieldCheck" title="Barcha mavzular 60% dan yuqori" text="Ajoyib natija!" />
          <div v-for="t in data.weak_topics" :key="t.id" class="list-item">
            <span class="small">{{ t.title }}</span><ScoreBar :value="t.best" width="130px" />
          </div>
        </div>

        <div v-if="data.rating" class="card">
          <div class="card-head">
            <div class="ttl"><div class="ic" style="color: var(--amber)"><Crown :size="18" /></div><div><h2>Guruh reytingi</h2><span class="xs muted">{{ data.rating.group }}-guruh · ismlar maxfiy</span></div></div>
          </div>
          <div class="list">
            <div v-for="r in data.rating.rows" :key="r.position" class="list-item" :style="r.is_me ? 'background: var(--primary-soft); border-radius: 12px; padding: 10px 12px; margin: 2px -8px' : ''">
              <div class="row nowrap" style="gap: 12px">
                <div class="li-ic" style="width: 32px; height: 32px; font-weight: 800; font-size: 13px" :style="medal(r.position) ? `background: ${medal(r.position)}22; color: ${medal(r.position)}` : 'background: var(--surface-2); color: var(--muted)'">
                  <Medal v-if="medal(r.position)" :size="16" /><template v-else>{{ r.position }}</template>
                </div>
                <b v-if="r.is_me" class="small">{{ isParent ? 'Farzandingiz' : 'Siz' }}</b>
                <span v-else class="small muted">Talaba #{{ r.position }}</span>
              </div>
              <b class="small" :class="scoreClass(r.score)">{{ r.score }}%</b>
            </div>
          </div>
        </div>

        <div v-if="data.languages?.length" class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><Languages :size="18" /></div><h2>Chet tillari</h2></div></div>
          <div v-for="l in data.languages" :key="l.language" class="list-item">
            <span class="small">{{ LANG_NAMES[l.language] }}</span>
            <span class="row" style="gap: 6px"><span class="badge grad">{{ l.level || '—' }}</span><span class="xs muted">{{ l.lessons_completed }} dars</span></span>
          </div>
        </div>
      </div>
    </div>

    <div class="card">
      <div class="card-head"><div class="ttl"><div class="ic"><ClipboardList :size="18" /></div><h2>Test tarixi</h2></div><span class="badge gray">{{ data.history.length }}</span></div>
      <div v-if="data.history.length" class="table-wrap">
        <table>
          <thead><tr><th>Sana</th><th>Test</th><th>Mavzu</th><th style="width: 220px">Natija</th></tr></thead>
          <tbody>
            <tr v-for="h in data.history" :key="h.id" :style="linkAttempts ? 'cursor: pointer' : ''" @click="linkAttempts && navigateTo(`/attempts/${h.id}`)">
              <td class="small muted">{{ fmtDate(h.created_at) }}</td>
              <td><b class="small">{{ h.quiz_title }}</b></td>
              <td class="small muted">{{ h.topic_title || '—' }}</td>
              <td><ScoreBar :value="h.score" /></td>
            </tr>
          </tbody>
        </table>
      </div>
      <EmptyState v-else :icon="ClipboardList" title="Hali test topshirilmagan" />
    </div>
  </div>
</template>
