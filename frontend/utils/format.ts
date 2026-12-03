export function errMsg(e: any): string {
  const d = e?.data
  if (!d) return e?.message || 'Xatolik yuz berdi'
  if (typeof d === 'string') return d.slice(0, 200)
  if (d.detail) return d.detail
  const key = Object.keys(d)[0]
  if (!key) return 'Xatolik yuz berdi'
  const v = d[key]
  const first = Array.isArray(v) ? v[0] : v
  return `${key}: ${typeof first === 'string' ? first : JSON.stringify(first)}`
}

export function fmtDate(s?: string | null) {
  if (!s) return ''
  return new Date(s).toLocaleString('uz-UZ', { dateStyle: 'short', timeStyle: 'short' })
}

export function fmtSize(n: number) {
  if (n < 1024) return `${n} B`
  if (n < 1024 * 1024) return `${(n / 1024).toFixed(1)} KB`
  return `${(n / 1024 / 1024).toFixed(1)} MB`
}

export function scoreClass(s: number | null | undefined) {
  if (s == null) return ''
  return s >= 80 ? 'good' : s >= 60 ? 'mid' : 'bad'
}

export const KIND_NAMES: Record<string, string> = {
  lecture: 'Ma’ruza',
  presentation: 'Taqdimot',
  law: 'Qonun hujjati',
  other: 'Qo‘shimcha manba',
}
export const DIFF_NAMES: Record<string, string> = { easy: 'Oson', medium: 'O‘rta', hard: 'Qiyin' }
export const LANG_NAMES: Record<string, string> = { en: 'Ingliz tili (ENG)', ru: 'Rus tili (RU)' }

/** Xavfsiz, minimal markdown -> HTML (avval HTML ekranlanadi) */
export function md(src: string): string {
  const esc = (s: string) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
  const inline = (s: string) =>
    esc(s)
      .replace(/\*\*(.+?)\*\*/g, '<strong>$1</strong>')
      .replace(/(^|[\s(])_([^_\s][^_]*?)_(?=[\s.,)!?]|$)/g, '$1<em>$2</em>')
      .replace(/`([^`]+)`/g, '<code>$1</code>')
  let html = ''
  let list: 'ul' | 'ol' | null = null
  const close = () => {
    if (list) html += `</${list}>`
    list = null
  }
  for (const raw of (src || '').split('\n')) {
    const l = raw.trimEnd()
    let m: RegExpMatchArray | null
    if ((m = l.match(/^(#{1,4})\s+(.*)/))) {
      close()
      const n = Math.min(m[1].length + 1, 5)
      html += `<h${n}>${inline(m[2])}</h${n}>`
    } else if ((m = l.match(/^\s*[-*]\s+(.*)/))) {
      if (list !== 'ul') { close(); html += '<ul>'; list = 'ul' }
      html += `<li>${inline(m[1])}</li>`
    } else if ((m = l.match(/^\s*\d+[.)]\s+(.*)/))) {
      if (list !== 'ol') { close(); html += '<ol>'; list = 'ol' }
      html += `<li>${inline(m[1])}</li>`
    } else {
      close()
      if (l.trim()) html += `<p>${inline(l)}</p>`
    }
  }
  close()
  return html
}

export function initials(name?: string | null) {
  const parts = (name || '?').trim().split(/\s+/)
  return ((parts[0]?.[0] || '') + (parts[1]?.[0] || '')).toUpperCase() || '?'
}

export function firstName(full?: string | null) {
  const p = (full || '').trim().split(/\s+/)
  return p[1] || p[0] || ''
}

export function relTime(s?: string | null) {
  if (!s) return ''
  const diff = (Date.now() - new Date(s).getTime()) / 1000
  if (diff < 60) return 'hozirgina'
  if (diff < 3600) return `${Math.floor(diff / 60)} daqiqa oldin`
  if (diff < 86400) return `${Math.floor(diff / 3600)} soat oldin`
  if (diff < 86400 * 7) return `${Math.floor(diff / 86400)} kun oldin`
  return new Date(s).toLocaleDateString('uz-UZ', { day: 'numeric', month: 'short' })
}

export function greeting() {
  const h = new Date().getHours()
  return h < 5 ? 'Xayrli tun' : h < 12 ? 'Xayrli tong' : h < 18 ? 'Xayrli kun' : 'Xayrli kech'
}
