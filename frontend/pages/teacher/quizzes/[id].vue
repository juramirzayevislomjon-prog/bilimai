<script setup lang="ts">
import { ChartColumn, CircleCheck, Copy, EyeOff, Lightbulb, ListChecks, Lock, Plus, Rocket, Save, Sparkles, Trash2 } from 'lucide-vue-next'
const route = useRoute()
const { api } = useApi()
const toast = useToast()
const { confirm } = useConfirm()
const quiz = ref<any>(null)
const busy = ref(false)
const dirty = ref(false)
const KEYS = ['A', 'B', 'C', 'D', 'E', 'F']

async function load() {
  quiz.value = await api(`/quizzes/${route.params.id}/`)
  await nextTick()
  dirty.value = false
}
watch(quiz, () => (dirty.value = true), { deep: true })
const locked = computed(() => !!quiz.value?.attempts_count)
const issues = computed(() => (quiz.value?.questions || []).filter((q: any) => !q.text.trim() || q.choices.filter((c: any) => c.text.trim()).length < 2).length)

function addQuestion() {
  quiz.value.questions.push({
    text: '', explanation: '',
    choices: [{ text: '', is_correct: true }, { text: '', is_correct: false }, { text: '', is_correct: false }, { text: '', is_correct: false }],
  })
  nextTick(() => window.scrollTo({ top: document.body.scrollHeight, behavior: 'smooth' }))
}
function duplicate(i: number) {
  quiz.value.questions.splice(i + 1, 0, JSON.parse(JSON.stringify(quiz.value.questions[i])))
}
async function removeQ(i: number) {
  if (await confirm({ title: `${i + 1}-savol o‘chirilsinmi?`, okText: 'O‘chirish', danger: true })) quiz.value.questions.splice(i, 1)
}
function setCorrect(q: any, idx: number) {
  if (!locked.value) q.choices.forEach((c: any, i: number) => (c.is_correct = i === idx))
}

async function save(silent = false) {
  busy.value = true
  try {
    const body = {
      title: quiz.value.title, difficulty: quiz.value.difficulty, topic: quiz.value.topic,
      ...(locked.value ? {} : {
        questions: quiz.value.questions.map((q: any, i: number) => ({
          text: q.text, explanation: q.explanation, order: i,
          choices: q.choices.filter((c: any) => c.text.trim()).map((c: any) => ({ text: c.text, is_correct: c.is_correct })),
        })),
      }),
    }
    quiz.value = await api(`/quizzes/${quiz.value.id}/`, { method: 'PUT', body })
    await nextTick()
    dirty.value = false
    if (!silent) toast.success('O‘zgarishlar saqlandi')
    return true
  } catch (e) {
    toast.error(errMsg(e))
    return false
  } finally {
    busy.value = false
  }
}

async function togglePublish() {
  const publishing = quiz.value.status === 'draft'
  if (publishing && !(await confirm({ title: 'Testni e’lon qilasizmi?', text: 'Talabalar testni darhol ko‘radi va topshira boshlaydi.', okText: 'E’lon qilish' }))) return
  if (publishing && !(await save(true))) return
  try {
    quiz.value = await api(`/quizzes/${quiz.value.id}/${publishing ? 'publish' : 'unpublish'}/`, { method: 'POST' })
    await nextTick()
    dirty.value = false
    toast.success(publishing ? 'Test e’lon qilindi 🚀' : 'Test qoralamaga qaytarildi')
  } catch (e) {
    toast.error(errMsg(e))
  }
}

async function remove() {
  if (!(await confirm({ title: 'Test o‘chirilsinmi?', text: 'Barcha urinishlar ham o‘chiriladi.', okText: 'O‘chirish', danger: true }))) return
  await api(`/quizzes/${quiz.value.id}/`, { method: 'DELETE' })
  toast.success('Test o‘chirildi')
  navigateTo(`/teacher/topics/${quiz.value.topic}`)
}
onMounted(load)
</script>

<template>
  <div v-if="quiz">
    <PageHeader :title="quiz.title || 'Nomsiz test'" :icon="ListChecks" :back="`/teacher/topics/${quiz.topic}`" :back-label="quiz.topic_title">
      <template #subtitle>
        <span class="row" style="gap: 8px">
          <span class="badge" :class="quiz.status === 'published' ? 'green' : 'amber'">{{ quiz.status === 'published' ? 'E’lon qilingan' : 'Qoralama' }}</span>
          <span v-if="quiz.ai_provider" class="badge grad"><Sparkles :size="11" /> AI: {{ quiz.ai_provider }}</span>
          <span class="badge gray">{{ quiz.questions.length }} savol · {{ quiz.attempts_count }} urinish</span>
          <span v-if="dirty" class="badge amber">Saqlanmagan o‘zgarishlar</span>
        </span>
      </template>
      <NuxtLink :to="`/teacher/results?quiz=${quiz.id}`" class="btn btn-ghost"><ChartColumn :size="17" /> Natijalar</NuxtLink>
      <button class="btn btn-ghost btn-danger btn-icon" title="O‘chirish" @click="remove"><Trash2 :size="17" /></button>
      <button class="btn" :disabled="busy || !dirty" @click="save()"><Save :size="17" /> Saqlash</button>
      <button class="btn" :class="quiz.status === 'draft' ? 'btn-primary' : ''" @click="togglePublish">
        <component :is="quiz.status === 'draft' ? Rocket : EyeOff" :size="17" /> {{ quiz.status === 'draft' ? 'E’lon qilish' : 'E’londan olish' }}
      </button>
    </PageHeader>

    <div v-if="locked" class="alert info"><Lock :size="18" /> Bu testga javoblar topshirilgan — natijalar buzilmasligi uchun savollarni o‘zgartirib bo‘lmaydi.</div>
    <div v-if="quiz.ai_provider === 'mock'" class="alert warn"><Sparkles :size="18" /> Demo rejim: savollar AI kalitisiz, manba gaplaridan avtomatik tuzilgan. Haqiqiy AI uchun .env da AI_PROVIDER va kalitni sozlang.</div>
    <div v-if="issues && !locked" class="alert warn">{{ issues }} ta savolda matn yoki variantlar yetarli emas</div>

    <div class="card">
      <div class="grid g2" style="gap: 14px">
        <div><label class="lbl">Test nomi</label><input v-model="quiz.title" class="input" /></div>
        <div><label class="lbl">Qiyinlik</label>
          <div class="segmented full"><button v-for="(n, k) in DIFF_NAMES" :key="k" :class="{ on: quiz.difficulty === k }" @click="quiz.difficulty = k">{{ n }}</button></div>
        </div>
      </div>
    </div>

    <TransitionGroup name="list" tag="div">
      <div v-for="(q, i) in quiz.questions" :key="q.id ?? `n${i}`" class="card" style="margin-top: 18px">
        <div class="card-head">
          <div class="ttl"><div class="li-ic tone-violet" style="width: 34px; height: 34px; font-weight: 800; font-size: 14px">{{ i + 1 }}</div><h3>{{ i + 1 }}-savol</h3></div>
          <div v-if="!locked" class="row" style="gap: 2px">
            <button class="btn btn-ghost btn-icon btn-sm" title="Nusxalash" @click="duplicate(i)"><Copy :size="15" /></button>
            <button class="btn btn-ghost btn-icon btn-sm btn-danger" title="O‘chirish" @click="removeQ(i)"><Trash2 :size="15" /></button>
          </div>
        </div>
        <textarea v-model="q.text" class="input field" rows="2" placeholder="Savol matni" :disabled="locked" />
        <div v-for="(c, ci) in q.choices" :key="ci" class="row nowrap" style="margin-bottom: 8px">
          <button class="opt" style="width: auto; margin: 0; padding: 8px" :class="{ right: c.is_correct }" :title="c.is_correct ? 'To‘g‘ri javob' : 'To‘g‘ri deb belgilash'" @click="setCorrect(q, ci)">
            <span class="key" style="width: 26px; height: 26px"><CircleCheck v-if="c.is_correct" :size="14" /><template v-else>{{ KEYS[ci] }}</template></span>
          </button>
          <input v-model="c.text" class="input" :placeholder="`${KEYS[ci]} variant`" :disabled="locked" :style="c.is_correct ? 'border-color: var(--green)' : ''" />
          <button v-if="!locked && q.choices.length > 2" class="btn btn-ghost btn-icon btn-sm" @click="q.choices.splice(ci, 1)"><Trash2 :size="14" /></button>
        </div>
        <button v-if="!locked && q.choices.length < 6" class="btn btn-ghost btn-sm" @click="q.choices.push({ text: '', is_correct: false })"><Plus :size="14" /> Variant</button>
        <div class="field mt">
          <label class="lbl row" style="gap: 6px"><Lightbulb :size="14" style="color: var(--amber)" /> Izoh (talabaga topshirgandan keyin ko‘rsatiladi)</label>
          <input v-model="q.explanation" class="input" placeholder="Nega bu javob to‘g‘ri?" :disabled="locked" />
        </div>
      </div>
    </TransitionGroup>
    <EmptyState v-if="!quiz.questions.length" :icon="ListChecks" title="Savollar yo‘q" text="Birinchi savolni qo‘shing" />
    <button v-if="!locked" class="btn btn-block btn-lg mt" style="border-style: dashed; margin-top: 18px" @click="addQuestion"><Plus :size="18" /> Savol qo‘shish</button>
  </div>
  <div v-else class="stack"><div class="skeleton" style="height: 80px" /><div class="skeleton" style="height: 260px" /></div>
</template>
