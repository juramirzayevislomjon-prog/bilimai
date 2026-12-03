<script setup lang="ts">
const props = defineProps<{ text: string }>()
const html = computed(() => md(props.text || ''))
</script>

<template>
  <div class="md" v-html="html" />
</template>
