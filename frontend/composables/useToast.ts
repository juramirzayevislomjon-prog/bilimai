export type ToastType = 'success' | 'error' | 'info'
export interface Toast { id: number; type: ToastType; text: string }

let seq = 0
export function useToast() {
  const toasts = useState<Toast[]>('toasts', () => [])
  function push(type: ToastType, text: string, ms = 3800) {
    const id = ++seq
    toasts.value.push({ id, type, text })
    setTimeout(() => dismiss(id), ms)
  }
  function dismiss(id: number) {
    toasts.value = toasts.value.filter((t) => t.id !== id)
  }
  return {
    toasts,
    dismiss,
    success: (t: string) => push('success', t),
    error: (t: string) => push('error', t, 5500),
    info: (t: string) => push('info', t),
  }
}
