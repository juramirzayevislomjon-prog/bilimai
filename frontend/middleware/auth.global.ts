const PUBLIC = ['/', '/login', '/register']

export default defineNuxtRouteMiddleware(async (to) => {
  const auth = useAuth()
  if (PUBLIC.includes(to.path)) return
  if (!auth.token.value && !(await auth.refresh())) return navigateTo('/login')
  if (!auth.user.value) {
    try {
      await auth.fetchMe()
    } catch {
      if (!(await auth.refresh())) return auth.logout()
      try { await auth.fetchMe() } catch { return auth.logout() }
    }
  }
  const role = auth.user.value!.role
  for (const r of ['teacher', 'student', 'parent']) {
    if (to.path.startsWith(`/${r}`) && role !== r) return navigateTo(ROLE_HOME[role])
  }
})
