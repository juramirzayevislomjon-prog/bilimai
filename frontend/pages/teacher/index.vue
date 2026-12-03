<script setup lang="ts">
import { KIND_ICONS, KIND_TONES } from '~/utils/icons'
import { KIND_NAMES } from '~/utils/format'
import { ArrowRight, BookOpen, ChartColumn, FolderOpen, Layers, LayoutDashboard, LoaderCircle, Plus, Rocket, Trash2, Users, WandSparkles, X } from 'lucide-vue-next'
const { api } = useApi()
const auth = useAuth()
const toast = useToast()
const { confirm } = useConfirm()
const subjects = ref<any[] | null>(null)
const stats = ref<any>(null)
const showForm = ref(false)
const busy = ref(false)
const form = reactive({ name: '', description: '', group: '' })

async function load() {
  ;[subjects.value, stats.value] = await Promise.all([api('/subjects/'), api('/materials/stats/')])
}
async function create() {
  busy.value = true
  try {
    const s = await api('/subjects/', { method: 'POST', body: form })
    Object.assign(form, { name: '', description: '', group: '' })
    showForm.value = false
    toast.success(`“${s.name}” fani qo‘shildi`)
    load()
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = false
  }
}
async function remove(s: any) {
  if (!(await confirm({ title: `“${s.name}” o‘chirilsinmi?`, text: 'Fanning barcha mavzulari, materiallari va testlari ham o‘chiriladi.', okText: 'O‘chirish', danger: true }))) return
  await api(`/subjects/${s.id}/`, { method: 'DELETE' })
  toast.success('Fan o‘chirildi')
  load()
}
const maxKind = computed(() => Math.max(1, ...Object.values(stats.value?.by_kind || {}).map((v: any) => v.count)))
onMounted(load)
</script>

<template>
  <div>
    <PageHeader :title="`${greeting()}, ${firstName(auth.user.value?.full_name)}!`" :subtitle="`${auth.user.value?.position || 'O‘qituvchi'} · ${auth.user.value?.institution}`" :icon="LayoutDashboard">
      <NuxtLink to="/teacher/results" class="btn"><ChartColumn :size="17" /> Natijalar</NuxtLink>
      <button class="btn btn-primary" @click="showForm = !showForm"><component :is="showForm ? X : Plus" :size="17" /> Yangi fan</button>
    </PageHeader>

    <div class="grid g4">
      <StatCard :icon="BookOpen" label="Fanlar" :value="stats?.subjects ?? null" tone="violet" />
      <StatCard :icon="Layers" label="Mavzular" :value="stats?.topics ?? null" tone="blue" />
      <StatCard :icon="FolderOpen" label="Materiallar" :value="stats?.total ?? null" tone="cyan" :hint="stats ? fmtSize(stats.total_size) : ''" />
      <StatCard :icon="Rocket" label="E’lon qilingan testlar" :value="stats?.published ?? null" :suffix="stats ? `/${stats.quizzes}` : ''" tone="green" />
    </div>

    <Transition name="fade">
      <div v-if="showForm" class="card glow" style="margin-top: 18px">
        <div class="card-head"><div class="ttl"><div class="ic"><Plus :size="18" /></div><h2>Yangi fan qo‘shish</h2></div></div>
        <form class="grid g3" style="gap: 14px; align-items: end" @submit.prevent="create">
          <div><label class="lbl">Fan nomi</label><input v-model="form.name" class="input" placeholder="Masalan: Diskret matematika" required /></div>
          <div><label class="lbl">Guruh</label><input v-model="form.group" class="input" placeholder="Bo‘sh — barcha guruhlar" /></div>
          <div><label class="lbl">Tavsif</label><input v-model="form.description" class="input" placeholder="Qisqacha" /></div>
          <div><button class="btn btn-primary" :disabled="busy"><LoaderCircle v-if="busy" :size="17" class="spin" /> Qo‘shish</button></div>
        </form>
      </div>
    </Transition>

    <div class="grid g-side" style="margin-top: 18px">
      <div>
        <div class="row between" style="margin-bottom: 12px"><h2>Mening fanlarim</h2><span class="badge gray">{{ subjects?.length ?? 0 }}</span></div>
        <div v-if="!subjects" class="grid g2"><div v-for="i in 4" :key="i" class="skeleton" style="height: 150px" /></div>
        <div v-else-if="subjects.length" class="grid g2">
          <NuxtLink v-for="(s, i) in subjects" :key="s.id" :to="`/teacher/subjects/${s.id}`" class="card hover fade-up" style="color: inherit; padding: 0; overflow: hidden" :style="{ animationDelay: `${i * 0.05}s` }">
            <div style="height: 6px" :style="{ background: SUBJECT_GRADS[i % SUBJECT_GRADS.length] }" />
            <div style="padding: 20px">
              <div class="row between nowrap" style="align-items: flex-start">
                <div class="li-ic" :style="{ background: SUBJECT_GRADS[i % SUBJECT_GRADS.length], color: '#fff' }"><BookOpen :size="19" /></div>
                <button class="btn btn-ghost btn-icon btn-sm btn-danger" title="O‘chirish" @click.prevent="remove(s)"><Trash2 :size="15" /></button>
              </div>
              <h3 class="mt-sm" style="margin-top: 14px">{{ s.name }}</h3>
              <p class="small muted" style="min-height: 42px; margin: 4px 0 12px">{{ s.description || 'Tavsif yo‘q' }}</p>
              <div class="row between">
                <span class="row xs muted" style="gap: 12px"><span class="row" style="gap: 4px"><Layers :size="13" /> {{ s.topics_count }} mavzu</span><span class="row" style="gap: 4px"><Users :size="13" /> {{ s.group || 'Barcha guruhlar' }}</span></span>
                <ArrowRight :size="16" class="muted" />
              </div>
            </div>
          </NuxtLink>
        </div>
        <div v-else class="card"><EmptyState :icon="BookOpen" title="Hali fan qo‘shilmagan" text="Birinchi fanni yarating va material yuklang"><button class="btn btn-primary" @click="showForm = true"><Plus :size="16" /> Fan qo‘shish</button></EmptyState></div>
      </div>

      <div class="stack">
        <div class="card tint">
          <div class="row nowrap" style="gap: 14px; align-items: flex-start">
            <div class="bot-av" style="width: 44px; height: 44px; border-radius: 14px"><WandSparkles :size="21" /></div>
            <div>
              <h3>AI bilan test yaratish</h3>
              <p class="small muted mt-sm">Mavzuga material yuklang — AI manba asosida test loyihasini tuzadi. Siz tekshirib, e’lon qilasiz.</p>
            </div>
          </div>
        </div>
        <div class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><FolderOpen :size="18" /></div><h2>Materiallar statistikasi</h2></div></div>
          <template v-if="stats">
            <div v-for="(v, k) in stats.by_kind" :key="k" style="margin-bottom: 14px">
              <div class="row between small" style="margin-bottom: 6px">
                <span class="row" style="gap: 8px"><span class="li-ic" :class="KIND_TONES[k]" style="width: 28px; height: 28px; border-radius: 8px"><component :is="KIND_ICONS[k]" :size="14" /></span>{{ KIND_NAMES[k] }}</span>
                <span class="muted">{{ v.count }} ta · {{ fmtSize(v.size) }}</span>
              </div>
              <div class="bar"><i :style="{ width: `${(v.count / maxKind) * 100}%` }" /></div>
            </div>
            <EmptyState v-if="!stats.total" :icon="FolderOpen" title="Material yuklanmagan" />
            <div v-if="stats.by_subject.length" class="list mt" style="border-top: 1px solid var(--border); padding-top: 8px">
              <div v-for="s in stats.by_subject" :key="s.id" class="list-item small"><span class="muted">{{ s.name }}</span><b>{{ s.count }} ta</b></div>
            </div>
          </template>
          <div v-else class="skeleton" style="height: 160px" />
        </div>
      </div>
    </div>
  </div>
</template>
