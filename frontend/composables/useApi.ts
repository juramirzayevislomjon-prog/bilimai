export function useApi() {
  const config = useRuntimeConfig()
  const auth = useAuth()

  async function api<T = any>(path: string, opts: Record<string, any> = {}, retried = false): Promise<T> {
    try {
      return await $fetch<T>(path, {
        baseURL: config.public.apiBase as string,
        ...opts,
        headers: {
          ...(opts.headers || {}),
          ...(auth.token.value ? { Authorization: `Bearer ${auth.token.value}` } : {}),
        },
      })
    } catch (e: any) {
      if (e?.response?.status === 401 && !retried) {
        if (await auth.refresh()) return api<T>(path, opts, true)
        auth.logout()
      }
      throw e
    }
  }

  /** Faylni ruxsat bilan yuklab olib, yangi oynada ochish */
  async function openFile(path: string) {
    const blob = await api<Blob>(path, { responseType: 'blob' })
    const url = URL.createObjectURL(blob)
    window.open(url, '_blank')
    setTimeout(() => URL.revokeObjectURL(url), 60_000)
  }

  return { api, openFile }
}
