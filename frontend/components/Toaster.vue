<script setup lang="ts">
import { CircleAlert, CircleCheck, Info, X } from 'lucide-vue-next'
const { toasts, dismiss } = useToast()
const META = {
  success: { icon: CircleCheck, tone: 'tone-green' },
  error: { icon: CircleAlert, tone: 'tone-red' },
  info: { icon: Info, tone: 'tone-violet' },
}
</script>

<template>
  <div class="toasts">
    <TransitionGroup name="toast">
      <div v-for="t in toasts" :key="t.id" class="toast">
        <div class="t-ic" :class="META[t.type].tone"><component :is="META[t.type].icon" :size="17" /></div>
        <div class="grow small" style="padding-top: 5px">{{ t.text }}</div>
        <button class="btn btn-ghost btn-icon btn-sm" @click="dismiss(t.id)"><X :size="15" /></button>
      </div>
    </TransitionGroup>
  </div>
</template>
