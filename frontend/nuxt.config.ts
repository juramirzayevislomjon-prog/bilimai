export default defineNuxtConfig({
  // SPA rejim: barcha API so'rovlari brauzerdan yuboriladi (JWT cookie'da saqlanadi)
  ssr: false,
  devtools: { enabled: false },
  css: ['~/assets/css/main.css'],
  runtimeConfig: {
    public: {
      // Ishga tushirishda NUXT_PUBLIC_API_BASE orqali almashtiriladi
      apiBase: 'http://localhost:8000/api',
    },
  },
  app: {
    pageTransition: { name: 'page', mode: 'out-in' },
    head: {
      title: 'BILIM AI — aqlli ta’lim ekotizimi',
      htmlAttrs: { lang: 'uz' },
      meta: [
        { name: 'viewport', content: 'width=device-width, initial-scale=1' },
        { name: 'description', content: 'Bilimni shunchaki tekshirmaymiz — uni rivojlantirish yo‘lini ko‘rsatamiz.' },
        { name: 'theme-color', content: '#6d4aff' },
      ],
      link: [
        { rel: 'icon', type: 'image/svg+xml', href: '/favicon.svg' },
        { rel: 'preconnect', href: 'https://fonts.googleapis.com' },
        { rel: 'preconnect', href: 'https://fonts.gstatic.com', crossorigin: '' },
        { rel: 'stylesheet', href: 'https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap' },
      ],
      script: [
        {
          // Sahifa chizilishidan oldin mavzuni qo'llash (oq "miltillash"ning oldini oladi)
          innerHTML:
            "try{var t=localStorage.getItem('bilim-theme')||(matchMedia('(prefers-color-scheme: dark)').matches?'dark':'light');document.documentElement.dataset.theme=t}catch(e){}",
        },
      ],
    },
  },
  compatibilityDate: '2024-11-01',
})
