<script setup lang="ts">
import { Bot, BookOpen, Lightbulb, ShieldCheck } from 'lucide-vue-next'
const suggestions = [
  'Algoritm nima? Oddiy misol bilan tushuntiring',
  'SQL da JOIN turlarini taqqoslang',
  'Inflyatsiya va deflyatsiya farqi nimada?',
  'Meni 3 ta savol bilan sinab ko‘ring',
]
</script>

<template>
  <div>
    <PageHeader title="AI yordamchi" subtitle="Erkin savol-javob, tushuntirish va bilimni sinash" :icon="Bot" />
    <div class="grid g-side" style="grid-template-columns: minmax(0, 2.4fr) minmax(0, 1fr)">
      <div class="card"><ChatBox mode="general" :suggestions="suggestions" /></div>
      <div class="stack">
        <div class="card tint">
          <div class="card-head"><div class="ttl"><div class="ic"><Lightbulb :size="18" /></div><h2>Maslahatlar</h2></div></div>
          <ul class="small muted" style="padding-left: 18px; margin: 0; line-height: 1.8">
            <li>Savolni aniq va qisqa bering</li>
            <li>“Misol bilan tushuntiring” deb so‘rang</li>
            <li>“Meni sinab ko‘ring” — bilimni tekshirish uchun</li>
          </ul>
        </div>
        <div class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><BookOpen :size="18" /></div><h2>Mavzu bo‘yicha savol</h2></div></div>
          <p class="small muted">Aniq fan mavzusi bo‘yicha savollarni mavzu sahifasida bering — u yerda AI o‘qituvchi yuklagan manbaga tayanadi.</p>
        </div>
        <div class="card">
          <div class="row nowrap" style="gap: 12px; align-items: flex-start"><div class="stat-ic tone-green" style="width: 38px; height: 38px"><ShieldCheck :size="18" /></div>
            <p class="small muted" style="margin: 0">Shaxsiy ma’lumotlaringiz AI xizmatiga yuborilmaydi.</p></div>
        </div>
      </div>
    </div>
  </div>
</template>
