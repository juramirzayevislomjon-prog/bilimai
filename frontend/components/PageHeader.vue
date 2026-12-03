<script setup lang="ts">
import { ArrowLeft } from 'lucide-vue-next'
import type { Component } from 'vue'
defineProps<{ title: string; subtitle?: string; icon?: Component; back?: string; backLabel?: string }>()
</script>

<template>
  <div>
    <NuxtLink v-if="back" :to="back" class="back-link"><ArrowLeft :size="15" /> {{ backLabel || 'Orqaga' }}</NuxtLink>
    <div class="page-head">
      <div class="title-row">
        <div v-if="icon" class="page-icon"><component :is="icon" :size="22" /></div>
        <div>
          <h1>{{ title }}</h1>
          <p v-if="subtitle || $slots.subtitle"><slot name="subtitle">{{ subtitle }}</slot></p>
        </div>
      </div>
      <div v-if="$slots.default" class="row"><slot /></div>
    </div>
  </div>
</template>
