# BILIM AI — aqlli ta’lim ekotizimi

> **Bilimni shunchaki tekshirmaymiz — uni rivojlantirish yo‘lini ko‘rsatamiz.**

O‘qituvchi, talaba va ota-onani bitta platformada birlashtiruvchi EdTech MVP:
o‘quv materiallari, AI yordamchi, AI orqali test yaratish, diagnostik baholash,
xatolar tahlili, individual topshiriqlar, chet tili (ENG/RU) moduli va uch tomonlama monitoring.

| Qism | Texnologiya |
| --- | --- |
| Backend | Django 5 + Django REST Framework, JWT (SimpleJWT), Gunicorn |
| Frontend | Nuxt 3 (Vue 3, SPA rejim) |
| Ma’lumotlar bazasi | PostgreSQL 16 |
| Fayllardan matn | pypdf, python-docx, python-pptx (server tomonida) |
| AI | OpenAI yoki Gemini (HTTP), kalitsiz — demo (`mock`) rejim |
| Ishga tushirish | Docker: `Dockerfile.api`, `Dockerfile.web`, `docker-compose.yml` |

---

## 0. GitHub’dan olib, serverda ishga tushirish

Repozitoriyda kod **va loyiha ma’lumotlari** bor: `data/backup.sql` (baza: foydalanuvchilar, fanlar, testlar, natijalar)
va `data/media/` (yuklangan materiallar). Yangi joyda birinchi ishga tushirishda ular **avtomatik import qilinadi**.
`.env` (maxfiy sozlamalar, Gemini kaliti) GitHub’ga **yuklanmaydi**: uni har bir server o‘zi yaratadi.

> Repozitoriy **private** bo‘lishi shart: `data/backup.sql` da foydalanuvchilar va ularning parol xeshlari bor.

### 0.1. Talablar

- **Docker** + Docker Compose v2
  - Linux server (Ubuntu): `curl -fsSL https://get.docker.com | sh`, keyin `sudo usermod -aG docker $USER` va qayta kiring.
  - Windows / Mac: [Docker Desktop](https://www.docker.com/products/docker-desktop/). Windows’da “Use WSL 2” yoqilgan bo‘lsin.
- **Git**
- Kamida 2 GB RAM (build uchun 4 GB tavsiya), 6 GB bo‘sh disk, birinchi build uchun internet.

### 0.2. Yuklab olish

```bash
git clone https://github.com/juramirzayevislomjon-prog/bilimai.git
cd bilimai
cp .env.example .env          # Windows: copy .env.example .env
```

### 0.3. `.env` ni sozlash

**Faqat o‘z kompyuteringizda (localhost)** ishlatsangiz, Gemini kalitidan boshqa hech narsani o‘zgartirmang.

**Server bo‘lsa** (boshqalar brauzerdan `http://SERVER_IP:3000` orqali kiradi), `SERVER_IP` ni serveringiz IP manzili yoki domeni bilan almashtiring:

```env
DJANGO_SECRET_KEY=uzun-tasodifiy-qator-kamida-50-belgi
POSTGRES_PASSWORD=kuchli-parol

DJANGO_ALLOWED_HOSTS=SERVER_IP,localhost,127.0.0.1,api
CORS_ALLOWED_ORIGINS=http://SERVER_IP:3000
CSRF_TRUSTED_ORIGINS=http://SERVER_IP:3000,http://SERVER_IP:8000
PUBLIC_API_BASE=http://SERVER_IP:8000/api
```

Tasodifiy kalit olish: `python3 -c "import secrets; print(secrets.token_urlsafe(50))"`.
`POSTGRES_PASSWORD` ni **birinchi ishga tushirishdan oldin** o‘zgartiring: keyin o‘zgartirilsa, baza eski parolni kutadi.

**Gemini AI:**

```env
AI_PROVIDER=gemini
GEMINI_API_KEY=AIza...
GEMINI_MODEL=gemini-3.8-flash
```

Kalit kompyuterga bog‘lanmagan: bir xil kalit istalgan kompyuter yoki serverda ishlaydi. Kalitni
https://aistudio.google.com/apikey da olasiz. Uni GitHub’ga, chatlarga yoki skrinshotlarga qo‘ymang. Kalitni faqat `.env` ga yozing.
Kalit bo‘lmasa ham ilova to‘liq ishlaydi (demo rejim).

### 0.4. Ishga tushirish

```bash
./start.sh            # Linux / Mac
start.bat             # Windows (yoki ikki marta bosing)
```

Skript build qiladi, API tayyor bo‘lishini kutadi va `data/` dagi ma’lumotlarni **bir marta** import qiladi
(keyin `data/.restored` belgisi yaratiladi va qayta import qilinmaydi). Birinchi build 5–15 daqiqa davom etadi.

Tekshirish:

```bash
docker compose ps                                       # 3 ta konteyner "Up"
curl http://localhost:8000/api/health/                  # {"status":"ok"}
docker compose exec api python manage.py ai_check       # Gemini ulanishi
```

Brauzerda: `http://localhost:3000` (yoki serverda `http://SERVER_IP:3000`).
Serverda 3000 va 8000 portlar firewall’da ochiq bo‘lishi kerak (Ubuntu: `sudo ufw allow 3000,8000/tcp`).

Kirish: `teacher`, `student`, `parent`, parol `Demo12345!`. Ma’lumotlardagi boshqa akkauntlar o‘z parollari bilan ishlaydi.

### 0.5. Yangilash

Asosiy kompyuterda (ma’lumotlar o‘zgargan bo‘lsa):

```bash
./export_data.sh                    # bazani va fayllarni data/ ga saqlaydi
git add -A && git commit -m "Update" && git push
```

Serverda:

```bash
git pull
docker compose up -d --build
```

`git pull` faqat kodni yangilaydi, mavjud bazaga tegmaydi. Yangi `data/backup.sql` ni serverga **qayta import** qilish kerak bo‘lsa
(bu serverdagi bazani to‘liq almashtiradi):

```bash
rm data/.restored && ./start.sh      # Windows: del data\.restored  so‘ng  start.bat
```

### 0.6. Tez-tez uchraydigan muammolar

| Belgi | Sabab va yechim |
| --- | --- |
| `Cannot connect to the Docker daemon` | Docker ishlamayapti. Docker Desktop’ni oching yoki serverda `sudo systemctl start docker`. |
| `permission denied ... docker.sock` (Linux) | `sudo usermod -aG docker $USER`, so‘ng serverdan chiqib qayta kiring. |
| `port is already allocated` | Port band. `.env` da `WEB_PORT` / `API_PORT` ni o‘zgartiring va CORS/CSRF/`PUBLIC_API_BASE` dagi portlarni ham moslang. |
| Sayt ochiladi, lekin login ishlamaydi | `PUBLIC_API_BASE` yoki `CORS_ALLOWED_ORIGINS` noto‘g‘ri (serverda `localhost` emas, `SERVER_IP` bo‘lishi kerak). Tuzatib, `docker compose up -d --build`. |
| `api` qayta-qayta o‘chib yonadi | `docker compose logs api`. Parol xatosi bo‘lsa, `POSTGRES_PASSWORD` eski bazaga mos emas: `docker compose down -v` (bazani o‘chiradi), `rm data/.restored`, `./start.sh`. |
| Build paytida `npm` / `pip` / `timeout` xatolari | Internet muammosi yoki RAM yetishmaydi. Qayta `docker compose up -d --build`. Kichik serverda swap qo‘shing. |
| Windows: `entrypoint.sh: no such file` yoki `\r` | Dockerfile buni o‘zi tuzatadi. Faqat `docker compose build --no-cache api`. |
| AI belgisi sariq | Gemini kaliti yo‘q yoki noto‘g‘ri. `docker compose exec api python manage.py ai_check` xabarini o‘qing. |

---

## 1. Tez ishga tushirish (Docker)

Talab: [Docker Desktop](https://www.docker.com/products/docker-desktop/) (Docker Compose v2 bilan).

```bash
# 1) Sozlamalar faylini yarating (ixtiyoriy, standart qiymatlar bilan ham ishlaydi)
cp .env.example .env

# 2) Hammasini build qilib ishga tushiring
docker compose up -d --build

# 3) Loglarni kuzatish (API tayyor bo‘lganda "Listening at: http://0.0.0.0:8000" chiqadi)
docker compose logs -f api
```

Ochiladigan manzillar:

| Xizmat | Manzil |
| --- | --- |
| Veb-ilova (Nuxt) | http://localhost:3000 |
| API | http://localhost:8000/api/ |
| API holati | http://localhost:8000/api/health/ |
| Django admin | http://localhost:8000/admin/ |

API konteyneri har safar ishga tushganda migratsiyalarni avtomatik bajaradi.
`SEED_DEMO=1` bo‘lsa (standart), demo ma’lumotlar ham yaratiladi.

### Demo akkauntlar

Barchasining paroli: **`Demo12345!`**
Kirish sahifasidagi **O‘qituvchi / Talaba / Ota-ona** tugmalari asosiy demo akkauntlarga bir bosishda kiradi.

**Taqdimot uchun asosiy akkauntlar:**

| Login | Parol | Rol | Kim / nima ko‘rsatadi |
| --- | --- | --- | --- |
| `teacher` | `Demo12345!` | O‘qituvchi | Karimova Dilnoza — “Informatika asoslari”, “Ma’lumotlar bazalari”: materiallar, AI test yaratish, natijalar paneli |
| `student` | `Demo12345!` | Talaba (101-guruh) | Aliyev Jasur — eng ko‘p natijaga ega: fanlar, “Bilaman/Bilmayman”, testlar, xatolar tahlili, progress, AI yordamchi |
| `parent` | `Demo12345!` | Ota-ona | Aliyev Bahodir — `student` ga tasdiqlangan bog‘lanish, farzand progressini ko‘radi |
| `admin` | `Demo12345!` | Superuser | Django admin panel: http://localhost:8000/admin/ |

**Qo‘shimcha akkauntlar:**

| Login | Parol | Rol |
| --- | --- | --- |
| `teacher2` | `Demo12345!` | O‘qituvchi — Usmonov Bekzod (“Huquqshunoslik asoslari”, “Iqtisodiyot nazariyasi”) |
| `parent2` | `Demo12345!` | Ota-ona |
| `student2` … `student7` | `Demo12345!` | Talabalar, 101-guruh (guruh reytingi uchun) |
| `student8` … `student12` | `Demo12345!` | Talabalar, 102-guruh |
| `student13` … `student17` | `Demo12345!` | Talabalar, 201-guruh |

**Taqdimot maslahati:** bir vaqtda bir nechta rolni ko‘rsatish uchun o‘qituvchini oddiy oynada, talabani inkognito oynada,
ota-onani boshqa brauzerda oching — har biri alohida tizimga kirgan holda qoladi.

### Foydali buyruqlar

```bash
docker compose ps                         # konteynerlar holati
docker compose logs -f web                # frontend loglari
docker compose down                       # to‘xtatish (ma’lumotlar saqlanib qoladi)
docker compose down -v                    # to‘xtatish + baza va fayllarni o‘chirish
docker compose up -d --build api          # faqat backendni qayta build qilish
docker compose exec api python manage.py createsuperuser
docker compose exec api python manage.py seed_demo
docker compose exec db psql -U bilimai bilimai
```

---

## 2. AI’ni ulash

Standart holatda `AI_PROVIDER=mock` — tizim AI kalitisiz to‘liq ishlaydi: testlar manba gaplaridan
avtomatik tuziladi, chat javoblari manbadan kalit so‘zlar bo‘yicha olinadi, til testlari ichki savollar bankidan olinadi.
Bunday javoblar ilovada “Demo rejim” deb belgilanadi.

Haqiqiy AI uchun `.env` faylida:

```env
# OpenAI
AI_PROVIDER=openai
OPENAI_API_KEY=sk-...
OPENAI_MODEL=gpt-4o-mini

# yoki Gemini
AI_PROVIDER=gemini
GEMINI_API_KEY=...
GEMINI_MODEL=gemini-3.8-flash

# yoki Groq (bepul, karta talab qilinmaydi)
AI_PROVIDER=groq
GROQ_API_KEY=gsk_...
GROQ_MODEL=openai/gpt-oss-120b
```

so‘ng konteynerni yangi sozlamalar bilan qayta yarating va ulanishni tekshiring:

```bash
docker compose up -d api
docker compose exec api python manage.py ai_check
```

Gemini kalitini https://aistudio.google.com/apikey sahifasida olasiz (ba’zi akkauntlarda faqat billing yoqilgandan keyin ishlaydi).
Groq kalitini https://console.groq.com/keys da bepul olasiz. Bepul tarifda daqiqalik limitlar bor (taxminan 30 so‘rov va bir necha ming token):
test generatsiyasi uchun qisqa materiallardan foydalaning. Groq’ning ochiq modellari o‘zbek tilida Gemini’dan biroz zaifroq. Ilovaning yuqori panelida AI holati ko‘rinadi:
yashil — AI ulangan, sariq — demo rejim yoki kalit yetishmaydi.

API kalitlari faqat backend konteynerida saqlanadi va brauzerga hech qachon yuborilmaydi.
AI javob bermasa yoki noto‘g‘ri JSON qaytarsa, test generatsiyasi avtomatik demo generatorga o‘tadi.

---

## 3. Lokal ishlab chiqish (Dockersiz)

Bazani Docker’da, kodni lokal ishga tushirish qulay:

```bash
docker compose up -d db
```

**Backend** (Python 3.11+):

```bash
cd backend
python -m venv .venv && source .venv/bin/activate      # Windows: .venv\Scripts\activate
pip install -r requirements.txt
export POSTGRES_HOST=localhost DJANGO_DEBUG=1           # Windows: set ...
python manage.py migrate
python manage.py seed_demo
python manage.py runserver 0.0.0.0:8000
```

**Frontend** (Node.js 20+):

```bash
cd frontend
npm install
NUXT_PUBLIC_API_BASE=http://localhost:8000/api npm run dev   # http://localhost:3000
```

Modellarni o‘zgartirsangiz: `python manage.py makemigrations && python manage.py migrate`.

---

## 4. Asosiy jarayon (MVP qabul mezoni)

1. **O‘qituvchi** (`teacher`) → fan → mavzu → PDF/DOCX/PPTX/TXT material yuklaydi (matn serverda ajratiladi).
2. “AI orqali test yaratish”: manba, savollar soni, qiyinlik → test **qoralama** sifatida yaratiladi.
3. O‘qituvchi savollarni tekshiradi, tahrirlaydi va **e’lon qiladi**.
4. **Talaba** (`student`) mavzuni ochadi:
   - **Bilaman** → diagnostik test;
   - **Bilmayman** → AI bosqichma-bosqich dars + materiallar + mavzu bo‘yicha AI chat → yakuniy test.
5. Ball **serverda** hisoblanadi: `natija = to‘g‘ri javoblar / jami savollar × 100`.
   Talaba savollar bo‘yicha izoh, AI xatolar tahlili va individual topshiriqlarni oladi,
   xatolar asosida **mashq testi** yaratishi mumkin.
6. O‘qituvchi **Natijalar paneli**da fan/guruh/kurs/talaba kesimida natijalarni ko‘radi.
7. **Ota-ona** (`parent`) farzand logini orqali so‘rov yuboradi → talaba tasdiqlaydi →
   ota-ona o‘zlashtirish, test natijalari, zaif mavzular va reytingdagi o‘rinni ko‘radi.
8. **Til o‘rganish** (ENG/RU): diagnostik test → tavsiyaviy daraja (A1–C1, rasmiy CEFR sertifikati emas) →
   darajaga mos darslar + test + AI bilan yozma amaliyot.

---

## 5. Xavfsizlik va maxfiylik

- Parollar Django PBKDF2 xeshi bilan saqlanadi; autentifikatsiya — JWT (access 8 soat, refresh 7 kun).
- Rollar bo‘yicha ruxsatlar: har bir so‘rov serverda rol va egalik bo‘yicha filtrlanadi
  (talaba faqat o‘z muassasasi/guruhi fanlarini, o‘qituvchi faqat o‘z fanlarini ko‘radi).
- Ota-ona faqat talaba **tasdiqlagan** bog‘lanish orqali ma’lumot ko‘radi; talaba ruxsatni bekor qila oladi.
- To‘g‘ri javoblar va izohlar talabaga test **topshirilgandan keyin** ko‘rsatiladi.
- O‘quv materiallari ochiq URL orqali berilmaydi — faqat ruxsat tekshiriladigan `/api/materials/<id>/download/` orqali.
- Fayl turi (pdf, doc, docx, ppt, pptx, txt) va hajmi (`FILE_UPLOAD_MAX_MB`, standart 20 MB) tekshiriladi.
- AI so‘rovlari foydalanuvchi bo‘yicha cheklangan (`AI_RATE_LIMIT`, standart `60/hour`), login/ro‘yxatdan o‘tish — `20/minute`.
- AI’ga faqat o‘quv materiali matni va savollar yuboriladi, shaxsiy ma’lumotlar yuborilmaydi.
- Guruh reytingida boshqa talabalarning ismlari ko‘rsatilmaydi.

**Production uchun albatta:** `DJANGO_SECRET_KEY` ni uzun tasodifiy qiymatga, `POSTGRES_PASSWORD` ni kuchli parolga almashtiring,
`SEED_DEMO=0` qiling, HTTPS ortida (masalan, Nginx/Caddy) ishga tushiring va `DJANGO_ALLOWED_HOSTS`,
`CORS_ALLOWED_ORIGINS`, `CSRF_TRUSTED_ORIGINS`, `PUBLIC_API_BASE` ni domeningizga moslang.
Rate limit hozir har bir Gunicorn worker xotirasida hisoblanadi; bir nechta serverda Redis cache ulang.

---

## 6. Loyiha tuzilmasi

```
bilimai/
├── Dockerfile.api            # Django API image
├── Dockerfile.web            # Nuxt frontend image (multi-stage build)
├── docker-compose.yml        # db + api + web
├── .env.example
├── backend/
│   ├── config/               # settings, urls
│   ├── accounts/             # User (rollar, profil), ParentLink (rozilik), JWT auth
│   ├── learning/
│   │   ├── models.py         # Subject, Topic, Material, Quiz, Question, Choice, Attempt, ChatMessage, LanguageProfile
│   │   ├── views.py          # REST API
│   │   ├── ai.py             # OpenAI / Gemini / demo provayder, test generatsiyasi, tahlil
│   │   ├── extract.py        # PDF/DOCX/PPTX/TXT dan matn ajratish
│   │   ├── progress.py       # o‘zlashtirish, zaif mavzular, maxfiy reyting
│   │   └── management/commands/seed_demo.py
│   └── entrypoint.sh         # migrate → seed (ixtiyoriy) → gunicorn
└── frontend/
    ├── pages/                # teacher/*, student/*, parent/*, quiz, attempts, language, assistant, profile
    ├── components/           # ChatBox, ProgressView, ScoreBar, Md
    ├── composables/          # useAuth, useApi
    └── middleware/           # rol bo‘yicha himoyalangan sahifalar
```

### API qisqacha

| Metod | Yo‘l | Vazifa |
| --- | --- | --- |
| POST | `/api/auth/register/`, `/api/auth/login/`, `/api/auth/refresh/` | Ro‘yxatdan o‘tish, JWT |
| GET/PATCH | `/api/auth/me/` | Profil (rasm bilan) |
| CRUD | `/api/subjects/`, `/api/topics/`, `/api/materials/` | Fan, mavzu, material |
| GET | `/api/materials/<id>/download/`, `/api/materials/stats/` | Fayl, statistika |
| POST | `/api/topics/<id>/lesson/` | AI bosqichma-bosqich dars |
| CRUD | `/api/quizzes/` | Testlar (o‘qituvchi javoblar bilan, talaba — javobsiz) |
| POST | `/api/quizzes/generate/`, `/api/quizzes/<id>/publish/` | AI test yaratish, e’lon qilish |
| POST | `/api/quizzes/<id>/submit/` | Javoblarni topshirish, serverda baholash |
| GET/POST | `/api/attempts/`, `/api/attempts/<id>/practice/` | Natijalar, mashq testi |
| GET/POST/DELETE | `/api/ai/chat/` | AI yordamchi |
| GET/POST | `/api/language/profile/`, `/placement/`, `/lesson/` | ENG/RU moduli |
| GET | `/api/teacher/results/` | O‘qituvchi natijalar paneli |
| GET | `/api/student/progress/` | Talaba progressi va reyting |
| GET/POST | `/api/parent/links/`, `/api/student/link-requests/<id>/decide/` | Ota-ona bog‘lanishi |
| GET | `/api/parent/children/`, `/api/parent/children/<id>/progress/` | Ota-ona monitoringi |

---

## 7. Keyingi bosqich

Ovozli muloqot (STT/TTS), RAG va embeddings (pgvector), skaner qilingan PDF uchun OCR,
ko‘p muassasali pilot va muassasa ma’murlari roli, Redis asosidagi rate limit, avtomatik testlar va CI.

**BILIM AI — har bir inson uchun individual, hamyonbop va natijaga yo‘naltirilgan ta’lim sari.**
