interface ConfirmState {
  open: boolean
  title: string
  text: string
  okText: string
  danger: boolean
  resolve: ((v: boolean) => void) | null
}

export function useConfirm() {
  const state = useState<ConfirmState>('confirm', () => ({
    open: false, title: '', text: '', okText: 'Tasdiqlash', danger: false, resolve: null,
  }))
  function confirm(opts: { title: string; text?: string; okText?: string; danger?: boolean }) {
    return new Promise<boolean>((resolve) => {
      state.value = { open: true, title: opts.title, text: opts.text || '', okText: opts.okText || 'Tasdiqlash', danger: !!opts.danger, resolve }
    })
  }
  function close(v: boolean) {
    state.value.resolve?.(v)
    state.value = { ...state.value, open: false, resolve: null }
  }
  return { state, confirm, close }
}
