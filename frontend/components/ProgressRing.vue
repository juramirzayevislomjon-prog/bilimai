<script setup lang="ts">
const props = withDefaults(defineProps<{ value: number | null | undefined; size?: number; stroke?: number; label?: string }>(), {
  size: 132, stroke: 11, label: '',
})
const uid = `rg${Math.random().toString(36).slice(2, 8)}`
const r = computed(() => (props.size - props.stroke) / 2)
const c = computed(() => 2 * Math.PI * r.value)
const mounted = ref(false)
onMounted(() => requestAnimationFrame(() => (mounted.value = true)))
const offset = computed(() => c.value * (1 - (mounted.value ? Math.min(100, props.value ?? 0) : 0) / 100))
// Matn halqa ichiga sig'ishi uchun shrift o'lchami halqa o'lchamiga moslanadi
const fontSize = computed(() => Math.max(11, Math.min(26, Math.round((props.size - props.stroke * 2) * 0.3))))
</script>

<template>
  <div class="ring-wrap" :style="{ width: `${size}px`, height: `${size}px` }">
    <svg :width="size" :height="size" style="transform: rotate(-90deg)">
      <defs>
        <linearGradient :id="uid" x1="0" y1="0" x2="1" y2="1">
          <stop offset="0" stop-color="#8b5cf6" /><stop offset=".5" stop-color="#6366f1" /><stop offset="1" stop-color="#06b6d4" />
        </linearGradient>
      </defs>
      <circle :cx="size / 2" :cy="size / 2" :r="r" fill="none" stroke="var(--surface-3)" :stroke-width="stroke" />
      <circle :cx="size / 2" :cy="size / 2" :r="r" fill="none" :stroke="`url(#${uid})`" :stroke-width="stroke" stroke-linecap="round"
              :stroke-dasharray="c" :stroke-dashoffset="offset" />
    </svg>
    <div class="ring-val">
      <b :style="{ fontSize: `${fontSize}px` }">
        <template v-if="value == null">—</template>
        <template v-else>{{ Math.round(value) }}<small class="ring-pct">%</small></template>
      </b>
      <div v-if="label && size >= 100" class="xs muted">{{ label }}</div>
    </div>
  </div>
</template>
