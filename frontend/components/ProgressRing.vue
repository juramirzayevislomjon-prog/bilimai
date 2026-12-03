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
      <b>{{ value == null ? '—' : `${Math.round(value)}%` }}</b>
      <div v-if="label" class="xs muted">{{ label }}</div>
    </div>
  </div>
</template>
