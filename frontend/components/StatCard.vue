<script setup lang="ts">
import type { Component } from 'vue'
const props = withDefaults(
  defineProps<{ icon: Component; label: string; value: number | string | null | undefined; suffix?: string; tone?: string; hint?: string; hintClass?: string }>(),
  { suffix: '', tone: 'violet', hint: '', hintClass: 'muted' },
)
const shown = ref<number | string>(typeof props.value === 'number' ? 0 : props.value ?? '—')

function animate(to: number) {
  const from = typeof shown.value === 'number' ? shown.value : 0
  const start = performance.now()
  const dur = 900
  const decimals = Number.isInteger(to) ? 0 : 1
  const step = (t: number) => {
    const k = Math.min(1, (t - start) / dur)
    const e = 1 - Math.pow(1 - k, 3)
    shown.value = Number((from + (to - from) * e).toFixed(decimals))
    if (k < 1) requestAnimationFrame(step)
  }
  requestAnimationFrame(step)
}
watch(() => props.value, (v) => (typeof v === 'number' ? animate(v) : (shown.value = v ?? '—')), { immediate: true })
</script>

<template>
  <div class="card hover stat fade-up">
    <div class="stat-ic" :class="`tone-${tone}`"><component :is="icon" :size="22" /></div>
    <div class="grow">
      <div class="v">{{ shown }}<span v-if="value != null && suffix" style="font-size: 18px; margin-left: 1px">{{ suffix }}</span></div>
      <div class="l">{{ label }}</div>
      <div v-if="hint" class="hint" :class="hintClass">{{ hint }}</div>
    </div>
  </div>
</template>
