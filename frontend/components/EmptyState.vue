<script setup lang="ts">
import { Inbox } from 'lucide-vue-next'
import type { Component } from 'vue'
defineProps<{ icon?: Component; title: string; text?: string }>()
</script>

<template>
  <div class="empty">
    <div class="e-ic"><component :is="icon || Inbox" :size="26" /></div>
    <b>{{ title }}</b>
    <span v-if="text" class="small">{{ text }}</span>
    <div v-if="$slots.default" class="mt"><slot /></div>
  </div>
</template>
