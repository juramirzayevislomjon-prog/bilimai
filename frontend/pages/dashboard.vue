<script setup lang="ts">
const auth = useAuth()
await navigateTo(ROLE_HOME[auth.user.value?.role || 'student'], { replace: true })
</script>

<template><div /></template>
