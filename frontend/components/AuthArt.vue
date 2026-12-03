<script setup lang="ts">
import { Bot, ChartLine, ShieldCheck, Sparkles } from 'lucide-vue-next'
const points = [
  { icon: Bot, text: 'Manbaga asoslangan AI yordamchi' },
  { icon: ChartLine, text: 'Shaxsiy progress va xatolar tahlili' },
  { icon: ShieldCheck, text: 'Rozilik asosidagi ota-ona monitoringi' },
]
</script>

<template>
  <div class="auth-art">
    <div class="blob" style="width: 420px; height: 420px; background: #7c3aed; top: -120px; left: -100px" />
    <div class="blob" style="width: 380px; height: 380px; background: #06b6d4; bottom: -140px; right: -100px; animation-delay: -6s" />
    <div class="brand" style="color: #fff; padding: 0; position: relative"><div class="brand-mark"><Sparkles :size="20" /></div>BILIM AI</div>
    <div style="position: relative">
      <h2>Har bir talaba uchun shaxsiy o‘quv yo‘li</h2>
      <p class="mt-sm">Diagnostik test, AI tushuntirishlar va individual topshiriqlar — bitta platformada.</p>
      <div class="col mt" style="gap: 12px; margin-top: 28px">
        <div v-for="p in points" :key="p.text" class="row" style="gap: 12px">
          <div class="li-ic" style="background: rgba(255,255,255,.1); color: #c4b5fd; width: 38px; height: 38px"><component :is="p.icon" :size="18" /></div>
          <span style="color: rgba(255,255,255,.85)">{{ p.text }}</span>
        </div>
      </div>
    </div>
    <div class="card" style="position: relative; background: rgba(255,255,255,.06); border-color: rgba(255,255,255,.12); color: #fff; backdrop-filter: blur(12px); max-width: 420px; box-shadow: none">
      <div class="row nowrap" style="gap: 12px">
        <div class="bot-av" style="width: 36px; height: 36px"><Bot :size="18" /></div>
        <div class="small" style="color: rgba(255,255,255,.85)">“Binar qidiruv har qadamda qidiruv sohasini ikki baravar qisqartiradi — shuning uchun 1024 ta elementda ko‘pi bilan 10 ta taqqoslash yetadi.”</div>
      </div>
    </div>
  </div>
</template>
