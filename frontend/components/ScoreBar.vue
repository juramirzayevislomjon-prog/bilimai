<script setup lang="ts">
const props = defineProps<{ value: number | null | undefined; width?: string }>()
const mounted = ref(false)
onMounted(() => requestAnimationFrame(() => (mounted.value = true)))
</script>

<template>
  <div class="row nowrap" :style="{ gap: '10px', minWidth: width || '150px' }">
    <div class="bar grow"><i :class="scoreClass(value)" :style="{ width: `${mounted ? value ?? 0 : 0}%` }" /></div>
    <b class="small" :class="scoreClass(value)" style="min-width: 40px; text-align: right">{{ value == null ? '—' : `${Math.round(value)}%` }}</b>
  </div>
</template>
