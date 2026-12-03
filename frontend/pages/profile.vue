<script setup lang="ts">
import { Building2, CalendarDays, Camera, LoaderCircle, Mail, Phone, Save, ShieldCheck, UserRound } from 'lucide-vue-next'
const auth = useAuth()
const { api } = useApi()
const toast = useToast()
const u = auth.user.value!
const form = reactive<Record<string, any>>({
  full_name: u.full_name, email: u.email, institution: u.institution, position: u.position,
  academic_title: u.academic_title, subjects_taught: u.subjects_taught, birth_date: u.birth_date,
  course: u.course, group: u.group, phone: u.phone,
})
const avatar = ref<File | null>(null)
const preview = ref<string | null>(null)
const busy = ref(false)
const fileInput = ref<HTMLInputElement | null>(null)

function pick(e: Event) {
  const f = (e.target as HTMLInputElement).files?.[0]
  if (!f) return
  avatar.value = f
  preview.value = URL.createObjectURL(f)
}

async function save() {
  busy.value = true
  try {
    const fd = new FormData()
    for (const [k, v] of Object.entries(form)) fd.append(k, v == null ? '' : String(v))
    if (avatar.value) fd.append('avatar', avatar.value)
    auth.user.value = await api('/auth/me/', { method: 'PATCH', body: fd })
    avatar.value = null
    toast.success('Profil saqlandi')
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = false
  }
}
</script>

<template>
  <div>
    <PageHeader title="Shaxsiy profil" subtitle="Ma’lumotlaringizni yangilang" :icon="UserRound">
      <button class="btn btn-primary" :disabled="busy" @click="save"><LoaderCircle v-if="busy" :size="17" class="spin" /><Save v-else :size="17" /> Saqlash</button>
    </PageHeader>
    <div class="grid g-side" style="grid-template-columns: minmax(0, 1fr) minmax(0, 2fr)">
      <div class="card center-text">
        <div style="position: relative; display: inline-block">
          <img v-if="preview || auth.user.value?.avatar_url" :src="preview || auth.user.value?.avatar_url || ''" class="avatar lg" alt="" />
          <div v-else class="avatar lg">{{ initials(form.full_name || u.username) }}</div>
          <button class="icon-btn" style="position: absolute; right: -8px; bottom: -8px; width: 34px; height: 34px; border-radius: 11px" title="Rasmni o‘zgartirish" @click="fileInput?.click()"><Camera :size="16" /></button>
          <input ref="fileInput" type="file" accept="image/*" hidden @change="pick" />
        </div>
        <h2 class="mt">{{ form.full_name || u.username }}</h2>
        <p class="muted small">@{{ u.username }}</p>
        <span class="badge grad"><component :is="ROLE_ICONS[u.role]" :size="12" /> {{ ROLE_NAMES[u.role] }}</span>
        <div class="list mt" style="text-align: left">
          <div v-if="u.institution" class="list-item small"><span class="row" style="gap: 8px"><Building2 :size="15" class="muted" /> Muassasa</span><b>{{ u.institution }}</b></div>
          <div v-if="u.role === 'student'" class="list-item small"><span class="muted">Kurs / guruh</span><b>{{ u.course || '—' }} / {{ u.group || '—' }}</b></div>
          <div class="list-item small"><span class="row" style="gap: 8px"><ShieldCheck :size="15" class="good" /> Xavfsizlik</span><span class="badge green">JWT · himoyalangan</span></div>
        </div>
      </div>
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><UserRound :size="18" /></div><h2>Asosiy ma’lumotlar</h2></div></div>
        <div class="grid g2" style="gap: 0 14px">
          <div class="field"><label class="lbl">F.I.Sh.</label><div class="input-icon"><UserRound :size="17" /><input v-model="form.full_name" class="input" /></div></div>
          <div class="field"><label class="lbl">Email</label><div class="input-icon"><Mail :size="17" /><input v-model="form.email" class="input" /></div></div>
          <div class="field"><label class="lbl">Tug‘ilgan sana</label><div class="input-icon"><CalendarDays :size="17" /><input v-model="form.birth_date" type="date" class="input" /></div></div>
          <div class="field"><label class="lbl">Telefon</label><div class="input-icon"><Phone :size="17" /><input v-model="form.phone" class="input" placeholder="+998" /></div></div>
          <div v-if="u.role !== 'parent'" class="field"><label class="lbl">Ta’lim muassasasi</label><div class="input-icon"><Building2 :size="17" /><input v-model="form.institution" class="input" /></div></div>
          <template v-if="u.role === 'teacher'">
            <div class="field"><label class="lbl">Lavozim</label><input v-model="form.position" class="input" /></div>
            <div class="field"><label class="lbl">Unvon</label><input v-model="form.academic_title" class="input" /></div>
            <div class="field"><label class="lbl">Fanlar</label><input v-model="form.subjects_taught" class="input" /></div>
          </template>
          <template v-if="u.role === 'student'">
            <div class="field"><label class="lbl">Kurs</label><select v-model.number="form.course" class="input"><option :value="null">—</option><option v-for="c in 6" :key="c" :value="c">{{ c }}-kurs</option></select></div>
            <div class="field"><label class="lbl">Guruh</label><input v-model="form.group" class="input" /></div>
          </template>
        </div>
      </div>
    </div>
  </div>
</template>
