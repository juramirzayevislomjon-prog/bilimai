<script setup lang="ts">
import { ArrowLeft, ArrowRight, Building2, CalendarDays, Check, Eye, EyeOff, GraduationCap, HeartHandshake, KeyRound, LoaderCircle, Mail, Sparkles, User, UserRound } from 'lucide-vue-next'
definePageMeta({ layout: 'blank' })
const auth = useAuth()
const toast = useToast()
const config = useRuntimeConfig()
const step = ref(1)
const show = ref(false)
const form = reactive<Record<string, any>>({
  role: 'student', username: '', password: '', full_name: '', email: '', institution: '',
  position: '', academic_title: '', subjects_taught: '', course: null, group: '', birth_date: null,
})
const error = ref('')
const busy = ref(false)
const roles = [
  { v: 'student', label: 'Talaba', icon: Sparkles },
  { v: 'teacher', label: 'O‘qituvchi', icon: GraduationCap },
  { v: 'parent', label: 'Ota-ona', icon: HeartHandshake },
]
const strength = computed(() => {
  const p = form.password
  let s = 0
  if (p.length >= 8) s++
  if (/[A-Z]/.test(p) && /[a-z]/.test(p)) s++
  if (/\d/.test(p)) s++
  if (/[^A-Za-z0-9]/.test(p)) s++
  return s
})
const strengthLabel = ['Juda zaif', 'Zaif', 'O‘rtacha', 'Yaxshi', 'Kuchli']

function next() {
  error.value = ''
  if (!form.username || form.password.length < 8 || !form.full_name) {
    error.value = 'Login, F.I.Sh. va kamida 8 belgili parolni kiriting'
    return
  }
  step.value = 2
}

async function submit() {
  error.value = ''
  busy.value = true
  try {
    const body = Object.fromEntries(Object.entries(form).filter(([, v]) => v !== '' && v !== null))
    await $fetch('/auth/register/', { baseURL: config.public.apiBase as string, method: 'POST', body })
    const u = await auth.login(form.username, form.password)
    toast.success('Akkaunt yaratildi. Xush kelibsiz!')
    await navigateTo(ROLE_HOME[u.role])
  } catch (e) {
    error.value = errMsg(e)
    step.value = 1
  } finally {
    busy.value = false
  }
}
</script>

<template>
  <div class="auth">
    <AuthArt />
    <div class="auth-form">
      <div class="auth-box fade-up" style="max-width: 460px">
        <NuxtLink to="/" class="brand" style="padding: 0 0 24px"><div class="brand-mark"><Sparkles :size="20" /></div>BILIM AI</NuxtLink>
        <h1>Akkaunt yaratish</h1>
        <p class="muted mt-sm">Bir daqiqada ro‘yxatdan o‘ting</p>
        <div class="steps mt" style="margin: 22px 0">
          <div class="step" :class="{ on: step >= 1 }"><span class="n"><Check v-if="step > 1" :size="14" /><template v-else>1</template></span>Hisob<span class="ln" /></div>
          <div class="step" :class="{ on: step >= 2 }" style="flex: 0 0 auto"><span class="n">2</span>Profil</div>
        </div>
        <div v-if="error" class="alert">{{ error }}</div>

        <form v-if="step === 1" @submit.prevent="next">
          <label class="lbl">Rolingiz</label>
          <div class="role-cards field">
            <button v-for="r in roles" :key="r.v" type="button" class="role-card" :class="{ on: form.role === r.v }" @click="form.role = r.v">
              <component :is="r.icon" :size="20" />{{ r.label }}
            </button>
          </div>
          <div class="field"><label class="lbl">F.I.Sh.</label><div class="input-icon"><UserRound :size="17" /><input v-model="form.full_name" class="input" placeholder="Familiya Ism Sharif" required /></div></div>
          <div class="field"><label class="lbl">Login</label><div class="input-icon"><User :size="17" /><input v-model="form.username" class="input" placeholder="masalan: jasur_aliyev" required /></div></div>
          <div class="field">
            <label class="lbl">Parol</label>
            <div class="input-icon">
              <KeyRound :size="17" />
              <input v-model="form.password" :type="show ? 'text' : 'password'" class="input" placeholder="Kamida 8 belgi" required />
              <button type="button" class="btn btn-ghost btn-icon btn-sm suffix" @click="show = !show"><component :is="show ? EyeOff : Eye" :size="16" /></button>
            </div>
            <div v-if="form.password" class="row nowrap mt-sm" style="gap: 6px">
              <div v-for="i in 4" :key="i" class="grow" style="height: 4px; border-radius: 9px; transition: background .3s"
                   :style="{ background: i <= strength ? ['var(--red)', 'var(--amber)', 'var(--blue)', 'var(--green)'][strength - 1] : 'var(--surface-3)' }" />
              <span class="xs muted" style="min-width: 70px; text-align: right">{{ strengthLabel[strength] }}</span>
            </div>
          </div>
          <button class="btn btn-primary btn-lg btn-block">Davom etish <ArrowRight :size="18" /></button>
        </form>

        <form v-else @submit.prevent="submit">
          <div class="grid g2" style="gap: 0 12px">
            <div class="field"><label class="lbl">Email</label><div class="input-icon"><Mail :size="17" /><input v-model="form.email" type="email" class="input" placeholder="ixtiyoriy" /></div></div>
            <div class="field"><label class="lbl">Tug‘ilgan sana</label><div class="input-icon"><CalendarDays :size="17" /><input v-model="form.birth_date" type="date" class="input" /></div></div>
          </div>
          <div v-if="form.role !== 'parent'" class="field"><label class="lbl">Ta’lim muassasasi</label><div class="input-icon"><Building2 :size="17" /><input v-model="form.institution" class="input" placeholder="Demo universiteti" required /></div></div>
          <template v-if="form.role === 'teacher'">
            <div class="grid g2" style="gap: 0 12px">
              <div class="field"><label class="lbl">Lavozim</label><input v-model="form.position" class="input" placeholder="Dotsent" /></div>
              <div class="field"><label class="lbl">Unvon</label><input v-model="form.academic_title" class="input" placeholder="PhD" /></div>
            </div>
            <div class="field"><label class="lbl">Fanlar</label><input v-model="form.subjects_taught" class="input" placeholder="Informatika, Matematika" /></div>
          </template>
          <div v-if="form.role === 'student'" class="grid g2" style="gap: 0 12px">
            <div class="field"><label class="lbl">Kurs</label><select v-model.number="form.course" class="input"><option :value="null">Tanlang</option><option v-for="c in 6" :key="c" :value="c">{{ c }}-kurs</option></select></div>
            <div class="field"><label class="lbl">Guruh</label><input v-model="form.group" class="input" placeholder="101" /></div>
          </div>
          <div v-if="form.role === 'parent'" class="alert info"><HeartHandshake :size="18" /> Ro‘yxatdan o‘tgach, farzandingiz logini orqali bog‘lanish so‘rovini yuborasiz.</div>
          <div class="row nowrap">
            <button type="button" class="btn btn-lg" @click="step = 1"><ArrowLeft :size="18" /></button>
            <button class="btn btn-primary btn-lg grow" :disabled="busy"><LoaderCircle v-if="busy" :size="18" class="spin" /> Ro‘yxatdan o‘tish</button>
          </div>
        </form>
        <p class="mt small muted center-text">Akkaunt bormi? <NuxtLink to="/login"><b>Kirish</b></NuxtLink></p>
      </div>
    </div>
  </div>
</template>
