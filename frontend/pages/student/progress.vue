<script setup lang="ts">
import { ChartLine } from 'lucide-vue-next'
const { api } = useApi()
const data = ref<any>(null)
onMounted(async () => (data.value = await api('/student/progress/')))
</script>

<template>
  <div>
    <PageHeader title="Progress va reyting" subtitle="O‘zlashtirish, dinamika, test tarixi va guruhdagi o‘rningiz" :icon="ChartLine" />
    <ProgressView v-if="data" :data="data" link-attempts />
    <div v-else class="stack"><div class="skeleton" style="height: 200px" /><div class="skeleton" style="height: 260px" /></div>
  </div>
</template>
