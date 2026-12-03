<script setup lang="ts">
import { Sparkles } from 'lucide-vue-next'
const { status, load, label } = useAiStatus()
onMounted(() => load())
const tip = computed(() => {
  const s = status.value
  if (!s) return ''
  if (s.configured) return `AI ulangan: ${s.provider} (${s.model})`
  if (s.missing_key) return '.env faylida API kalit ko‘rsatilmagan — demo rejim ishlayapti'
  return 'AI kaliti ulanmagan: javoblar demo rejimda (qoidalar va manba matni asosida)'
})
</script>

<template>
  <span v-if="status" class="badge desktop-only" :class="status.configured ? 'green' : 'amber'" :title="tip" style="padding: 7px 12px; cursor: help">
    <span style="width: 7px; height: 7px; border-radius: 50%; background: currentColor" :style="status.configured ? 'box-shadow: 0 0 0 3px rgba(16,185,129,.25)' : ''" />
    <Sparkles :size="13" /> {{ label }}
  </span>
</template>
