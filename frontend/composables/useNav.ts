import {
  ChartColumn, Bot, BookOpen, GraduationCap, HeartHandshake, Languages, LayoutDashboard, ChartLine, UserRound, Users,
} from 'lucide-vue-next'
import type { Component } from 'vue'

export interface NavItem { to: string; label: string; icon: Component; desc?: string; badge?: number }
export interface NavSection { title: string; items: NavItem[] }

export function useNav() {
  const auth = useAuth()
  const pendingLinks = useState<number>('pending-links', () => 0)
  return computed<NavSection[]>(() => {
    const role = auth.user.value?.role
    const ai: NavSection = {
      title: 'AI vositalari',
      items: [
        { to: '/assistant', label: 'AI yordamchi', icon: Bot, desc: 'Erkin savol-javob va tushuntirish' },
        { to: '/language', label: 'Til o‘rganish', icon: Languages, desc: 'ENG / RU: daraja, darslar, amaliyot' },
      ],
    }
    const account: NavSection = { title: 'Hisob', items: [{ to: '/profile', label: 'Profil', icon: UserRound, desc: 'Shaxsiy ma’lumotlar' }] }
    if (role === 'teacher')
      return [
        { title: 'Asosiy', items: [
          { to: '/teacher', label: 'Boshqaruv paneli', icon: LayoutDashboard, desc: 'Fanlar, materiallar, statistika' },
          { to: '/teacher/results', label: 'Natijalar', icon: ChartColumn, desc: 'Guruh, fan va talaba kesimida' },
        ] },
        ai, account,
      ]
    if (role === 'student')
      return [
        { title: 'O‘qish', items: [
          { to: '/student', label: 'Fanlarim', icon: BookOpen, desc: 'Mavzular, testlar, materiallar' },
          { to: '/student/progress', label: 'Progress va reyting', icon: ChartLine, desc: 'O‘zlashtirish va dinamika' },
        ] },
        ai,
        { title: 'Hisob', items: [
          { to: '/student/parents', label: 'Ota-ona ruxsatlari', icon: HeartHandshake, desc: 'Bog‘lanish so‘rovlari', badge: pendingLinks.value || undefined },
          ...account.items,
        ] },
      ]
    if (role === 'parent')
      return [
        { title: 'Monitoring', items: [{ to: '/parent', label: 'Farzandlarim', icon: Users, desc: 'Akademik natijalar' }] },
        account,
      ]
    return []
  })
}

export const ROLE_ICONS: Record<string, Component> = { teacher: GraduationCap, student: BookOpen, parent: Users }
