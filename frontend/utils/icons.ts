import { FileText, Paperclip, Presentation, Scale } from 'lucide-vue-next'
import type { Component } from 'vue'

export const KIND_ICONS: Record<string, Component> = { lecture: FileText, presentation: Presentation, law: Scale, other: Paperclip }
export const KIND_TONES: Record<string, string> = { lecture: 'tone-violet', presentation: 'tone-amber', law: 'tone-blue', other: 'tone-cyan' }
export const SUBJECT_GRADS = [
  'linear-gradient(135deg,#8b5cf6,#6366f1)',
  'linear-gradient(135deg,#06b6d4,#3b82f6)',
  'linear-gradient(135deg,#10b981,#06b6d4)',
  'linear-gradient(135deg,#f59e0b,#ef4444)',
  'linear-gradient(135deg,#ec4899,#8b5cf6)',
]
