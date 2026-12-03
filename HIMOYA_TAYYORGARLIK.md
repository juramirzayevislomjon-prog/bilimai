# BILIM AI — taqdimot va himoyaga tayyorgarlik qo‘llanmasi

> Bu hujjat hakamlar (jyuri) beradigan savollarga tayyorlanish uchun yozilgan. Undagi hamma texnik javob
> loyihaning **haqiqiy kodiga** asoslangan. Hakamlar kodni ko‘rishni so‘rasa, har bir bo‘limda fayl nomi ko‘rsatilgan.

---

## Mundarija

1. [30 soniyalik taqdimot (elevator pitch)](#1-30-soniyalik-taqdimot)
2. [Muammo va yechim](#2-muammo-va-yechim)
3. [Foydalanuvchilar va imkoniyatlar](#3-foydalanuvchilar-va-imkoniyatlar)
4. [Texnik arxitektura](#4-texnik-arxitektura)
5. [Sun’iy intellekt qanday ishlaydi](#5-sunʼiy-intellekt-qanday-ishlaydi)
6. [Xavfsizlik va maxfiylik](#6-xavfsizlik-va-maxfiylik)
7. [Hakamlar savollari va javoblar (60+ savol)](#7-hakamlar-savollari-va-javoblar)
8. [Kamchiliklar: halol javob berish](#8-kamchiliklar-halol-javob-berish)
9. [Kelajak rejasi (roadmap)](#9-kelajak-rejasi)
10. [Jonli demo rejasi va zaxira reja](#10-jonli-demo-rejasi)
11. [Raqamlar va faktlar (yodlash uchun)](#11-raqamlar-va-faktlar)
12. [Atamalar lug‘ati](#12-atamalar-lugati)
13. [Himoya oldidan tekshiruv ro‘yxati](#13-himoya-oldidan-tekshiruv-royxati)

---

## 1. 30 soniyalik taqdimot

> **BILIM AI** — o‘qituvchi, talaba va ota-onani bitta platformada birlashtiradigan aqlli ta’lim tizimi.
> O‘qituvchi ma’ruzasini yuklaydi, sun’iy intellekt shu material asosida bir necha soniyada test tuzadi.
> Talaba testni topshiradi, AI har bir xatosini tahlil qilib, bilim bo‘shliqlarini va individual topshiriqlarni ko‘rsatadi.
> Talaba mavzuni bilmasa, «Bilmayman» tugmasi orqali AI undan sodda tilda dars o‘tadi.
> Ota-ona esa farzandining roziligi bilan uning natijalarini kuzatadi.
> **Shiorimiz: bilimni shunchaki tekshirmaymiz, balki uni rivojlantirish yo‘lini ko‘rsatamiz.**

**Uchta asosiy g‘oya (har doim shularga qayting):**
1. **Materialga asoslangan AI.** AI o‘ylab topmaydi, o‘qituvchi yuklagan manbaga tayanadi.
2. **Baholashdan rivojlanishga.** Ball qo‘yish bilan tugamaydi: xato tahlili, mashq testi, individual topshiriq.
3. **Uch tomonlama monitoring.** O‘qituvchi, talaba va ota-ona bir xil haqiqiy ma’lumotni ko‘radi, maxfiylik saqlangan holda.

---

## 2. Muammo va yechim

### Muammo

| Muammo | Kim uchun |
| --- | --- |
| Test tuzish ko‘p vaqt oladi: har bir mavzu uchun savol, variant va izoh yozish kerak | O‘qituvchi |
| An’anaviy test faqat ball beradi, talaba **nima uchun** xato qilganini va nimani o‘qishi kerakligini bilmaydi | Talaba |
| Mavzuni tushunmagan talaba darsdan keyin yordamsiz qoladi | Talaba |
| Guruh, kurs va mavzu kesimida qaysi mavzu zaif ekanini ko‘rish qiyin | O‘qituvchi, kafedra |
| Ota-ona farzandining o‘qishidan xabarsiz, xabardor bo‘lsa ham faqat yakuniy bahodan | Ota-ona |
| Umumiy AI chatbotlar (ChatGPT va boshqalar) o‘quv dasturini bilmaydi va «gallyutsinatsiya» qiladi | Hamma |

### Yechim: BILIM AI

| Muammo | BILIM AI yechimi |
| --- | --- |
| Test tuzish qiyin | Material yuklanadi → AI 1–30 ta savolli test tuzadi → o‘qituvchi tahrirlab, e’lon qiladi |
| Ball bilan cheklanish | AI xatolar tahlili: bilim bo‘shliqlari, xato sabablari, 3 ta individual topshiriq, mashq testi |
| Tushunmagan talaba | «Bilmayman» → AI darsi (4–6 qadam, misollar, o‘zini tekshirish savollari) → mavzu bo‘yicha AI chat |
| Analitika yo‘q | O‘qituvchi uchun guruh, kurs, mavzu va talaba kesimidagi natijalar paneli |
| Ota-ona xabarsiz | Ota-ona paneli, faqat **talaba tasdiqlagandan keyin** ochiladi |
| AI o‘ylab topadi | AI javobni **o‘qituvchi yuklagan manbadan** oladi; manbada bo‘lmasa, buni ochiq aytadi |

---

## 3. Foydalanuvchilar va imkoniyatlar

### 3.1. O‘qituvchi
- **Fan va mavzular:** fan yaratadi, uni guruhga biriktiradi yoki butun muassasaga ochadi, mavzularni tartiblaydi.
- **Materiallar:** PDF, DOCX, PPTX va TXT yuklaydi (DOC/PPT faqat saqlanadi). Hajm 20 MB gacha. Turlari: ma’ruza, taqdimot, qonun hujjati va qo‘shimcha manba.
  Fayldan matn **serverda avtomatik ajratiladi**.
- **AI test generatori:** butun mavzu yoki bitta material bo‘yicha. Savollar soni 1–30, qiyinlik oson, o‘rta yoki qiyin.
  Test **qoralama** bo‘lib tushadi: o‘qituvchi har bir savolni, variantni va izohni tahrirlay oladi, keyin **e’lon qiladi**.
- **E’lon qilishdan oldin tekshiruv:** har bir savolda aynan **bitta** to‘g‘ri javob bo‘lishi shart (`learning/views.py`, `publish`).
- **Natijalar paneli:** fan, mavzu, test, guruh va kurs bo‘yicha filtr. O‘rtacha ball, guruhlar kesimi,
  eng qiyin mavzular (eng past o‘rtacha ball tepada) va har bir talabaning natijasi ko‘rinadi.

### 3.2. Talaba
- **Bosh panel:** umumiy o‘zlashtirish darajasi (%), guruhdagi o‘rni, zaif mavzular, oxirgi testlar.
- **Mavzu sahifasi:**
  - «Bilmayman» → AI mavzuni bosqichma-bosqich tushuntiradi;
  - materiallarni yuklab olish;
  - mavzu bo‘yicha AI bilan savol-javob (faqat shu mavzu manbasidan);
  - yakuniy test.
- **Test natijasi:** ball, har bir savolning to‘g‘ri javobi va izohi (**faqat topshirgandan keyin** ochiladi), AI xatolar tahlili.
- **Mashq testi:** xato qilingan savollarga mos manba bo‘laklaridan AI 5 ta yangi savol tuzadi.
- **Progress sahifasi:** fanlar va mavzular bo‘yicha eng yaxshi natija, o‘sish grafigi, **anonim** guruh reytingi.
- **AI yordamchi:** erkin savol-javob. AI talabaning **haqiqiy natijalarini** biladi
  («Qaysi mavzuni takrorlashim kerak?» degan savolga bazadagi ma’lumot asosida javob beradi).
- **Chet tili moduli (ingliz va rus):** diagnostik test (10 savol) → tavsiyaviy daraja (A1–C1) → shu darajadagi darslar va testlar →
  AI bilan yozma suhbat, xatolarni tuzatish va izohi o‘zbek tilida.
- **Ota-onani tasdiqlash:** ota-ona so‘rov yuboradi, talaba **tasdiqlaydi yoki rad etadi**.

### 3.3. Ota-ona
- Farzandining loginini kiritib bog‘lanish so‘rovini yuboradi.
- Talaba tasdiqlagandan keyin farzandining o‘zlashtirish darajasini, testlarini, zaif mavzularini, reytingini va til darajasini ko‘radi.
- Tasdiqlanmagan yoki rad etilgan bo‘lsa, **hech qanday ma’lumot ko‘rinmaydi** (server darajasida tekshiriladi).

### 3.4. Umumiy
- Yorug‘ va qorong‘i mavzu (dark mode), mobil moslashuv, profil va avatar.
- Interfeys to‘liq o‘zbek tilida.

---

## 4. Texnik arxitektura

```
┌──────────────┐     HTTPS/JSON (JWT)     ┌────────────────────┐      SQL      ┌──────────────┐
│  Brauzer     │ ───────────────────────▶ │  Django REST API   │ ────────────▶ │ PostgreSQL 16│
│  Nuxt 3 SPA  │ ◀─────────────────────── │  (Gunicorn)        │ ◀──────────── │              │
└──────────────┘                          └─────────┬──────────┘               └──────────────┘
                                                    │ HTTPS
                                                    ▼
                                    ┌───────────────────────────────┐
                                    │ AI provayder (almashtiriladi) │
                                    │ Groq · Gemini · OpenAI · mock │
                                    └───────────────────────────────┘
```

| Qatlam | Texnologiya | Nima uchun tanlangan |
| --- | --- | --- |
| Frontend | **Nuxt 3** (Vue 3), SPA rejim, lucide ikonlar | Tez ishlab chiqish, komponentli tuzilma, avtomatik importlar |
| Backend | **Django 5 + Django REST Framework** | Tayyor admin panel, ORM, autentifikatsiya, xavfsizlik middleware’lari |
| Autentifikatsiya | **JWT** (SimpleJWT): access 8 soat, refresh 7 kun | Stateless, frontend va backend alohida |
| Baza | **PostgreSQL 16** | Ishonchli, tranzaksiyalar, agregatsiya (`AVG`, `COUNT`) |
| Fayldan matn | pypdf, python-docx, python-pptx | Server tomonida, AI uchun manba |
| Server | Gunicorn + WhiteNoise | Production-ready WSGI, statik fayllar |
| Joylashtirish | **Docker Compose**: `db`, `api`, `web` | Bir buyruq bilan istalgan serverda ishga tushadi |

### 4.1. Ma’lumotlar modeli (asosiy jadvallar)

| Model | Vazifasi | Fayl |
| --- | --- | --- |
| `User` | Rol (teacher, student, parent), F.I.Sh., muassasa, kurs, guruh, avatar | `accounts/models.py` |
| `ParentLink` | Ota-ona ↔ talaba bog‘lanishi, holati: pending, approved yoki rejected | `accounts/models.py` |
| `Subject` → `Topic` → `Material` | Fan → mavzu → yuklangan fayl va ajratilgan matn | `learning/models.py` |
| `Quiz` → `Question` → `Choice` | Test (turi: o‘qituvchi, mashq, til diagnostikasi, til darsi), savol, variant | `learning/models.py` |
| `Attempt` → `AttemptAnswer` | Talabaning urinishi, ball, AI tahlili va har bir javob | `learning/models.py` |
| `ChatMessage` | AI chat tarixi (umumiy, mavzu yoki til rejimi) | `learning/models.py` |
| `LanguageProfile` | Til darajasi, diagnostik ball, o‘tilgan darslar soni | `learning/models.py` |

### 4.2. Asosiy API manzillar

| Manzil | Vazifasi |
| --- | --- |
| `POST /api/auth/login/`, `register/`, `refresh/`, `GET /api/auth/me/` | Kirish, ro‘yxatdan o‘tish, token yangilash, profil |
| `/api/subjects/`, `/api/topics/`, `/api/materials/` | Fan, mavzu, material (CRUD) |
| `GET/POST /api/topics/{id}/lesson/` | «Bilmayman» AI darsi |
| `POST /api/quizzes/generate/` | AI test yaratish |
| `POST /api/quizzes/{id}/publish/` | Testni e’lon qilish |
| `POST /api/quizzes/{id}/submit/` | Javoblarni topshirish (ball serverda hisoblanadi) |
| `POST /api/attempts/{id}/practice/` | Xatolar asosida mashq testi |
| `POST /api/ai/chat/` | AI yordamchi |
| `/api/language/placement/`, `lesson/`, `profile/` | Chet tili moduli |
| `GET /api/teacher/results/` | O‘qituvchi analitikasi |
| `GET /api/student/progress/` | Talaba progressi |
| `GET /api/parent/children/{id}/progress/` | Ota-ona uchun farzand progressi |
| `GET /api/health/` | Server holati |

---

## 5. Sun’iy intellekt qanday ishlaydi

### 5.1. Provayderlar: bitta interfeys, bir nechta AI
`backend/learning/ai.py` ichidagi `complete()` funksiyasi AI’ga yagona kirish nuqtasi. Provayder `.env` dagi
`AI_PROVIDER` bilan tanlanadi:

| Provayder | Model | Izoh |
| --- | --- | --- |
| **Groq** (hozir ishlatilmoqda) | `openai/gpt-oss-120b` | Bepul tarif, juda tez (LPU) |
| Gemini | `gemini-3.8-flash` | Google, billing yoqilishi kerak |
| OpenAI | `gpt-4o-mini` | Pullik |
| **mock** (demo) | Kalitsiz | Internet yoki kalit bo‘lmasa ham tizim to‘liq ishlaydi |

**Muhim fikr:** platforma **bitta AI kompaniyasiga bog‘lanmagan**. Provayder kod o‘zgartirmasdan, faqat sozlamada almashtiriladi.
Kelajakda mahalliy (o‘zimizning serverdagi) model ham shu tarzda ulanadi.

### 5.2. AI faqat manbaga tayanadi (gallyutsinatsiyaga qarshi)
1. O‘qituvchi fayl yuklaydi → server matnni ajratadi (300 000 belgigacha) → bazada saqlanadi.
2. Talaba savol beradi → server mavzu matnini **~900 belgilik bo‘laklarga** bo‘ladi
   va savoldagi so‘zlar bilan eng ko‘p mos keladigan bo‘laklarni tanlaydi (≈6000 belgi). Bu soddalashtirilgan **RAG**
   (Retrieval-Augmented Generation): avval qidiruv, keyin generatsiya.
3. AI’ga «Avvalo MANBA’ga tayan. Javob bo‘lmasa, aynan *“Yuklangan manbalarda bu savolga javob topilmadi”* deb ayt,
   so‘ngra umumiy bilimni “(umumiy bilim)” deb belgilab ber» degan ko‘rsatma beriladi.
4. Test generatsiyasida: «Savollarni **FAQAT** berilgan manba asosida tuz». Natija qat’iy **JSON** formatda qaytadi
   va server uni tekshiradi (variantlar soni, to‘g‘ri javob indeksi).

### 5.3. Inson nazorati (human-in-the-loop)
AI yaratgan test **avtomatik e’lon qilinmaydi**. U qoralama bo‘lib tushadi, o‘qituvchi tekshiradi, tahrirlaydi va e’lon qiladi.
Talabaga faqat o‘qituvchi tasdiqlagan test chiqadi. **AI o‘qituvchini almashtirmaydi, unga yordamchi bo‘ladi.**

### 5.4. Ball AI tomonidan emas, server tomonidan hisoblanadi
`submit` funksiyasi: **ball = to‘g‘ri javoblar / jami savollar × 100**. Hisob deterministik va AI’ga bog‘liq emas.
AI faqat xatolarni **tushuntiradi**, baho qo‘ymaydi. Shuning uchun AI xato qilsa ham ball noto‘g‘ri chiqmaydi.

### 5.5. AI talabaning progressini qanday biladi
Talaba AI yordamchiga yozganda server `progress_summary()` (`learning/progress.py`) orqali bazadan
qisqa xulosa tayyorlaydi: o‘zlashtirish foizi, guruhdagi o‘rni, mavzular bo‘yicha natijalar, zaif mavzular, oxirgi 5 test, til darajasi.
Xulosa **anonim**: talabaning ismi va guruh nomi AI’ga yuborilmaydi. AI’ga «raqamlarni o‘zgartirma, yo‘q ma’lumotni o‘ylab topma» deyiladi.

### 5.6. Zaxira (fallback)
AI javob bermasa yoki noto‘g‘ri JSON qaytarsa:
- test generatsiyasida tizim **demo generatorga** o‘tadi (manbadagi gaplardan test tuzadi);
- xatolar tahlilida «AI tahlili hozircha mavjud emas» yoziladi, lekin to‘g‘ri javoblar va izohlar baribir ko‘rinadi.

Ya’ni **AI ishlamasa ham platforma to‘xtamaydi.**

### 5.7. Til moduli
- Diagnostik test: 10 savol, natija bo‘yicha tavsiyaviy daraja: <20% → A1, <40% → A2, <60% → B1, <80% → B2, aks holda C1.
- Bu **rasmiy CEFR sertifikati emas**, tizimda ham shunday yozilgan.
- AI ishlamasa, savollar ichki savollar bankidan olinadi.

### 5.8. Suiiste’molni cheklash
AI so‘rovlari bitta foydalanuvchi uchun **soatiga 60 ta** bilan cheklangan (`AI_RATE_LIMIT`). Login va ro‘yxatdan o‘tish **daqiqasiga 20 ta**.
Chat xabari 4000 belgigacha, AI’ga oxirgi 10 ta xabar tarixi yuboriladi.

---

## 6. Xavfsizlik va maxfiylik

| Tahdid | Himoya | Qayerda |
| --- | --- | --- |
| Talaba to‘g‘ri javoblarni oldindan ko‘rishi | Test olish paytida `is_correct` va izohlar **yuborilmaydi** (`QuizTakeSerializer`). Ular faqat topshirgandan keyin ochiladi | `learning/serializers.py` |
| Ballni soxtalashtirish | Ball faqat serverda hisoblanadi, brauzer faqat tanlangan variant ID’larini yuboradi | `views.py → submit` |
| Boshqa rol funksiyasiga kirish | Rolga asoslangan ruxsatlar: `IsTeacher`, `IsStudent`, `IsParent` | `accounts/permissions.py` |
| O‘qituvchi boshqa o‘qituvchining mavzusiga fayl yuklashi | «Bu mavzu sizga tegishli emas» tekshiruvi | `MaterialViewSet.perform_create` |
| Talaba boshqa muassasa yoki guruh fanini ko‘rishi | `visible_subjects()`: faqat o‘z muassasasi va guruhi | `views.py` |
| Ota-ona begona talabani kuzatishi | Faqat `approved` holatidagi bog‘lanish orqali | `ParentChildProgressView` |
| Reytingda boshqalarning ismi | Reyting **anonim**: faqat o‘rin va ball, «siz» belgisi | `progress.py → group_rating` |
| Zararli yoki katta fayl | Faqat ruxsat etilgan kengaytmalar va 20 MB limit. Fayl nomi UUID bilan almashtiriladi | `serializers.py`, `models.py` |
| Kuchsiz parol | Django parol validatorlari: kamida 8 belgi, oddiy parollar va faqat raqamlar taqiqlangan | `settings.py` |
| Parolni o‘g‘irlash | Parollar **hash** holida saqlanadi (Django PBKDF2) | Django |
| Brute-force | Login so‘rovlari cheklangan (20/daqiqa) | `accounts/views.py` |
| AI orqali shaxsiy ma’lumot sizishi | AI’ga talabaning ismi va guruhi yuborilmaydi | `progress_summary` |
| Maxfiy kalitlar | `.env` faylda, kodda emas. `DEBUG=0` | `.env`, `settings.py` |

---

## 7. Hakamlar savollari va javoblar

> **Javob berish formulasi:** qisqa javob (1–2 gap) → dalil yoki misol → kerak bo‘lsa, «demoda ko‘rsatishim mumkin».
> Bilmagan savolga: «Yaxshi savol, bu hozirgi MVP’da yo‘q, lekin rejamizda bor: …» deb halol javob bering.

### A. G‘oya va qiymat

**1. Loyihangiz qanday muammoni hal qiladi?**
> O‘qituvchining test tuzishga ketadigan vaqtini qisqartiradi va baholashni rivojlanish vositasiga aylantiradi.
> Talaba nafaqat ballni, balki nima uchun xato qilganini, qaysi mavzu zaifligini va keyin nima qilishi kerakligini ko‘radi.

**2. ChatGPT bor-ku, nima uchun sizning platformangiz kerak?**
> ChatGPT o‘quv dasturini, o‘qituvchining ma’ruzasini va talabaning natijalarini bilmaydi. Gallyutsinatsiya ham qiladi.
> BILIM AI esa **o‘qituvchi yuklagan materialga** tayanadi, testlarni **o‘qituvchi tasdiqlaydi**, ballni **server** hisoblaydi,
> natijalar o‘qituvchi va ota-onaga **analitika** sifatida boradi. ChatGPT faqat suhbatdosh, biz esa **ta’lim jarayonini** boshqaramiz.

**3. Raqobatchilaringiz kim? Ulardan farqingiz nima?**
> Moodle, Google Classroom va Hemis kabi LMS’lar material va test saqlaydi, lekin AI tahlil, «Bilmayman» darsi va ota-ona monitoringi
> ularda yo‘q yoki alohida. Quizlet va Kahoot faqat test. Bizning farqimiz: **bitta zanjir**:
> material → AI test → topshirish → xato tahlili → individual mashq → ota-ona monitoringi, hammasi o‘zbek tilida.

**4. Maqsadli auditoriya kim?**
> Birinchi navbatda oliy ta’lim muassasalari va kollejlar (fan, guruh, kurs tuzilmasi aynan shunga mos).
> Keyin maktablar (yuqori sinflar) va o‘quv markazlari.

**5. Nima uchun aynan o‘zbek tilida?**
> O‘zbek tilidagi sifatli raqamli ta’lim vositalari kam. Interfeys, AI javoblari, darslar va xatolar tahlili o‘zbek tilida.
> Chet tili moduli ham izohlarni o‘zbek tilida beradi.

**6. Innovatsiyangiz nimada?**
> Uchta narsaning birikmasi: (1) materialga asoslangan AI test va dars, (2) xatolardan individual mashq yaratish,
> (3) talabaning haqiqiy natijalarini biladigan AI yordamchi. Uchalasi ham inson nazorati va maxfiylik saqlangan holda ishlaydi.

**7. O‘qituvchi o‘rnini AI egallab qo‘ymaydimi?**
> Yo‘q. AI test **loyihasini** tayyorlaydi, qaror o‘qituvchida: tahrirlaydi va e’lon qiladi. AI o‘qituvchining vaqtini tejaydi,
> o‘qituvchi esa talaba bilan ishlashga ko‘proq vaqt ajratadi.

**8. Talabalar AI’dan ko‘chirish (cheating) uchun foydalanmaydimi?**
> Test topshirishda to‘g‘ri javoblar brauzerga umuman yuborilmaydi va ball serverda hisoblanadi.
> AI yordamchi test **davomida** emas, o‘rganish uchun mo‘ljallangan. Kelajakda test paytida chatni bloklash,
> vaqt cheklovi va savollarni aralashtirish qo‘shiladi.

### B. Sun’iy intellekt

**9. Qaysi AI modelidan foydalanasiz?**
> Hozir **Groq** orqali `openai/gpt-oss-120b` ochiq modeli. Tizim Gemini va OpenAI’ni ham qo‘llaydi,
> provayder kod o‘zgartirmasdan, sozlamada almashtiriladi. Kalit bo‘lmasa, demo rejim ishlaydi.

**10. O‘z modelingizni o‘qitdingizmi?**
> Yo‘q, va bu ongli qaror. MVP bosqichida tayyor kuchli modellar arzonroq va sifatliroq.
> Bizning qiymatimiz modelda emas, **ta’lim jarayonida**: manbaga bog‘lash, inson nazorati, analitika.
> Arxitektura kelajakda o‘z yoki mahalliy modelni ulashga tayyor.

**11. AI noto‘g‘ri savol yoki javob yaratsa-chi?**
> Uch himoya bor: (1) AI faqat manba asosida savol tuzadi, (2) test qoralama bo‘lib tushadi va o‘qituvchi tekshiradi,
> (3) server har bir savolda aynan bitta to‘g‘ri javob borligini tekshiradi. Bu shartsiz test e’lon qilinmaydi.

**12. Gallyutsinatsiyaga qarshi nima qildingiz?**
> AI’ga «avvalo manbaga tayan, javob bo‘lmasa “Yuklangan manbalarda bu savolga javob topilmadi” deb ayt» degan ko‘rsatma beriladi.
> Umumiy bilim ishlatilsa, «(umumiy bilim)» deb belgilanadi. Talaba qaysi javob manbadan, qaysi biri umumiy bilimdan ekanini ko‘radi.

**13. RAG nima va sizda qanday ishlaydi?**
> RAG: avval tegishli ma’lumotni topish, keyin AI’ga shu ma’lumot bilan savol berish. Bizda material matni bo‘laklarga bo‘linadi,
> savolga eng mos bo‘laklar tanlanib, AI’ga yuboriladi. Hozir qidiruv **kalit so‘zlar** asosida. Keyingi bosqichda
> vektorli (embedding) qidiruvga o‘tamiz: pgvector, PostgreSQL ichida.

**14. AI javob bermasa yoki internet uzilsa nima bo‘ladi?**
> Platforma to‘xtamaydi. Test generatsiyasi demo generatorga o‘tadi, til testlari ichki savollar bankidan olinadi,
> xatolar tahlili o‘rniga to‘g‘ri javoblar va izohlar ko‘rsatiladi. Ball hisoblash AI’ga umuman bog‘liq emas.

**15. AI tannarxi qancha? Masshtabda qimmatlashmaydimi?**
> Hozir Groq’ning bepul tarifi ishlatilmoqda. Har bir AI so‘rov foydalanuvchi uchun soatiga 60 ta bilan cheklangan.
> Arzon modellar (flash, mini) bir so‘rov uchun juda kam turadi. Keshlash (bir xil mavzu darsini qayta yaratmaslik) va
> mahalliy model tannarxni yanada kamaytiradi. **Aniq narxni hisoblamagan bo‘lsangiz, raqam to‘qimang.**

**16. AI talabaning progressini qanday biladi?**
> Har safar talaba AI yordamchiga yozganda server bazadan uning natijalari xulosasini oladi va AI’ga beradi:
> foiz, zaif mavzular, oxirgi testlar. Bu statik matn emas, **jonli ma’lumot**: talaba yangi test topshirsa, AI darhol biladi.
> Ism va guruh AI’ga yuborilmaydi.

**17. AI o‘zbek tilini yaxshi biladimi?**
> Zamonaviy katta modellar o‘zbek tilini yetarli darajada biladi. Biz promptlarda javobni o‘zbek tilida berishni talab qilamiz.
> Sifatni oshirish uchun kelajakda o‘zbek tilidagi ta’lim matnlarida sinovdan o‘tkazish (evaluation) rejalashtirilgan.

**18. Skaner qilingan PDF’dan test tuzadimi?**
> Hozir yo‘q: matn qatlami bo‘lmagan PDF o‘qilmaydi va tizim buni ochiq aytadi. Keyingi bosqichda OCR qo‘shiladi.

### C. Texnik savollar

**19. Qaysi texnologiyalardan foydalandingiz?**
> Backend: Django 5 va Django REST Framework, JWT autentifikatsiya. Frontend: Nuxt 3 (Vue 3). Baza: PostgreSQL 16.
> Fayllardan matn olish: pypdf, python-docx, python-pptx. Hammasi Docker Compose’da uchta konteynerda ishlaydi.

**20. Nima uchun Django?**
> Tayyor xavfsizlik (CSRF, parol hash, SQL injection’dan himoyalangan ORM), admin panel, tez ishlab chiqish.
> Python AI ekotizimiga ham yaqin.

**21. Nima uchun Nuxt yoki Vue?**
> O‘rganish oson, komponentli, tez ishlaydi. SPA rejimda backenddan butunlay ajratilgan: frontend va backend mustaqil masshtablanadi.

**22. Ball qanday hisoblanadi?**
> Serverda: to‘g‘ri javoblar soni / jami savollar × 100, bir xona aniqlikda. Brauzer faqat tanlangan variantlarni yuboradi.

**23. «O‘zlashtirish darajasi» qanday hisoblanadi?**
> Har bir mavzu bo‘yicha talabaning **eng yaxshi** natijasi olinadi, so‘ng mavzular bo‘yicha o‘rtachasi hisoblanadi.
> 60% dan past mavzular «zaif mavzu» hisoblanadi. Faqat o‘qituvchi testlari hisobga olinadi (mashq testlari emas).

**24. Guruh reytingi qanday tuziladi?**
> Bir muassasa va guruhdagi talabalar o‘zlashtirish darajasi bo‘yicha saralanadi. Talaba o‘z o‘rnini va boshqalarning ballini ko‘radi,
> lekin **boshqalarning ismini ko‘rmaydi**.

**25. Qancha foydalanuvchini ko‘tara oladi?**
> Yuklama sinovi (load test) hali o‘tkazilmagan, shuning uchun aniq raqam aytmayman. Arxitektura gorizontal masshtablanadi:
> API stateless (JWT), Gunicorn worker’lari va konteynerlar ko‘paytiriladi, PostgreSQL alohida serverga chiqariladi.
> AI so‘rovlari tashqi provayderda bajariladi.

**26. Ma’lumotlar qayerda saqlanadi?**
> PostgreSQL bazasida, fayllar esa serverdagi media papkada (Docker volume). Hammasi o‘zimiz boshqaradigan serverda.
> AI provayderga faqat kerakli matn bo‘lagi va savol yuboriladi.

**27. Qanday joylashtirasiz (deploy)?**
> `git clone` → `.env` → `./start.sh`. Skript Docker konteynerlarini quradi, bazani tayyorlaydi va demo ma’lumotlarni import qiladi.
> Hozir platforma https://bilimai.dx.kobi.uz manzilida ishlamoqda.

**28. Mobil ilova bormi?**
> Alohida ilova yo‘q, lekin sayt to‘liq **mobilga moslashgan** (responsive). Backend REST API bo‘lgani uchun
> mobil ilova keyinchalik shu API ustiga quriladi.

**29. Testlar (unit test) yozdingizmi?**
> Avtomatik testlar hali yozilmagan. Bu birinchi galdagi texnik vazifamiz. Funksionallik qo‘lda va demo ssenariy orqali tekshirilgan.
> *(Halol javob ishonchni oshiradi.)*

**30. Qaysi fayl formatlarini qo‘llaydi?**
> PDF, DOCX, PPTX va TXT: matn ajratiladi va AI uchun ishlatiladi. DOC va PPT (eski formatlar) saqlanadi va yuklab olinadi,
> lekin ulardan matn ajratilmaydi. Hajm 20 MB gacha.

**31. Bir xil savolni ikki marta yuborsa yoki tizimni spam qilsa?**
> AI endpointlariga rate limit qo‘yilgan: soatiga 60 so‘rov. Login va ro‘yxatdan o‘tish daqiqasiga 20 ta.

### D. Xavfsizlik va maxfiylik

**32. Talaba to‘g‘ri javoblarni brauzer kodidan topa olmaydimi?**
> Yo‘q. Test olinayotganda server to‘g‘ri javob belgisini va izohlarni **umuman yubormaydi**. Ular faqat test topshirilgandan keyin keladi.
> Developer Tools’da ham ko‘rinmaydi.

**33. Shaxsiy ma’lumotlar qanday himoyalangan?**
> Parollar hash qilingan, rolga asoslangan ruxsatlar bor, ota-ona faqat talabaning roziligi bilan ko‘radi, reyting anonim,
> AI’ga ism yuborilmaydi. O‘zbekistonning «Shaxsga doir ma’lumotlar to‘g‘risida»gi qonuniga muvofiq,
> serverni O‘zbekiston hududida joylashtirish mumkin. Arxitektura bunga tayyor.

**34. Ota-ona istalgan talabani kuzata oladimi?**
> Yo‘q. Ota-ona so‘rov yuboradi, talaba o‘z panelida **tasdiqlaydi yoki rad etadi**. Tasdiqlanmaguncha server hech qanday ma’lumot bermaydi.

**35. AI provayder talabalar ma’lumotlarini o‘qimaydimi?**
> AI’ga faqat zarur minimum boradi: material bo‘lagi, savol va anonim natijalar xulosasi. Ism, login va guruh yuborilmaydi.
> Maxfiylik talab qilinsa, mahalliy model ishlatish mumkin.

**36. Tokenlar qayerda saqlanadi?**
> JWT tokenlar cookie’da (`SameSite=Lax`): access 8 soat, refresh 7 kun.

### E. Biznes va kelajak

**37. Qanday daromad qilasiz?**
> Taklif etilgan model (B2B/B2G): ta’lim muassasalariga **obuna**, talaba yoki o‘qituvchi soniga qarab.
> Bepul tarif: cheklangan AI so‘rovlar. Pullik tarif: ko‘proq AI, analitika, integratsiyalar (Hemis va boshqalar).
> Ota-onalar uchun premium hisobotlar (Telegram bildirishnomalari). *(Bu reja: narxlar hali tasdiqlanmagan.)*

**38. Pilot yoki foydalanuvchilar bormi?**
> *(Haqiqiy holatni ayting.)* Hozir demo ma’lumotlar bilan ishlaydigan MVP: 4 o‘qituvchi, 19 talaba, 2 ota-ona,
> 5 fan, 9 mavzu va 192 ta test urinishi. Keyingi qadam: bitta fakultetda pilot.

**39. Jamoa kim? Kim nima qildi?**
> *(Jamoa a’zolari va rollarini o‘zingiz yozing: backend, frontend, AI, dizayn, server.)*

**40. Keyingi 6 oyda nima qilasiz?**
> 9-bo‘limga qarang: pilot, vektorli qidiruv, OCR, Telegram bildirishnomalari, Hemis integratsiyasi, avtomatik testlar.

**41. Investitsiya yoki grant bo‘lsa nimaga sarflaysiz?**
> Server va AI xarajatlari, pilot muassasalar bilan ishlash, o‘zbek tilidagi ta’lim ma’lumotlarida AI sifatini baholash,
> mobil ilova.

**42. Nega muassasa bunga pul to‘laydi?**
> O‘qituvchi vaqtini tejaydi (test tuzish daqiqalarga qisqaradi), o‘zlashtirishni kuzatish avtomatlashadi,
> zaif mavzular erta aniqlanadi. Ota-onalar bilan aloqa yaxshilanadi.

### F. «Qiyin» va kutilmagan savollar

**43. Bu shunchaki ChatGPT ustiga qurilgan «obertka» (wrapper) emasmi?**
> AI faqat bitta komponent. Platformaning asosiy qismi: rollar, fan, mavzu va material tuzilmasi, matn ajratish, manbaga bog‘langan qidiruv,
> test hayot sikli (qoralama → tekshiruv → e’lon), server tomonidagi baholash, analitika, ota-ona roziligi tizimi, til moduli.
> AI’ni o‘chirib qo‘ysak ham (mock rejim) platforma ishlayveradi.

**44. Agar Groq yoki boshqa provayder yopilsa yoki narxini oshirsa?**
> Provayder sozlamada bitta qator bilan almashtiriladi: Gemini, OpenAI yoki mahalliy model. Biz hech bir provayderga bog‘lanmaganmiz.

**45. AI xato tahlili noto‘g‘ri bo‘lsa, talabani chalg‘itmaydimi?**
> Xato tahlili ostida har doim **o‘qituvchi tasdiqlagan** to‘g‘ri javob va izoh ko‘rsatiladi. AI tahlili qo‘shimcha tavsiya, asosiy manba emas.

**46. Til darajasi (A1–C1) qanchalik ishonchli?**
> Bu **tavsiyaviy** daraja, rasmiy CEFR sertifikati emas, va interfeysda ham shunday yozilgan.
> U o‘quvchiga qayerdan boshlashni ko‘rsatish uchun.

**47. Har kim o‘zini o‘qituvchi deb ro‘yxatdan o‘tishi mumkinmi?**
> MVP’da ro‘yxatdan o‘tishda rol tanlanadi. Real joriy etishda o‘qituvchi akkauntlarini **muassasa administratori tasdiqlaydi**
> yoki Hemis orqali import qilinadi. Bu rejamizda bor. *(Halol tan oling.)*

**48. Talaba testni qayta-qayta topshirib, ballini oshirishi mumkinmi?**
> Ha, qayta topshirish mumkin. Bu o‘rganishni rag‘batlantirish uchun. Progressda **eng yaxshi** natija hisoblanadi.
> O‘qituvchi esa barcha urinishlarni va ularning sonini ko‘radi. Kelajakda o‘qituvchi urinishlar sonini cheklay oladi.

**49. Demoni internet yo‘q joyda ko‘rsata olasizmi?**
> Ha. Loyiha Docker’da lokal ishlaydi, AI esa mock rejimga o‘tadi. Zaxira sifatida ovozli demo video ham tayyor.

**50. Eng katta texnik qiyinchilik nima bo‘ldi?**
> Masalan: AI’dan barqaror JSON formatida test olish va uni tekshirish (noto‘g‘ri formatda zaxira generatorga o‘tish);
> AI’ni manbaga bog‘lash; turli fayl formatlaridan matn ajratish; mobil moslashuv. *(O‘zingiz duch kelgan haqiqiy qiyinchilikni ayting.)*

**51. Loyihani qancha vaqtda yaratdingiz?**
> *(Haqiqiy muddatni ayting.)*

**52. Agar 10 000 talaba bir vaqtda test topshirsa?**
> Test topshirish oddiy baza amali, AI’siz. U tez va konteynerlarni ko‘paytirish orqali masshtablanadi.
> Og‘ir qism bo‘lgan AI tahlilini **navbatga** (Celery yoki Redis) o‘tkazish rejada bor. Hozir u so‘rov ichida bajariladi.

**53. Kirish imkoniyati cheklangan (inklyuziv) foydalanuvchilar uchun nima qildingiz?**
> Kontrastli dark mode, mobil moslashuv, sodda til. Ekran o‘quvchilari (screen reader) uchun to‘liq audit hali o‘tkazilmagan, bu rejada.

**54. Nega aynan shu nom: BILIM AI?**
> «Bilim» o‘zbekcha, hamma uchun tushunarli. «AI» esa yondashuvni bildiradi.

### G. Taqdimotdagi muammolar uchun tayyor javoblar

**55. «AI javobi sekin keldi-ku?»**
> Javob tashqi AI serverdan keladi va odatda bir necha soniya oladi. Interfeysda kutish ko‘rsatkichi bor.
> Kelajakda javobni oqim (streaming) bilan bo‘lak-bo‘lak chiqaramiz.

**56. «Sahifa ochilmadi yoki xato chiqdi»**
> Xotirjam turing, ovozli demo videoni ishga tushiring: «Internet yoki server sababli, keling, yozib olingan demoni ko‘rsataman».

---

## 8. Kamchiliklar: halol javob berish

Hakamlar kamchilikni topib so‘rasa, **inkor qilmang**. «Bilamiz, sababi shu, rejamiz shu» deb javob bering.

| Kamchilik | Javob |
| --- | --- |
| Avtomatik (unit) testlar yo‘q | Birinchi galdagi texnik vazifa |
| RAG kalit so‘zlar bo‘yicha, vektorli emas | pgvector va embedding’larga o‘tish rejada |
| Skaner qilingan PDF, DOC va PPT’dan matn olinmaydi | OCR va konvertatsiya qo‘shiladi |
| Har kim o‘qituvchi bo‘lib ro‘yxatdan o‘ta oladi (MVP) | Admin tasdig‘i yoki Hemis integratsiyasi |
| AI tahlili so‘rov ichida bajariladi (navbat yo‘q) | Celery va Redis navbati |
| Test paytida vaqt cheklovi va savollarni aralashtirish yo‘q | Rejada |
| Yuklama sinovi o‘tkazilmagan | Pilotdan oldin o‘tkaziladi |
| Til darajasi rasmiy CEFR emas | Tizimda ochiq yozilgan, maqsad yo‘naltirish |
| Demo AI kaliti (Groq) repozitoriyda | Test loyihasi uchun ataylab qilingan, prod’da kalit `.env` da bo‘ladi va almashtiriladi |
| Mobil ilova yo‘q | Responsive veb bor, API tayyor |

---

## 9. Kelajak rejasi

| Bosqich | Reja |
| --- | --- |
| **Yaqin (1–3 oy)** | Avtomatik testlar · OCR · vektorli qidiruv (pgvector) · o‘qituvchi akkauntini tasdiqlash · test vaqti va savollarni aralashtirish |
| **O‘rta (3–6 oy)** | Bitta fakultetda pilot · Telegram bot (ota-onaga haftalik hisobot) · AI navbati (Celery) · AI javoblarini streaming |
| **Uzoq (6–12 oy)** | Hemis integratsiyasi · mobil ilova · ovozli AI (o‘zbekcha nutq) · mahalliy AI model · muassasa darajasidagi analitika (kafedra, dekanat) |

---

## 10. Jonli demo rejasi

**Demo akkauntlar** (hammasining paroli `Demo12345!`): `teacher` · `student` · `parent`.
Kirish sahifasida rol kartasini bosish orqali bir bosishda kirish mumkin.

| # | Qadam | Nimani aytish | ~Vaqt |
| --- | --- | --- | --- |
| 1 | Bosh sahifa | Muammo va shior | 20 s |
| 2 | O‘qituvchi → panel | Fanlar, mavzular va materiallar statistikasi | 20 s |
| 3 | Mavzu → material → **AI test yaratish** | «Bir necha soniyada, faqat material asosida» | 40 s |
| 4 | Test tahriri → e’lon | «Inson nazorati: AI taklif qiladi, o‘qituvchi qaror qiladi» | 20 s |
| 5 | Natijalar paneli | Guruh, mavzu va talaba kesimi, eng qiyin mavzular | 30 s |
| 6 | Talaba → panel | O‘zlashtirish, reyting, zaif mavzular | 20 s |
| 7 | Mavzu → **«Bilmayman»** | AI darsi | 30 s |
| 8 | Test topshirish → natija | AI xato tahlili, mashq testi | 40 s |
| 9 | **AI yordamchi**: «Mening progressim qanday? Nimani takrorlashim kerak?» | «AI haqiqiy natijalarni biladi» | 30 s |
| 10 | Ota-ona paneli | «Faqat talabaning roziligi bilan» | 20 s |

**Zaxira reja:**
1. Internet yo‘q → lokal Docker (`./start.sh`) va mock AI.
2. Server ishlamayapti → `BILIM_AI_demo_ovozli.mp4` (2 daqiqa, o‘zbekcha diktor ovozi bilan).
3. AI sekin → «javob tashqi serverdan kelmoqda» deb, shu orada boshqa sahifani ko‘rsating.

**Demo oldidan:** AI chatda talaba nomidan oldingi keraksiz xabarlarni tozalang, hamma akkauntga kirib chiqing,
`/api/health/` → `{"status":"ok"}` ekanini tekshiring.

---

## 11. Raqamlar va faktlar

| Fakt | Qiymat |
| --- | --- |
| Rollar | 3: o‘qituvchi, talaba, ota-ona (+ administrator) |
| Demo ma’lumotlar | 4 o‘qituvchi · 19 talaba · 2 ota-ona · 5 fan · 9 mavzu · 192 test urinishi |
| AI test hajmi | 1–30 savol, 3 qiyinlik darajasi, har savolda 4 variant |
| Mashq testi | Xatolar asosida 5 savol |
| Til moduli | Ingliz va rus · diagnostika 10 savol · darajalar A1–C1 · dars testi 5 savol |
| «Zaif mavzu» chegarasi | < 60% |
| Fayl formatlari | PDF, DOCX, PPTX, TXT (+ DOC, PPT saqlash) · 20 MB gacha |
| AI limit | 60 so‘rov/soat bir foydalanuvchiga |
| Login limit | 20/daqiqa |
| Sessiya | access 8 soat, refresh 7 kun |
| AI provayderlar | Groq (hozir), Gemini, OpenAI, mock |
| Konteynerlar | 3: PostgreSQL, Django API, Nuxt web |
| Jonli manzil | https://bilimai.dx.kobi.uz |

---

## 12. Atamalar lug‘ati

| Atama | Oddiy tushuntirish |
| --- | --- |
| **MVP** | Minimal ishlaydigan mahsulot: g‘oyani sinash uchun asosiy funksiyalar |
| **LLM** | Katta til modeli: ChatGPT va Gemini kabi matn yozadigan AI |
| **RAG** | Avval kerakli matnni topib, keyin AI’ga shu matn bilan savol berish |
| **Gallyutsinatsiya** | AI’ning ishonch bilan noto‘g‘ri ma’lumot to‘qishi |
| **Prompt** | AI’ga beriladigan ko‘rsatma yoki savol |
| **API / REST** | Frontend va backend o‘rtasidagi so‘rov-javob kanali |
| **JWT** | Kirgandan keyin beriladigan raqamli «ruxsatnoma» (token) |
| **Docker** | Dasturni hamma joyda bir xil ishlatish uchun «konteyner» |
| **Rate limit** | Ma’lum vaqtda ruxsat etilgan so‘rovlar soni |
| **Human-in-the-loop** | Muhim qarorni AI emas, inson tasdiqlaydi |
| **CEFR** | Xalqaro til darajalari shkalasi (A1–C2) |
| **Responsive** | Telefon, planshet va kompyuterga moslashadigan dizayn |
| **Embedding / pgvector** | Matnni ma’noga ko‘ra qidirish texnologiyasi (rejadagi yaxshilanish) |

---

## 13. Himoya oldidan tekshiruv ro‘yxati

- [ ] Sayt ochiladi: https://bilimai.dx.kobi.uz (serverdagi oxirgi versiya `git pull` va `docker compose up -d --build` bilan yangilangan)
- [ ] O‘qituvchi panelining boshqaruv qismi ko‘rinadi (oxirgi tuzatish serverga yuklangan)
- [ ] `teacher`, `student` va `parent` bilan kirish ishlaydi
- [ ] AI ishlayapti: chatda bitta savol berib ko‘ring (AI belgisida «AI ulangan: groq» yozuvi)
- [ ] AI test yaratish ishlaydi (mavzuda material bor)
- [ ] Ovozli demo video noutbukda va fleshkada bor
- [ ] Noutbukda lokal versiya ham ishga tushiriladi (internet bo‘lmasa)
- [ ] Ekran o‘lchami: brauzer zoom 100–110%, dark yoki light mavzu tanlangan
- [ ] Jamoa a’zolari kim qaysi savollarga javob berishini kelishib olgan (texnik, biznes, AI)
- [ ] 7-bo‘limdagi «*(o‘zingiz yozing)*» joylari to‘ldirilgan: jamoa, muddat, pilot holati

---

**Eslatma:** hakamlar ko‘pincha javobning to‘g‘riligidan ko‘ra **ishonch va halollikni** baholaydi.
Bilmagan narsangizni «hozir yo‘q, lekin rejamizda bor» deb ayting. Raqam to‘qimang. Har doim uchta asosiy g‘oyaga qayting:
**manbaga asoslangan AI · baholashdan rivojlanishga · uch tomonlama monitoring.**
