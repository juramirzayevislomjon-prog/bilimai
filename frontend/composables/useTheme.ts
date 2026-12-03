export function useTheme() {
  const theme = useState<'light' | 'dark'>('theme', () =>
    (import.meta.client && (document.documentElement.dataset.theme as 'light' | 'dark')) || 'light',
  )
  function set(t: 'light' | 'dark') {
    theme.value = t
    document.documentElement.dataset.theme = t
    localStorage.setItem('bilim-theme', t)
  }
  return { theme, toggle: () => set(theme.value === 'dark' ? 'light' : 'dark'), set }
}
