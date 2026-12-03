<script setup lang="ts">
import { UserRound } from 'lucide-vue-next'
const route = useRoute()
const { api } = useApi()
const toast = useToast()
const data = ref<any>(null)
onMounted(async () => {
  try {
    data.value = await api(`/parent/children/${route.params.id}/progress/`)
  } catch (e) {
    toast.error(errMsg(e))
  }
})
</script>

<template>
  <div>
    <template v-if="data">
      <PageHeader :title="data.student.full_name" :icon="UserRound" back="/parent" back-label="Farzandlarim"
                  :subtitle="`${data.student.institution} · ${data.student.course}-kurs · ${data.student.group}-guruh`" />
      <ProgressView :data="data" is-parent />
    </template>
    <div v-else class="stack"><div class="skeleton" style="height: 70px; width: 50%" /><div class="skeleton" style="height: 260px" /></div>
  </div>
</template>
