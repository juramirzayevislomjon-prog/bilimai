<script setup lang="ts">
import { ChartColumn, ClipboardList, Download, Layers, Search, Target, Trophy, Users, X } from 'lucide-vue-next'
const route = useRoute()
const { api } = useApi()
const subjects = ref<any[]>([])
const data = ref<any>(null)
const f = reactive<Record<string, any>>({ subject: '', group: '', course: '', quiz: route.query.quiz || '' })
const tab = ref<'students' | 'attempts'>('students')
const search = ref('')
const sortKey = ref<'avg' | 'best' | 'n' | 'name'>('avg')
const sortDir = ref<1 | -1>(1)

async function load() {
  const query = Object.fromEntries(Object.entries(f).filter(([, v]) => v !== '' && v != null))
  data.value = await api('/teacher/results/', { query })
}
watch(f, load)
onMounted(async () => {
  subjects.value = await api('/subjects/')
  load()
})

const students = computed(() => {
  const s = search.value.toLowerCase()
  return (data.value?.by_student || [])
    .filter((r: any) => !s || (r.student.full_name || r.student.username).toLowerCase().includes(s))
    .sort((a: any, b: any) => {
      const va = sortKey.value === 'name' ? a.student.full_name : a[sortKey.value]
      const vb = sortKey.value === 'name' ? b.student.full_name : b[sortKey.value]
      return (va > vb ? 1 : va < vb ? -1 : 0) * sortDir.value
    })
})
function sortBy(k: typeof sortKey.value) {
  sortDir.value = sortKey.value === k ? (-sortDir.value as 1 | -1) : 1
  sortKey.value = k
}
const best = computed(() => [...(data.value?.by_student || [])].sort((a: any, b: any) => b.avg - a.avg)[0])

function exportCsv() {
  const rows = [['Talaba', 'Kurs', 'Guruh', 'Urinishlar', 'Eng yaxshi', 'O‘rtacha']]
  for (const r of students.value) rows.push([r.student.full_name, r.student.course ?? '', r.student.group, r.n, r.best, r.avg])
  const csv = '﻿' + rows.map((r) => r.map((v: any) => `"${String(v).replace(/"/g, '""')}"`).join(',')).join('\n')
  const a = document.createElement('a')
  a.href = URL.createObjectURL(new Blob([csv], { type: 'text/csv;charset=utf-8' }))
  a.download = 'bilimai-natijalar.csv'
  a.click()
}
</script>

<template>
  <div>
    <PageHeader title="Natijalar paneli" subtitle="Kurs, guruh, fan va talaba kesimida tahlil" :icon="ChartColumn">
      <button class="btn" :disabled="!data?.by_student.length" @click="exportCsv"><Download :size="17" /> CSV yuklab olish</button>
    </PageHeader>

    <div class="card" style="padding: 16px 20px">
      <div class="row" style="gap: 12px">
        <select v-model="f.subject" class="input" style="width: auto; min-width: 200px"><option value="">Barcha fanlar</option><option v-for="s in subjects" :key="s.id" :value="s.id">{{ s.name }}</option></select>
        <div class="segmented">
          <button :class="{ on: !f.group }" @click="f.group = ''">Barcha guruhlar</button>
          <button v-for="g in data?.groups || []" :key="g" :class="{ on: f.group === g }" @click="f.group = g">{{ g }}</button>
        </div>
        <div class="segmented">
          <button :class="{ on: !f.course }" @click="f.course = ''">Barcha kurslar</button>
          <button v-for="c in 4" :key="c" :class="{ on: f.course === c }" @click="f.course = c">{{ c }}-kurs</button>
        </div>
        <button v-if="f.quiz" class="chip" @click="f.quiz = ''">Faqat tanlangan test <X :size="13" /></button>
      </div>
    </div>

    <div class="grid g4" style="margin-top: 18px">
      <StatCard :icon="Target" label="O‘rtacha natija" :value="data?.summary.avg ?? null" suffix="%" tone="violet" />
      <StatCard :icon="Users" label="Talabalar" :value="data?.summary.students ?? null" tone="blue" />
      <StatCard :icon="ClipboardList" label="Urinishlar" :value="data?.summary.attempts ?? null" tone="cyan" />
      <StatCard :icon="Trophy" label="Eng yuqori o‘rtacha" :value="best?.avg ?? null" suffix="%" tone="amber" :hint="best ? best.student.full_name : ''" />
    </div>

    <div v-if="data" class="grid g2" style="margin-top: 18px">
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><Users :size="18" /></div><h2>Guruhlar bo‘yicha</h2></div></div>
        <div v-for="g in data.by_group" :key="g.group" class="list-item">
          <div class="row nowrap" style="gap: 12px"><div class="li-ic tone-blue" style="font-weight: 800; font-size: 13px">{{ g.group }}</div><span class="small muted">{{ g.n }} urinish</span></div>
          <ScoreBar :value="g.avg" width="220px" />
        </div>
        <EmptyState v-if="!data.by_group.length" :icon="Users" title="Ma’lumot yo‘q" />
      </div>
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><Layers :size="18" /></div><div><h2>Mavzular bo‘yicha</h2><span class="xs muted">Qiyindan osonga</span></div></div></div>
        <div v-for="t in data.by_topic" :key="t.id" class="list-item">
          <span class="small grow truncate">{{ t.title }} <span class="muted">· {{ t.n }}</span></span>
          <ScoreBar :value="t.avg" width="200px" />
        </div>
        <EmptyState v-if="!data.by_topic.length" :icon="Layers" title="Ma’lumot yo‘q" />
      </div>
    </div>

    <div v-if="data" class="card" style="margin-top: 18px">
      <div class="row between" style="margin-bottom: 4px">
        <div class="tabs" style="border: 0; margin: 0">
          <button :class="{ active: tab === 'students' }" @click="tab = 'students'"><Users :size="16" /> Talabalar <span class="badge gray">{{ data.by_student.length }}</span></button>
          <button :class="{ active: tab === 'attempts' }" @click="tab = 'attempts'"><ClipboardList :size="16" /> Urinishlar <span class="badge gray">{{ data.attempts.length }}</span></button>
        </div>
        <div v-if="tab === 'students'" class="input-icon" style="width: 260px"><Search :size="16" /><input v-model="search" class="input" placeholder="Talabani qidirish…" /></div>
      </div>
      <div class="table-wrap">
        <table v-if="tab === 'students'">
          <thead><tr>
            <th style="cursor: pointer" @click="sortBy('name')">Talaba</th><th>Kurs / guruh</th>
            <th style="cursor: pointer" @click="sortBy('n')">Urinish</th><th style="cursor: pointer" @click="sortBy('best')">Eng yaxshi</th>
            <th style="cursor: pointer; width: 240px" @click="sortBy('avg')">O‘rtacha {{ sortKey === 'avg' ? (sortDir === 1 ? '↑' : '↓') : '' }}</th>
          </tr></thead>
          <tbody>
            <tr v-for="r in students" :key="r.student.id">
              <td><div class="row nowrap" style="gap: 10px"><div class="avatar sm">{{ initials(r.student.full_name) }}</div><b class="small">{{ r.student.full_name || r.student.username }}</b></div></td>
              <td class="small muted">{{ r.student.course || '—' }}-kurs · {{ r.student.group || '—' }}</td>
              <td class="small">{{ r.n }}</td><td class="small"><b :class="scoreClass(r.best)">{{ r.best }}%</b></td>
              <td><ScoreBar :value="r.avg" /></td>
            </tr>
          </tbody>
        </table>
        <table v-else>
          <thead><tr><th>Sana</th><th>Talaba</th><th>Test</th><th style="width: 220px">Natija</th></tr></thead>
          <tbody>
            <tr v-for="a in data.attempts" :key="a.id" style="cursor: pointer" @click="navigateTo(`/attempts/${a.id}`)">
              <td class="small muted">{{ fmtDate(a.created_at) }}</td>
              <td><div class="row nowrap" style="gap: 10px"><div class="avatar sm">{{ initials(a.student.full_name) }}</div><span class="small">{{ a.student.full_name }}</span></div></td>
              <td class="small">{{ a.quiz_title }}</td>
              <td><ScoreBar :value="a.score" /></td>
            </tr>
          </tbody>
        </table>
      </div>
      <EmptyState v-if="!data.attempts.length" :icon="ClipboardList" title="Natijalar yo‘q" text="Filtrlarni o‘zgartirib ko‘ring" />
    </div>
  </div>
</template>
