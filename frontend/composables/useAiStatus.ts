export interface AiStatus { provider: string; model: string; requested: string; configured: boolean; missing_key: boolean }

export function useAiStatus() {
  const status = useState<AiStatus | null>('ai-status', () => null)
  const { api } = useApi()
  async function load(force = false) {
    if (status.value && !force) return status.value
    try {
      status.value = await api<AiStatus>('/ai/status/')
    } catch {}
    return status.value
  }
  const names: Record<string, string> = { gemini: 'Gemini', openai: 'OpenAI', groq: 'Groq' }
  const label = computed(() => {
    const s = status.value
    if (!s) return ''
    if (s.configured) return `${names[s.provider] ?? s.provider} · ${s.model.replace(/^gemini-/, '')}`
    return s.missing_key ? `${names[s.requested] ?? s.requested} kaliti yo‘q` : 'Demo rejim'
  })
  return { status, load, label }
}
