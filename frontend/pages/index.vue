<script setup lang="ts">
import {
  ArrowRight, Bot, Brain, ChartColumn, GraduationCap, HeartHandshake, Languages, Lightbulb, ListChecks, LogIn, Moon,
  ShieldCheck, Sparkles, Sun, Target, Users, WandSparkles,
} from 'lucide-vue-next'
definePageMeta({ layout: 'blank' })
const auth = useAuth()
const { theme, toggle } = useTheme()
const loggedIn = computed(() => !!auth.token.value)

const roles = [
  { icon: GraduationCap, color: 'linear-gradient(135deg,#8b5cf6,#6366f1)', title: 'O‘qituvchi', text: 'Ma’ruza va taqdimotlarni yuklaydi, AI yordamida test yaratadi, tekshirib e’lon qiladi va natijalarni guruh kesimida kuzatadi.' },
  { icon: Sparkles, color: 'linear-gradient(135deg,#06b6d4,#3b82f6)', title: 'Talaba', text: '“Bilaman” — diagnostik test va xatolar tahlili. “Bilmayman” — mavzuni AI bilan bosqichma-bosqich o‘rganish.' },
  { icon: HeartHandshake, color: 'linear-gradient(135deg,#10b981,#06b6d4)', title: 'Ota-ona', text: 'Farzand roziligi bilan bog‘lanib, o‘zlashtirish, test natijalari va e’tibor talab qiladigan mavzularni ko‘radi.' },
]
const features = [
  { icon: WandSparkles, title: 'AI test generatsiyasi', text: 'Manba, savollar soni va qiyinlik — test loyihasi bir necha soniyada.' },
  { icon: Brain, title: 'Xatolar tahlili', text: 'Har bir xato sababi va individual topshiriqlar.' },
  { icon: Bot, title: 'Manbaga asoslangan AI', text: 'Javoblar o‘qituvchi yuklagan materialga tayanadi.' },
  { icon: Languages, title: 'ENG / RU', text: 'Diagnostika, A1–C1 darajalar va AI bilan amaliyot.' },
  { icon: ChartColumn, title: 'Ta’lim analitikasi', text: 'Kurs, guruh, fan va talaba kesimida natijalar.' },
  { icon: ShieldCheck, title: 'Maxfiylik', text: 'Rollar bo‘yicha ruxsat, rozilik asosidagi monitoring.' },
]
const flow = ['Fan va mavzu', 'Bilaman / Bilmayman', 'Diagnostik test', 'Xatolar tahlili', 'Individual topshiriq', 'Qayta baholash', 'Monitoring']
</script>

<template>
  <div>
    <section class="hero">
      <div class="blob" style="width: 520px; height: 520px; background: #7c3aed; top: -180px; left: -120px" />
      <div class="blob" style="width: 460px; height: 460px; background: #06b6d4; bottom: -200px; right: -80px; animation-delay: -5s" />
      <div class="blob" style="width: 300px; height: 300px; background: #4f46e5; top: 40%; left: 55%; animation-delay: -9s" />
      <nav class="landing-nav">
        <div class="brand" style="color: #fff; padding: 0"><div class="brand-mark"><Sparkles :size="20" /></div>BILIM AI</div>
        <div class="row">
          <button class="icon-btn" style="background: rgba(255,255,255,.08); border-color: rgba(255,255,255,.15); color: #fff" @click="toggle">
            <component :is="theme === 'dark' ? Sun : Moon" :size="18" />
          </button>
          <NuxtLink v-if="!loggedIn" to="/login" class="btn" style="background: rgba(255,255,255,.08); color: #fff; border-color: rgba(255,255,255,.18)"><LogIn :size="16" /> Kirish</NuxtLink>
        </div>
      </nav>
      <div style="position: relative">
        <div class="hero-badge fade-up"><Sparkles :size="14" /> Sun’iy intellektga asoslangan ta’lim platformasi</div>
        <h1 class="fade-up" style="animation-delay: .05s">Bilimni tekshirmaymiz — <span class="grad-text" style="background-image: linear-gradient(90deg,#c4b5fd,#67e8f9)">rivojlantiramiz</span></h1>
        <p class="fade-up" style="animation-delay: .1s">O‘qituvchi, talaba va ota-onani bitta tizimda birlashtiruvchi, har bir talabaning bilim darajasiga mos o‘quv yo‘lini quruvchi platforma.</p>
        <div class="row fade-up" style="justify-content: center; animation-delay: .15s">
          <NuxtLink v-if="loggedIn" to="/dashboard" class="btn btn-primary btn-lg">Kabinetga o‘tish <ArrowRight :size="18" /></NuxtLink>
          <template v-else>
            <NuxtLink to="/register" class="btn btn-primary btn-lg">Bepul boshlash <ArrowRight :size="18" /></NuxtLink>
            <NuxtLink to="/login" class="btn btn-lg">Demo kirish</NuxtLink>
          </template>
        </div>
      </div>
    </section>

    <div class="landing">
      <div class="grid g3">
        <div v-for="(r, i) in roles" :key="r.title" class="card hover feature fade-up" :style="{ animationDelay: `${i * 0.08}s` }">
          <div class="f-ic" :style="{ background: r.color }"><component :is="r.icon" :size="24" /></div>
          <h2>{{ r.title }}</h2>
          <p class="muted mt-sm">{{ r.text }}</p>
        </div>
      </div>

      <div class="card mt" style="margin-top: 28px">
        <div class="card-head"><div class="ttl"><div class="ic"><Target :size="18" /></div><h2>Individual ta’lim algoritmi</h2></div></div>
        <div class="flow">
          <template v-for="(f, i) in flow" :key="f">
            <span class="chip"><span class="badge grad" style="padding: 1px 7px">{{ i + 1 }}</span> {{ f }}</span>
            <ArrowRight v-if="i < flow.length - 1" :size="16" class="muted" />
          </template>
        </div>
        <div class="alert info mt" style="margin-bottom: 0"><Lightbulb :size="18" /> Ball serverda hisoblanadi: to‘g‘ri javoblar / jami savollar × 100. AI faqat tushuntirish va tavsiyalar uchun ishlatiladi.</div>
      </div>

      <div class="grid g3" style="margin-top: 28px">
        <div v-for="f in features" :key="f.title" class="card hover row nowrap" style="align-items: flex-start; gap: 14px">
          <div class="stat-ic tone-violet"><component :is="f.icon" :size="21" /></div>
          <div><h3>{{ f.title }}</h3><p class="small muted mt-sm" style="margin-bottom: 0">{{ f.text }}</p></div>
        </div>
      </div>
      <p class="center-text muted small" style="margin-top: 40px">BILIM AI — har bir inson uchun individual, hamyonbop va natijaga yo‘naltirilgan ta’lim sari.</p>
    </div>
  </div>
</template>
