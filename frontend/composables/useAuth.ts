export interface User {
  id: number
  username: string
  email: string
  role: 'teacher' | 'student' | 'parent'
  full_name: string
  institution: string
  position: string
  academic_title: string
  subjects_taught: string
  birth_date: string | null
  course: number | null
  group: string
  phone: string
  avatar_url: string | null
}

export const ROLE_HOME: Record<string, string> = { teacher: '/teacher', student: '/student', parent: '/parent' }
export const ROLE_NAMES: Record<string, string> = { teacher: 'O‘qituvchi', student: 'Talaba', parent: 'Ota-ona' }

export function useAuth() {
  const config = useRuntimeConfig()
  const token = useCookie<string | null>('bilim_access', { maxAge: 60 * 60 * 8, sameSite: 'lax' })
  const refreshToken = useCookie<string | null>('bilim_refresh', { maxAge: 60 * 60 * 24 * 7, sameSite: 'lax' })
  const user = useState<User | null>('auth-user', () => null)

  async function fetchMe() {
    user.value = await $fetch<User>('/auth/me/', {
      baseURL: config.public.apiBase as string,
      headers: { Authorization: `Bearer ${token.value}` },
    })
    return user.value
  }

  async function login(username: string, password: string) {
    const r = await $fetch<{ access: string; refresh: string }>('/auth/login/', {
      baseURL: config.public.apiBase as string,
      method: 'POST',
      body: { username, password },
    })
    token.value = r.access
    refreshToken.value = r.refresh
    return fetchMe()
  }

  async function refresh(): Promise<boolean> {
    if (!refreshToken.value) return false
    try {
      const r = await $fetch<{ access: string }>('/auth/refresh/', {
        baseURL: config.public.apiBase as string,
        method: 'POST',
        body: { refresh: refreshToken.value },
      })
      token.value = r.access
      return true
    } catch {
      return false
    }
  }

  function logout() {
    token.value = null
    refreshToken.value = null
    user.value = null
    navigateTo('/login')
  }

  return { token, refreshToken, user, login, logout, fetchMe, refresh }
}
