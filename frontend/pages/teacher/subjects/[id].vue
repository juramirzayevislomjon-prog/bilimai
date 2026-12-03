<script setup lang="ts">
import { ArrowRight, BookOpen, FolderOpen, GripVertical, Layers, LoaderCircle, Plus, Trash2 } from 'lucide-vue-next'
const route = useRoute()
const { api } = useApi()
const toast = useToast()
const { confirm } = useConfirm()
const subject = ref<any>(null)
const topics = ref<any[]>([])
const form = reactive({ title: '', description: '' })
const busy = ref(false)

async function load() {
  ;[subject.value, topics.value] = await Promise.all([
    api(`/subjects/${route.params.id}/`),
    api('/topics/', { query: { subject: route.params.id } }),
  ])
}
async function create() {
  busy.value = true
  try {
    await api('/topics/', { method: 'POST', body: { ...form, subject: subject.value.id, order: topics.value.length + 1 } })
    toast.success('Mavzu qo‘shildi')
    Object.assign(form, { title: '', description: '' })
    load()
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = false
  }
}
async function remove(t: any) {
  if (!(await confirm({ title: `“${t.title}” o‘chirilsinmi?`, text: 'Mavzudagi materiallar va testlar ham o‘chiriladi.', okText: 'O‘chirish', danger: true }))) return
  await api(`/topics/${t.id}/`, { method: 'DELETE' })
  toast.success('Mavzu o‘chirildi')
  load()
}
onMounted(load)
</script>

<template>
  <div v-if="subject">
    <PageHeader :title="subject.name" :subtitle="subject.description" :icon="BookOpen" back="/teacher" back-label="Boshqaruv paneli">
      <span class="badge gray" style="padding: 8px 12px"><Layers :size="13" /> {{ topics.length }} mavzu</span>
    </PageHeader>
    <div class="grid g-side">
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><Layers :size="18" /></div><h2>Mavzular</h2></div></div>
        <TransitionGroup name="list" tag="div" class="list">
          <NuxtLink v-for="(t, i) in topics" :key="t.id" :to="`/teacher/topics/${t.id}`" class="list-item link" style="color: inherit">
            <div class="row nowrap" style="gap: 14px">
              <GripVertical :size="16" class="muted" />
              <div class="li-ic tone-violet" style="font-weight: 800">{{ i + 1 }}</div>
              <div>
                <b>{{ t.title }}</b>
                <div class="xs muted row" style="gap: 10px; margin-top: 2px">
                  <span class="row" style="gap: 4px"><FolderOpen :size="12" /> {{ t.materials_count }} material</span>
                  <span v-if="t.description" class="truncate" style="max-width: 280px">{{ t.description }}</span>
                </div>
              </div>
            </div>
            <div class="row nowrap">
              <button class="btn btn-ghost btn-icon btn-sm btn-danger" title="O‘chirish" @click.prevent="remove(t)"><Trash2 :size="15" /></button>
              <ArrowRight :size="16" class="muted" />
            </div>
          </NuxtLink>
        </TransitionGroup>
        <EmptyState v-if="!topics.length" :icon="Layers" title="Mavzu yo‘q" text="O‘ng tomondagi forma orqali birinchi mavzuni qo‘shing" />
      </div>
      <div class="card">
        <div class="card-head"><div class="ttl"><div class="ic"><Plus :size="18" /></div><h2>Yangi mavzu</h2></div></div>
        <form @submit.prevent="create">
          <div class="field"><label class="lbl">Mavzu nomi</label><input v-model="form.title" class="input" placeholder="Masalan: Graflar nazariyasi" required /></div>
          <div class="field"><label class="lbl">Tavsif</label><textarea v-model="form.description" class="input" rows="3" placeholder="Mavzuda nimalar o‘rganiladi" /></div>
          <button class="btn btn-primary btn-block" :disabled="busy"><LoaderCircle v-if="busy" :size="17" class="spin" /><Plus v-else :size="17" /> Qo‘shish</button>
        </form>
      </div>
    </div>
  </div>
  <div v-else class="stack"><div class="skeleton" style="height: 70px; width: 50%" /><div class="skeleton" style="height: 300px" /></div>
</template>
