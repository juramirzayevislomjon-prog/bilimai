<script setup lang="ts">
import { ArrowRight, Hourglass, Send, ShieldCheck, User, UserPlus, Users } from 'lucide-vue-next'
const { api } = useApi()
const toast = useToast()
const auth = useAuth()
const children = ref<any[] | null>(null)
const links = ref<any[]>([])
const progress = ref<Record<number, any>>({})
const form = reactive({ student_username: '', relation: '' })
const busy = ref(false)
const STATUS: Record<string, { label: string; cls: string }> = {
  pending: { label: 'Tasdiq kutilmoqda', cls: 'amber' }, approved: { label: 'Tasdiqlangan', cls: 'green' }, rejected: { label: 'Rad etilgan', cls: 'gray' },
}

async function load() {
  ;[children.value, links.value] = await Promise.all([api('/parent/children/'), api('/parent/links/')])
  for (const c of children.value!) api(`/parent/children/${c.id}/progress/`).then((p) => (progress.value[c.id] = p))
}
async function request() {
  busy.value = true
  try {
    await api('/parent/links/', { method: 'POST', body: form })
    toast.success('So‘rov yuborildi — farzandingiz kabinetida tasdiqlashi kerak')
    form.student_username = ''
    load()
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = false
  }
}
onMounted(load)
</script>

<template>
  <div>
    <PageHeader :title="`${greeting()}, ${firstName(auth.user.value?.full_name)}!`" subtitle="Farzandlaringizning akademik rivojlanishi" :icon="Users" />
    <div class="grid g-side">
      <div>
        <div v-if="!children" class="skeleton" style="height: 200px" />
        <NuxtLink v-for="c in children || []" :key="c.id" :to="`/parent/children/${c.id}`" class="card hover glow fade-up" style="display: block; color: inherit; margin-bottom: 18px">
          <div class="row nowrap" style="gap: 18px">
            <div class="avatar lg" style="width: 64px; height: 64px; font-size: 22px; border-radius: 18px">{{ initials(c.full_name) }}</div>
            <div class="grow" style="min-width: 0">
              <h2>{{ c.full_name }}</h2>
              <div class="small muted">{{ c.institution }} · {{ c.course }}-kurs · {{ c.group }}-guruh</div>
              <div v-if="progress[c.id]" class="row mt-sm">
                <span class="badge gray">{{ progress[c.id].attempts_count }} test</span>
                <span v-if="progress[c.id].rating?.position" class="badge amber">Guruhda {{ progress[c.id].rating.position }}/{{ progress[c.id].rating.total }}</span>
                <span v-if="progress[c.id].weak_topics.length" class="badge red">{{ progress[c.id].weak_topics.length }} zaif mavzu</span>
              </div>
            </div>
            <ProgressRing :value="progress[c.id]?.mastery" :size="84" :stroke="8" />
            <ArrowRight :size="20" class="muted desktop-only" />
          </div>
        </NuxtLink>
        <div v-if="children && !children.length" class="card"><EmptyState :icon="Users" title="Hali tasdiqlangan bog‘lanish yo‘q" text="O‘ng tomondagi forma orqali farzandingizga so‘rov yuboring" /></div>
      </div>
      <div class="stack">
        <div class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><UserPlus :size="18" /></div><h2>Farzandga bog‘lanish</h2></div></div>
          <form @submit.prevent="request">
            <div class="field"><label class="lbl">Farzandingizning BILIM AI logini</label><div class="input-icon"><User :size="17" /><input v-model="form.student_username" class="input" placeholder="masalan: student" required /></div></div>
            <div class="field"><label class="lbl">Kimligingiz</label>
              <div class="segmented full"><button v-for="r in ['Otasi', 'Onasi', 'Vasiysi']" :key="r" type="button" :class="{ on: form.relation === r }" @click="form.relation = r">{{ r }}</button></div>
            </div>
            <button class="btn btn-primary btn-block" :disabled="busy"><Send :size="16" /> So‘rov yuborish</button>
          </form>
          <p class="xs muted mt-sm row" style="gap: 6px"><ShieldCheck :size="13" /> Ma’lumotlar faqat farzandingiz roziligi bilan ochiladi</p>
        </div>
        <div v-if="links.length" class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><Hourglass :size="18" /></div><h2>Yuborilgan so‘rovlar</h2></div></div>
          <div v-for="l in links" :key="l.id" class="list-item">
            <div class="row nowrap" style="gap: 10px"><div class="avatar sm">{{ initials(l.student.full_name) }}</div><span class="small">{{ l.student.full_name || l.student.username }}</span></div>
            <span class="badge" :class="STATUS[l.status].cls">{{ STATUS[l.status].label }}</span>
          </div>
        </div>
      </div>
    </div>
  </div>
</template>
