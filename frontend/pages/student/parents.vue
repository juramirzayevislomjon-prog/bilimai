<script setup lang="ts">
import { Check, HeartHandshake, ShieldCheck, ShieldOff, X } from 'lucide-vue-next'
const { api } = useApi()
const toast = useToast()
const { confirm } = useConfirm()
const links = ref<any[] | null>(null)
const pending = useState<number>('pending-links', () => 0)
const STATUS: Record<string, { label: string; cls: string }> = {
  pending: { label: 'Kutilmoqda', cls: 'amber' }, approved: { label: 'Ruxsat berilgan', cls: 'green' }, rejected: { label: 'Rad etilgan', cls: 'gray' },
}
async function load() {
  links.value = await api('/student/link-requests/')
  pending.value = links.value!.filter((l) => l.status === 'pending').length
}
async function decide(l: any, action: 'approve' | 'reject') {
  if (action === 'reject' && l.status === 'approved' && !(await confirm({ title: 'Ruxsatni bekor qilasizmi?', text: `${l.parent.full_name} endi natijalaringizni ko‘ra olmaydi.`, okText: 'Bekor qilish', danger: true }))) return
  await api(`/student/link-requests/${l.id}/decide/`, { method: 'POST', body: { action } })
  toast.success(action === 'approve' ? 'Ruxsat berildi' : 'So‘rov rad etildi')
  load()
}
onMounted(load)
</script>

<template>
  <div>
    <PageHeader title="Ota-ona ruxsatlari" subtitle="Natijalaringizni kim ko‘rishini o‘zingiz boshqarasiz" :icon="HeartHandshake" />
    <div class="alert info"><ShieldCheck :size="18" /> Ota-onangiz akademik natijalaringizni faqat siz tasdiqlaganingizdan keyin ko‘ra oladi. Ruxsatni istalgan vaqtda bekor qilishingiz mumkin.</div>
    <div class="card">
      <div v-for="l in links || []" :key="l.id" class="list-item">
        <div class="row nowrap" style="gap: 14px">
          <div class="avatar">{{ initials(l.parent.full_name) }}</div>
          <div><b>{{ l.parent.full_name || l.parent.username }}</b><div class="xs muted">{{ l.relation || 'Ota-ona' }} · {{ relTime(l.created_at) }}</div></div>
        </div>
        <div class="row">
          <span class="badge" :class="STATUS[l.status].cls">{{ STATUS[l.status].label }}</span>
          <button v-if="l.status !== 'approved'" class="btn btn-success btn-sm" @click="decide(l, 'approve')"><Check :size="15" /> Ruxsat berish</button>
          <button v-if="l.status === 'pending'" class="btn btn-sm" @click="decide(l, 'reject')"><X :size="15" /> Rad etish</button>
          <button v-if="l.status === 'approved'" class="btn btn-sm btn-danger" @click="decide(l, 'reject')"><ShieldOff :size="15" /> Bekor qilish</button>
        </div>
      </div>
      <EmptyState v-if="links && !links.length" :icon="HeartHandshake" title="So‘rovlar yo‘q" text="Ota-onangiz loginingiz orqali so‘rov yuborganda shu yerda ko‘rinadi" />
      <div v-if="!links" class="skeleton" style="height: 120px" />
    </div>
  </div>
</template>
