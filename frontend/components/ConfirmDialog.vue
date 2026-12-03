<script setup lang="ts">
import { CircleQuestionMark, TriangleAlert } from 'lucide-vue-next'
const { state, close } = useConfirm()
function onKey(e: KeyboardEvent) {
  if (!state.value.open) return
  if (e.key === 'Escape') close(false)
  if (e.key === 'Enter') close(true)
}
onMounted(() => window.addEventListener('keydown', onKey))
onBeforeUnmount(() => window.removeEventListener('keydown', onKey))
</script>

<template>
  <Transition name="fade">
    <div v-if="state.open" class="modal-wrap" @mousedown.self="close(false)">
      <div class="modal">
        <div class="m-ic" :class="state.danger ? 'tone-red' : 'tone-violet'">
          <component :is="state.danger ? TriangleAlert : CircleQuestionMark" :size="22" />
        </div>
        <h2>{{ state.title }}</h2>
        <p v-if="state.text" class="muted mt-sm">{{ state.text }}</p>
        <div class="row mt" style="justify-content: flex-end">
          <button class="btn" @click="close(false)">Bekor qilish</button>
          <button class="btn" :class="state.danger ? 'btn-danger' : 'btn-primary'" :style="state.danger ? 'background: var(--red); color: #fff; border-color: var(--red)' : ''" @click="close(true)">{{ state.okText }}</button>
        </div>
      </div>
    </div>
  </Transition>
</template>
