<script setup lang="ts">
import { ArrowRight, Eye, EyeOff, GraduationCap, HeartHandshake, KeyRound, LoaderCircle, Sparkles, User } from 'lucide-vue-next'
definePageMeta({ layout: 'blank' })
const auth = useAuth()
const toast = useToast()
const form = reactive({ username: '', password: '' })
const show = ref(false)
const error = ref('')
const busy = ref(false)
const demos = [
  { u: 'teacher', label: 'O‘qituvchi', icon: GraduationCap },
  { u: 'student', label: 'Talaba', icon: Sparkles },
  { u: 'parent', label: 'Ota-ona', icon: HeartHandshake },
]

async function submit() {
  error.value = ''
  busy.value = true
  try {
    const u = await auth.login(form.username, form.password)
    toast.success(`Xush kelibsiz, ${firstName(u.full_name) || u.username}!`)
    await navigateTo(ROLE_HOME[u.role])
  } catch (e: any) {
    error.value = e?.response?.status === 401 ? 'Login yoki parol noto‘g‘ri' : errMsg(e)
  } finally {
    busy.value = false
  }
}
function demo(u: string) {
  form.username = u
  form.password = 'Demo12345!'
  submit()
}
</script>

<template>
  <div class="auth">
    <AuthArt />
    <div class="auth-form">
      <div class="auth-box fade-up">
        <NuxtLink to="/" class="brand" style="padding: 0 0 28px"><div class="brand-mark"><Sparkles :size="20" /></div>BILIM AI</NuxtLink>
        <h1>Qaytganingizdan xursandmiz 👋</h1>
        <p class="muted mt-sm">Kabinetingizga kirish uchun ma’lumotlarni kiriting</p>
        <div v-if="error" class="alert mt">{{ error }}</div>
        <form class="mt" @submit.prevent="submit">
          <div class="field">
            <label class="lbl">Login</label>
            <div class="input-icon"><User :size="17" /><input v-model="form.username" class="input" autocomplete="username" placeholder="login" required /></div>
          </div>
          <div class="field">
            <label class="lbl">Parol</label>
            <div class="input-icon">
              <KeyRound :size="17" />
              <input v-model="form.password" :type="show ? 'text' : 'password'" class="input" autocomplete="current-password" placeholder="••••••••" required />
              <button type="button" class="btn btn-ghost btn-icon btn-sm suffix" @click="show = !show"><component :is="show ? EyeOff : Eye" :size="16" /></button>
            </div>
          </div>
          <button class="btn btn-primary btn-lg btn-block" :disabled="busy">
            <LoaderCircle v-if="busy" :size="18" class="spin" /> Kirish <ArrowRight v-if="!busy" :size="18" />
          </button>
        </form>
        <div class="row mt" style="gap: 10px; margin: 24px 0 12px"><div class="grow" style="height: 1px; background: var(--border)" /><span class="xs muted">yoki demo akkaunt bilan</span><div class="grow" style="height: 1px; background: var(--border)" /></div>
        <div class="role-cards">
          <button v-for="d in demos" :key="d.u" class="role-card" :disabled="busy" @click="demo(d.u)"><component :is="d.icon" :size="20" />{{ d.label }}</button>
        </div>
        <p class="mt small muted center-text">Akkaunt yo‘qmi? <NuxtLink to="/register"><b>Ro‘yxatdan o‘ting</b></NuxtLink></p>
      </div>
    </div>
  </div>
</template>
