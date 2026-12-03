<script setup lang="ts">
const props = withDefaults(defineProps<{ points: { label: string; value: number }[]; height?: number }>(), { height: 220 })
const W = 640
const P = { l: 34, r: 12, t: 14, b: 26 }
const uid = `ac${Math.random().toString(36).slice(2, 8)}`
const hover = ref<number | null>(null)

const coords = computed(() => {
  const n = props.points.length
  const iw = W - P.l - P.r
  const ih = props.height - P.t - P.b
  return props.points.map((p, i) => ({
    x: P.l + (n === 1 ? iw / 2 : (iw * i) / (n - 1)),
    y: P.t + ih * (1 - Math.max(0, Math.min(100, p.value)) / 100),
    ...p,
  }))
})
const line = computed(() => {
  const c = coords.value
  if (!c.length) return ''
  let d = `M${c[0].x},${c[0].y}`
  for (let i = 1; i < c.length; i++) {
    const mx = (c[i - 1].x + c[i].x) / 2
    d += ` C${mx},${c[i - 1].y} ${mx},${c[i].y} ${c[i].x},${c[i].y}`
  }
  return d
})
const area = computed(() => {
  const c = coords.value
  if (!c.length) return ''
  const base = props.height - P.b
  return `${line.value} L${c[c.length - 1].x},${base} L${c[0].x},${base} Z`
})
const grid = [0, 25, 50, 75, 100]
const gy = (v: number) => P.t + (props.height - P.t - P.b) * (1 - v / 100)
</script>

<template>
  <div style="position: relative">
    <svg :viewBox="`0 0 ${W} ${height}`" width="100%" style="overflow: visible; display: block">
      <defs>
        <linearGradient :id="`${uid}f`" x1="0" y1="0" x2="0" y2="1">
          <stop offset="0" stop-color="#7c3aed" stop-opacity=".28" /><stop offset="1" stop-color="#06b6d4" stop-opacity="0" />
        </linearGradient>
        <linearGradient :id="`${uid}s`" x1="0" y1="0" x2="1" y2="0">
          <stop offset="0" stop-color="#8b5cf6" /><stop offset="1" stop-color="#06b6d4" />
        </linearGradient>
      </defs>
      <g v-for="g in grid" :key="g">
        <line :x1="P.l" :x2="W - P.r" :y1="gy(g)" :y2="gy(g)" stroke="var(--border)" stroke-dasharray="4 4" />
        <text :x="P.l - 8" :y="gy(g) + 4" text-anchor="end" font-size="11" fill="var(--muted)">{{ g }}</text>
      </g>
      <path :d="area" :fill="`url(#${uid}f)`" />
      <path :d="line" fill="none" :stroke="`url(#${uid}s)`" stroke-width="3" stroke-linecap="round" />
      <g v-for="(p, i) in coords" :key="i" @mouseenter="hover = i" @mouseleave="hover = null" style="cursor: pointer">
        <rect :x="p.x - 14" :y="P.t" width="28" :height="height - P.t - P.b" fill="transparent" />
        <line v-if="hover === i" :x1="p.x" :x2="p.x" :y1="P.t" :y2="height - P.b" stroke="var(--primary)" stroke-opacity=".3" />
        <circle :cx="p.x" :cy="p.y" :r="hover === i ? 6 : 4" fill="var(--surface)" stroke="#6d4aff" stroke-width="2.5" />
      </g>
    </svg>
    <div v-if="hover !== null" class="card" style="position: absolute; padding: 8px 12px; pointer-events: none; transform: translate(-50%, -115%); white-space: nowrap; border-radius: 12px"
         :style="{ left: `${(coords[hover].x / W) * 100}%`, top: `${(coords[hover].y / height) * 100}%` }">
      <b :class="scoreClass(coords[hover].value)">{{ coords[hover].value }}%</b>
      <span class="xs muted" style="margin-left: 6px">{{ coords[hover].label }}</span>
    </div>
  </div>
</template>
