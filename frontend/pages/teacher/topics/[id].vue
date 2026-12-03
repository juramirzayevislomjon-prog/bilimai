<script setup lang="ts">
import { KIND_ICONS, KIND_TONES } from '~/utils/icons'
import { KIND_NAMES } from '~/utils/format'
import { CloudUpload, ExternalLink, FileCheck, FileExclamationPoint, FolderOpen, Layers, ListChecks, LoaderCircle, PenLine, Sparkles, Trash2, Users, WandSparkles } from 'lucide-vue-next'
const route = useRoute()
const { api, openFile } = useApi()
const toast = useToast()
const { confirm } = useConfirm()
const topic = ref<any>(null)
const materials = ref<any[]>([])
const quizzes = ref<any[]>([])
const up = reactive<{ title: string; kind: string; file: File | null }>({ title: '', kind: 'lecture', file: null })
const gen = reactive({ title: '', material: '', count: 10, difficulty: 'medium' })
const busy = ref('')
const over = ref(false)
const fileInput = ref<HTMLInputElement | null>(null)

async function load() {
  const id = route.params.id
  ;[topic.value, materials.value, quizzes.value] = await Promise.all([
    api(`/topics/${id}/`),
    api('/materials/', { query: { topic: id } }),
    api('/quizzes/', { query: { topic: id } }),
  ])
}

function setFile(f?: File | null) {
  if (!f) return
  up.file = f
  if (!up.title) up.title = f.name.replace(/\.[^.]+$/, '')
  if (/\.pptx?$/i.test(f.name)) up.kind = 'presentation'
}
function onDrop(e: DragEvent) {
  over.value = false
  setFile(e.dataTransfer?.files?.[0])
}

async function upload() {
  if (!up.file) return
  busy.value = 'upload'
  try {
    const fd = new FormData()
    fd.append('topic', String(topic.value.id))
    fd.append('title', up.title)
    fd.append('kind', up.kind)
    fd.append('file', up.file)
    const m = await api('/materials/', { method: 'POST', body: fd })
    m.has_text ? toast.success(`Yuklandi: ${m.text_length} belgi matn ajratildi`) : toast.info('Yuklandi, lekin fayldan matn ajratilmadi (AI uchun PDF/DOCX/PPTX/TXT kerak)')
    Object.assign(up, { title: '', file: null })
    if (fileInput.value) fileInput.value.value = ''
    load()
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = ''
  }
}

async function removeMaterial(m: any) {
  if (!(await confirm({ title: `“${m.title}” o‘chirilsinmi?`, okText: 'O‘chirish', danger: true }))) return
  await api(`/materials/${m.id}/`, { method: 'DELETE' })
  toast.success('Material o‘chirildi')
  load()
}

async function generate() {
  busy.value = 'gen'
  try {
    const quiz = await api('/quizzes/generate/', { method: 'POST', body: { ...gen, topic: topic.value.id, material: gen.material || null } })
    toast.success(`AI ${quiz.questions.length} ta savol tayyorladi — tekshirib chiqing`)
    await navigateTo(`/teacher/quizzes/${quiz.id}`)
  } catch (e) {
    toast.error(errMsg(e))
  } finally {
    busy.value = ''
  }
}

async function createEmpty() {
  const quiz = await api('/quizzes/', { method: 'POST', body: { topic: topic.value.id, title: `${topic.value.title} — test`, questions: [] } })
  navigateTo(`/teacher/quizzes/${quiz.id}`)
}
onMounted(load)
</script>

<template>
  <div v-if="topic">
    <PageHeader :title="topic.title" :subtitle="topic.description" :icon="Layers" :back="`/teacher/subjects/${topic.subject}`" :back-label="topic.subject_name" />

    <div class="grid g2">
      <div class="stack">
        <div class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><FolderOpen :size="18" /></div><h2>O‘quv materiallari</h2></div><span class="badge gray">{{ materials.length }}</span></div>
          <TransitionGroup name="list" tag="div" class="list">
            <div v-for="m in materials" :key="m.id" class="list-item">
              <div class="row nowrap grow" style="gap: 12px; min-width: 0">
                <div class="li-ic" :class="KIND_TONES[m.kind]"><component :is="KIND_ICONS[m.kind]" :size="19" /></div>
                <div style="min-width: 0">
                  <a href="#" class="truncate" style="display: block; font-weight: 650; color: var(--text)" @click.prevent="openFile(`/materials/${m.id}/download/`)">{{ m.title }}</a>
                  <div class="xs muted row" style="gap: 8px">
                    <span>{{ KIND_NAMES[m.kind] }}</span>·<span>{{ fmtSize(m.size) }}</span>·
                    <span class="row" style="gap: 3px" :class="m.has_text ? 'good' : 'bad'"><component :is="m.has_text ? FileCheck : FileExclamationPoint" :size="12" /> {{ m.has_text ? `${m.text_length} belgi` : 'matn yo‘q' }}</span>
                  </div>
                </div>
              </div>
              <div class="row nowrap" style="gap: 2px">
                <button class="btn btn-ghost btn-icon btn-sm" title="Ochish" @click="openFile(`/materials/${m.id}/download/`)"><ExternalLink :size="15" /></button>
                <button class="btn btn-ghost btn-icon btn-sm btn-danger" title="O‘chirish" @click="removeMaterial(m)"><Trash2 :size="15" /></button>
              </div>
            </div>
          </TransitionGroup>
          <EmptyState v-if="!materials.length" :icon="FolderOpen" title="Material yuklanmagan" text="Pastdagi maydonga fayl tashlang" />
        </div>

        <div class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><CloudUpload :size="18" /></div><h2>Material yuklash</h2></div></div>
          <div class="dropzone" :class="{ over }" @click="fileInput?.click()" @dragover.prevent="over = true" @dragleave="over = false" @drop.prevent="onDrop">
            <div class="dz-ic"><CloudUpload :size="24" /></div>
            <template v-if="up.file"><b>{{ up.file.name }}</b><div class="xs">{{ fmtSize(up.file.size) }} · boshqa fayl tanlash uchun bosing</div></template>
            <template v-else><b>Faylni shu yerga tashlang</b> yoki <span style="color: var(--primary); font-weight: 600">tanlang</span><div class="xs mt-sm">PDF, DOC/DOCX, PPT/PPTX, TXT · 20 MB gacha</div></template>
            <input ref="fileInput" type="file" accept=".pdf,.doc,.docx,.ppt,.pptx,.txt" hidden @change="setFile(($event.target as HTMLInputElement).files?.[0])" />
          </div>
          <div class="field mt"><label class="lbl">Nomi</label><input v-model="up.title" class="input" placeholder="Fayl nomidan olinadi" /></div>
          <label class="lbl">Turi</label>
          <div class="segmented full field">
            <button v-for="(n, k) in KIND_NAMES" :key="k" type="button" :class="{ on: up.kind === k }" @click="up.kind = k"><component :is="KIND_ICONS[k]" :size="14" /> {{ n.split(' ')[0] }}</button>
          </div>
          <button class="btn btn-primary btn-block" :disabled="busy === 'upload' || !up.file" @click="upload"><LoaderCircle v-if="busy === 'upload'" :size="17" class="spin" /><CloudUpload v-else :size="17" /> Yuklash</button>
        </div>
      </div>

      <div class="stack">
        <div class="card glow">
          <div class="card-head">
            <div class="ttl"><div class="bot-av" style="width: 38px; height: 38px; border-radius: 12px"><WandSparkles :size="18" /></div><div><h2>AI test generatori</h2><span class="xs muted">Qoralama yaratiladi — siz tasdiqlaysiz</span></div></div>
            <span class="badge grad"><Sparkles :size="12" /> AI</span>
          </div>
          <div class="field"><label class="lbl">Test nomi</label><input v-model="gen.title" class="input" :placeholder="`${topic.title} — test`" /></div>
          <div class="field"><label class="lbl">Manba</label>
            <select v-model="gen.material" class="input">
              <option value="">Mavzudagi barcha materiallar</option>
              <option v-for="m in materials.filter((x) => x.has_text)" :key="m.id" :value="m.id">{{ m.title }}</option>
            </select>
          </div>
          <div class="field">
            <div class="row between"><label class="lbl">Savollar soni</label><b class="grad-text" style="font-size: 18px">{{ gen.count }}</b></div>
            <input v-model.number="gen.count" type="range" min="3" max="30" />
          </div>
          <label class="lbl">Qiyinlik</label>
          <div class="segmented full field">
            <button v-for="(n, k) in DIFF_NAMES" :key="k" type="button" :class="{ on: gen.difficulty === k }" @click="gen.difficulty = k">{{ n }}</button>
          </div>
          <div class="row nowrap">
            <button class="btn btn-primary grow btn-lg" :disabled="busy === 'gen' || !materials.some((m) => m.has_text)" @click="generate">
              <LoaderCircle v-if="busy === 'gen'" :size="18" class="spin" /><WandSparkles v-else :size="18" /> {{ busy === 'gen' ? 'AI savollar tuzmoqda…' : 'Test yaratish' }}
            </button>
            <button class="btn btn-lg" title="Qo‘lda yaratish" @click="createEmpty"><PenLine :size="18" /></button>
          </div>
          <p v-if="!materials.some((m) => m.has_text)" class="xs muted mt-sm">Avval matnli material yuklang</p>
        </div>

        <div class="card">
          <div class="card-head"><div class="ttl"><div class="ic"><ListChecks :size="18" /></div><h2>Testlar</h2></div><span class="badge gray">{{ quizzes.length }}</span></div>
          <NuxtLink v-for="q in quizzes" :key="q.id" :to="`/teacher/quizzes/${q.id}`" class="list-item link" style="color: inherit">
            <div class="row nowrap" style="gap: 12px">
              <div class="li-ic" :class="q.status === 'published' ? 'tone-green' : 'tone-amber'"><ListChecks :size="18" /></div>
              <div>
                <b class="small">{{ q.title }}</b>
                <div class="xs muted row" style="gap: 8px">{{ q.questions.length }} savol · {{ DIFF_NAMES[q.difficulty] }} · <span class="row" style="gap: 3px"><Users :size="11" /> {{ q.attempts_count }}</span></div>
              </div>
            </div>
            <span class="badge" :class="q.status === 'published' ? 'green' : 'amber'">{{ q.status === 'published' ? 'E’lon qilingan' : 'Qoralama' }}</span>
          </NuxtLink>
          <EmptyState v-if="!quizzes.length" :icon="ListChecks" title="Test yo‘q" text="AI generatori yordamida birinchi testni yarating" />
        </div>
      </div>
    </div>
  </div>
  <div v-else class="grid g2"><div class="skeleton" style="height: 400px" /><div class="skeleton" style="height: 400px" /></div>
</template>
