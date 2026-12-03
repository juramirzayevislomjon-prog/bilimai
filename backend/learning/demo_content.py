"""Demo kontent: fanlar, ma'ruza matnlari va qo'lda tuzilgan testlar.

Har bir savol: (matn, [variantlar — birinchisi to'g'ri], izoh).
"""

ALGORITHMS_LECTURE = """Algoritm tushunchasi

Algoritm — bu aniq masalani hal qilish uchun bajariladigan chekli va tartiblangan amallar ketma-ketligidir.
Algoritmning asosiy xossalari: diskretlik, aniqlik, tushunarlilik, natijaviylik va ommaviylik.
Diskretlik xossasi algoritm alohida qadamlardan iborat bo'lishini bildiradi.
Natijaviylik xossasi algoritm chekli qadamdan so'ng albatta natijaga olib kelishini anglatadi.
Ommaviylik xossasi algoritmni bir turdagi masalalarning butun sinfiga qo'llash mumkinligini bildiradi.

Algoritmlarni tasvirlash usullari

Algoritmlar so'zli, grafik (blok-sxema), psevdokod va dasturlash tili yordamida tasvirlanadi.
Blok-sxemada oval shakl algoritmning boshlanishi va tugashini ko'rsatadi.
Romb shakli blok-sxemada shart tekshirilishini, ya'ni tarmoqlanishni ifodalaydi.
To'rtburchak shakli blok-sxemada hisoblash yoki qiymat berish amalini bildiradi.

Algoritm turlari

Chiziqli algoritmda amallar hech qanday shartsiz ketma-ket bajariladi.
Tarmoqlanuvchi algoritmda shartga qarab turli amallar ketma-ketligi tanlanadi.
Takrorlanuvchi algoritmda (sikl) ma'lum amallar bir necha marta qayta bajariladi.
Rekursiv algoritm o'zini o'zi chaqirish orqali masalani kichikroq qismlarga ajratib yechadi.

Algoritm murakkabligi

Algoritm samaradorligi vaqt murakkabligi va xotira murakkabligi bilan baholanadi.
Chiziqli qidiruvning vaqt murakkabligi O(n) ga teng, chunki har bir element tekshiriladi.
Binar qidiruv faqat saralangan massivda ishlaydi va uning murakkabligi O(log n) ga teng.
Pufakchali saralash algoritmining eng yomon holatdagi murakkabligi O(n²) ga teng.
"""

ALGORITHMS_LESSON = """## Algoritmlar va ularning xossalari: bosqichma-bosqich

### 1-qadam. Algoritm nima?
Algoritm — masalani yechish uchun **chekli va tartiblangan** amallar ketma-ketligi. Hayotiy misol: choy damlash retsepti — har bir qadam aniq va ketma-ket bajariladi.

**O'zingizni tekshiring:** retseptda qadamlar tartibini almashtirsak nima bo'ladi?

### 2-qadam. Algoritm xossalari
- **Diskretlik** — algoritm alohida qadamlardan iborat.
- **Aniqlik** — har bir qadam bir xil tushuniladi.
- **Natijaviylik** — chekli qadamdan so'ng natija olinadi.
- **Ommaviylik** — bir turdagi masalalar sinfi uchun ishlaydi.

**O'zingizni tekshiring:** cheksiz takrorlanadigan amal qaysi xossani buzadi?

### 3-qadam. Blok-sxemalar
- Oval — boshlanish va tugash.
- To'rtburchak — hisoblash, qiymat berish.
- Romb — shart tekshirish (tarmoqlanish).

### 4-qadam. Algoritm turlari
Chiziqli, tarmoqlanuvchi, takrorlanuvchi (sikl) va rekursiv. Masalan, 1 dan 10 gacha sonlar yig'indisi — **takrorlanuvchi** algoritm.

### 5-qadam. Murakkablik
Chiziqli qidiruv — `O(n)`, binar qidiruv — `O(log n)` (faqat saralangan massivda!), pufakchali saralash — `O(n²)`.

### Mustahkamlash
1000 elementli saralangan massivda binar qidiruv ko'pi bilan nechta taqqoslash qiladi? (Maslahat: 2¹⁰ = 1024.)
"""

COURSES = [
    {
        "teacher": "teacher",
        "subject": "Informatika asoslari",
        "description": "1–2-kurs talabalari uchun asosiy fan: algoritmlar, ma'lumotlar tuzilmalari, dasturlash.",
        "topics": [
            {
                "title": "Algoritmlar va ularning xossalari",
                "description": "Algoritm tushunchasi, xossalari, blok-sxemalar va murakkablik.",
                "lesson": ALGORITHMS_LESSON,
                "materials": [("Algoritmlar — ma'ruza matni", "lecture", ALGORITHMS_LECTURE)],
                "quiz": ("Algoritmlar — diagnostik test", "medium", [
                    ("Algoritm deb nimaga aytiladi?",
                     ["Masalani yechish uchun chekli va tartiblangan amallar ketma-ketligiga",
                      "Istalgan dasturlash tilidagi kodga", "Kompyuterning qurilmasiga",
                      "Faqat matematik formulaga"],
                     "Algoritm — aniq masalani hal qilish uchun chekli va tartiblangan amallar ketma-ketligi."),
                    ("Algoritm chekli qadamdan so'ng natijaga olib kelishi qaysi xossa?",
                     ["Natijaviylik", "Diskretlik", "Ommaviylik", "Tushunarlilik"],
                     "Natijaviylik — algoritm albatta chekli qadamda natija beradi."),
                    ("Blok-sxemada shart tekshirish qaysi shakl bilan belgilanadi?",
                     ["Romb", "Oval", "To'rtburchak", "Parallelogramm"],
                     "Romb tarmoqlanishni, ya'ni shart tekshirilishini bildiradi."),
                    ("Binar qidiruvning vaqt murakkabligi qanday?",
                     ["O(log n)", "O(n)", "O(n²)", "O(1)"],
                     "Har qadamda qidiruv sohasi ikki baravar qisqaradi, shuning uchun O(log n)."),
                    ("Binar qidiruv qanday massivda ishlaydi?",
                     ["Faqat saralangan massivda", "Istalgan massivda", "Faqat bo'sh massivda",
                      "Faqat satrlar massivida"],
                     "Binar qidiruv o'rtadagi element bilan taqqoslashga asoslanadi, bu faqat tartiblangan massivda ishlaydi."),
                    ("O'zini o'zi chaqiruvchi algoritm qanday ataladi?",
                     ["Rekursiv", "Chiziqli", "Tarmoqlanuvchi", "Parallel"],
                     "Rekursiv algoritm masalani o'zini chaqirish orqali kichik qismlarga bo'ladi."),
                ]),
            },
            {
                "title": "Ma'lumotlar tuzilmalari",
                "description": "Massiv, ro'yxat, stek, navbat, daraxt va xesh-jadval.",
                "materials": [
                    ("Ma'lumotlar tuzilmalari — ma'ruza", "lecture", """Ma'lumotlar tuzilmalari

Ma'lumotlar tuzilmasi — ma'lumotlarni xotirada saqlash va ular ustida amallar bajarish usulidir.
Massiv bir xil turdagi elementlarni ketma-ket xotira kataklarida saqlaydi va indeks orqali O(1) vaqtda murojaat qilish imkonini beradi.
Bog'langan ro'yxatda har bir element keyingi elementga ko'rsatkich saqlaydi, shuning uchun o'rtaga element qo'shish oson.
Stek LIFO tamoyili asosida ishlaydi: oxirgi qo'shilgan element birinchi bo'lib olinadi.
Navbat FIFO tamoyili asosida ishlaydi: birinchi qo'shilgan element birinchi bo'lib olinadi.
Ikkilik qidiruv daraxtida chap shoxdagi qiymatlar tugundan kichik, o'ng shoxdagilar esa katta bo'ladi.
Xesh-jadval kalit bo'yicha qidirishni o'rtacha O(1) vaqtda bajaradi.
Graf tugunlar va ularni bog'lovchi qirralardan iborat bo'lib, tarmoqlar va yo'llarni modellashtirishda ishlatiladi.
"""),
                    ("Stek va navbat — taqdimot", "presentation", """--- Slayd 1 ---
Stek va navbat
--- Slayd 2 ---
Stek: LIFO — Last In, First Out. Amallar: push, pop, peek.
--- Slayd 3 ---
Navbat: FIFO — First In, First Out. Amallar: enqueue, dequeue.
--- Slayd 4 ---
Qo'llanilishi: brauzerda "orqaga" tugmasi stek, printer navbati esa navbat tuzilmasidir.
"""),
                ],
                "quiz": ("Ma'lumotlar tuzilmalari — test", "medium", [
                    ("Stek qaysi tamoyil asosida ishlaydi?", ["LIFO", "FIFO", "Tasodifiy", "Ustuvorlik bo'yicha"],
                     "Stekda oxirgi qo'shilgan element birinchi olinadi — LIFO."),
                    ("Navbat qaysi tamoyil asosida ishlaydi?", ["FIFO", "LIFO", "LILO", "Saralangan tartibda"],
                     "Navbatda birinchi kelgan birinchi xizmat qilinadi — FIFO."),
                    ("Massiv elementiga indeks orqali murojaat qilish murakkabligi?", ["O(1)", "O(n)", "O(log n)", "O(n²)"],
                     "Massiv elementlari ketma-ket joylashgani uchun manzil darhol hisoblanadi."),
                    ("Kalit bo'yicha o'rtacha O(1) vaqtda qidiruvchi tuzilma?",
                     ["Xesh-jadval", "Bog'langan ro'yxat", "Stek", "Navbat"],
                     "Xesh-funksiya kalitdan to'g'ridan-to'g'ri katak manzilini hisoblaydi."),
                    ("Brauzerdagi \"orqaga\" tugmasi qaysi tuzilmaga misol?", ["Stek", "Navbat", "Graf", "Xesh-jadval"],
                     "Oxirgi ochilgan sahifaga birinchi qaytiladi — bu stek."),
                ]),
            },
            {
                "title": "Dasturlash tillari va paradigmalari",
                "description": "Kompilyator va interpretator, OOP va funksional dasturlash.",
                "materials": [("Dasturlash paradigmalari", "lecture", """Dasturlash tillari

Kompilyator butun dastur matnini ishga tushirishdan oldin mashina kodiga o'giradi.
Interpretator esa dastur buyruqlarini satrma-satr o'qib, darhol bajaradi.
Python interpretatsiya qilinadigan, C++ esa kompilyatsiya qilinadigan tilga misoldir.
Obyektga yo'naltirilgan dasturlashning asosiy tamoyillari: inkapsulyatsiya, vorislik, polimorfizm va abstraksiya.
Inkapsulyatsiya ma'lumotlar va ular ustidagi amallarni bitta sinf ichida birlashtirib, tashqaridan yashiradi.
Vorislik yangi sinfga mavjud sinf xususiyatlarini meros qilib olish imkonini beradi.
Funksional dasturlashda funksiyalar asosiy qurilish bloki bo'lib, holat o'zgarishidan qochiladi.
""")],
                "quiz": ("Dasturlash paradigmalari — test", "easy", [
                    ("Dasturni satrma-satr o'qib bajaradigan dastur qanday ataladi?",
                     ["Interpretator", "Kompilyator", "Assembler", "Linker"],
                     "Interpretator buyruqlarni birma-bir o'qib darhol bajaradi."),
                    ("Quyidagilardan qaysi biri OOP tamoyili emas?",
                     ["Rekursiya", "Inkapsulyatsiya", "Vorislik", "Polimorfizm"],
                     "Rekursiya — algoritmik usul, OOP tamoyillari esa inkapsulyatsiya, vorislik, polimorfizm, abstraksiya."),
                    ("Mavjud sinf xususiyatlarini yangi sinfga o'tkazish nima deyiladi?",
                     ["Vorislik", "Inkapsulyatsiya", "Abstraksiya", "Kompilyatsiya"],
                     "Vorislik (inheritance) orqali yangi sinf ota sinf xususiyatlarini oladi."),
                    ("C++ qanday tilga misol?", ["Kompilyatsiya qilinadigan", "Interpretatsiya qilinadigan",
                                                 "Belgilash tili", "So'rovlar tili"],
                     "C++ dasturi ishga tushirishdan oldin mashina kodiga kompilyatsiya qilinadi."),
                    ("Funksional dasturlashda nimadan qochiladi?",
                     ["Holat o'zgarishidan", "Funksiyalardan", "O'zgaruvchilardan", "Shartlardan"],
                     "Funksional uslubda o'zgarmas ma'lumotlar va sof funksiyalar afzal ko'riladi."),
                ]),
            },
        ],
    },
    {
        "teacher": "teacher",
        "subject": "Ma'lumotlar bazalari",
        "description": "Relyatsion model, SQL va normallashtirish.",
        "topics": [
            {
                "title": "Relyatsion model",
                "description": "Jadval, kalitlar va bog'lanishlar.",
                "materials": [("Relyatsion model — ma'ruza", "lecture", """Relyatsion model

Relyatsion modelda ma'lumotlar jadvallar ko'rinishida saqlanadi.
Jadvalning har bir satri yozuv, har bir ustuni esa atribut deb ataladi.
Birlamchi kalit jadvaldagi har bir yozuvni yagona tarzda aniqlaydi va takrorlanmaydi.
Tashqi kalit bir jadvalni boshqa jadvalning birlamchi kaliti bilan bog'laydi.
Jadvallar orasida birga-bir, birga-ko'p va ko'pga-ko'p bog'lanishlar bo'ladi.
Ko'pga-ko'p bog'lanish oraliq jadval yordamida amalga oshiriladi.
PostgreSQL, MySQL va Oracle relyatsion ma'lumotlar bazasini boshqarish tizimlariga misoldir.
""")],
                "quiz": ("Relyatsion model — test", "easy", [
                    ("Jadvaldagi yozuvni yagona aniqlaydigan ustun nima deyiladi?",
                     ["Birlamchi kalit", "Tashqi kalit", "Indeks", "Atribut"],
                     "Birlamchi kalit (primary key) takrorlanmaydi va yozuvni yagona aniqlaydi."),
                    ("Ikki jadvalni bog'lovchi ustun nima deyiladi?",
                     ["Tashqi kalit", "Birlamchi kalit", "Satr", "Trigger"],
                     "Tashqi kalit (foreign key) boshqa jadvalning birlamchi kalitiga ishora qiladi."),
                    ("Ko'pga-ko'p bog'lanish qanday amalga oshiriladi?",
                     ["Oraliq jadval orqali", "Bitta ustun orqali", "Indeks orqali", "Ko'rinish (view) orqali"],
                     "Ikki jadvalning kalitlarini saqlovchi oraliq jadval kerak bo'ladi."),
                    ("Quyidagilardan qaysi biri relyatsion MBBT?",
                     ["PostgreSQL", "MongoDB", "Redis", "Elasticsearch"],
                     "PostgreSQL — relyatsion, qolganlari NoSQL tizimlar."),
                    ("Jadvalning ustuni yana qanday ataladi?", ["Atribut", "Kortej", "Kalit", "Sxema"],
                     "Satr — yozuv (kortej), ustun — atribut."),
                ]),
            },
            {
                "title": "SQL asoslari",
                "description": "SELECT, WHERE, JOIN, GROUP BY.",
                "materials": [("SQL asoslari — ma'ruza", "lecture", """SQL asoslari

SQL — relyatsion ma'lumotlar bazalari bilan ishlash uchun mo'ljallangan so'rovlar tili.
SELECT operatori jadvaldan ma'lumotlarni tanlab olish uchun ishlatiladi.
WHERE bandi yozuvlarni berilgan shart bo'yicha filtrlaydi.
INNER JOIN ikki jadvaldan faqat mos keluvchi yozuvlarni qaytaradi.
LEFT JOIN chap jadvalning barcha yozuvlarini va o'ng jadvaldagi mos yozuvlarni qaytaradi.
GROUP BY yozuvlarni guruhlaydi, HAVING esa guruhlar bo'yicha shart qo'yadi.
COUNT, SUM, AVG, MIN va MAX agregat funksiyalar hisoblanadi.
ORDER BY natijani saralaydi, DESC esa kamayish tartibini bildiradi.
"""),
                    ("SQL buyruqlari — shpargalka", "other", """SELECT ustun FROM jadval WHERE shart ORDER BY ustun DESC;
INSERT INTO jadval (a, b) VALUES (1, 2);
UPDATE jadval SET a = 5 WHERE id = 1;
DELETE FROM jadval WHERE id = 1;
SELECT guruh, AVG(ball) FROM natijalar GROUP BY guruh HAVING AVG(ball) > 70;
""")],
                "quiz": ("SQL asoslari — test", "hard", [
                    ("Guruhlar bo'yicha shart qo'yish uchun qaysi band ishlatiladi?",
                     ["HAVING", "WHERE", "ORDER BY", "LIMIT"],
                     "WHERE alohida yozuvlarni, HAVING esa GROUP BY dan keyingi guruhlarni filtrlaydi."),
                    ("Chap jadvalning barcha yozuvlarini qaytaradigan JOIN?",
                     ["LEFT JOIN", "INNER JOIN", "CROSS JOIN", "SELF JOIN"],
                     "LEFT JOIN chap jadvaldagi har bir yozuvni, mos yozuv bo'lmasa NULL bilan qaytaradi."),
                    ("Qaysi biri agregat funksiya emas?", ["UPPER", "COUNT", "AVG", "MAX"],
                     "UPPER — satr funksiyasi; COUNT, AVG, MAX — agregat funksiyalar."),
                    ("Natijani kamayish tartibida saralash uchun nima yoziladi?",
                     ["ORDER BY ustun DESC", "ORDER BY ustun ASC", "SORT ustun DOWN", "GROUP BY ustun DESC"],
                     "DESC — kamayish, ASC — o'sish tartibi."),
                    ("Mavjud yozuvni o'zgartirish buyrug'i?", ["UPDATE", "INSERT", "ALTER", "SELECT"],
                     "UPDATE yozuv qiymatlarini, ALTER esa jadval tuzilmasini o'zgartiradi."),
                    ("INNER JOIN nimani qaytaradi?",
                     ["Faqat ikkala jadvalda mos keluvchi yozuvlarni", "Chap jadvalning barcha yozuvlarini",
                      "Ikkala jadvalning barcha yozuvlarini", "Faqat birinchi yozuvni"],
                     "INNER JOIN shartga mos keluvchi juftliklarnigina qaytaradi."),
                ]),
            },
        ],
    },
    {
        "teacher": "teacher2",
        "subject": "Iqtisodiyot nazariyasi",
        "description": "Bozor mexanizmi va makroiqtisodiy ko'rsatkichlar.",
        "topics": [
            {
                "title": "Talab va taklif",
                "description": "Bozor muvozanati va narx elastikligi.",
                "materials": [("Talab va taklif — ma'ruza", "lecture", """Talab va taklif

Talab — xaridorlarning ma'lum narxda tovar sotib olishga tayyorligi va imkoniyatidir.
Talab qonuniga ko'ra, boshqa sharoitlar o'zgarmaganda narx oshsa, talab miqdori kamayadi.
Taklif — sotuvchilarning ma'lum narxda tovarni sotishga tayyorligidir.
Taklif qonuniga ko'ra narx oshsa, taklif miqdori ortadi.
Bozor muvozanati talab va taklif miqdorlari teng bo'lgan nuqtada yuzaga keladi.
Narx muvozanatdan yuqori bo'lsa, bozorda ortiqcha tovar (taklif ortiqchaligi) paydo bo'ladi.
Narx elastikligi talab miqdorining narx o'zgarishiga qanchalik sezgir ekanini ko'rsatadi.
Non va dori kabi zarur tovarlarga talab odatda noelastik bo'ladi.
""")],
                "quiz": ("Talab va taklif — test", "easy", [
                    ("Talab qonuniga ko'ra narx oshsa, talab miqdori…",
                     ["kamayadi", "ortadi", "o'zgarmaydi", "ikki baravar ortadi"],
                     "Narx va talab miqdori o'rtasida teskari bog'liqlik bor."),
                    ("Bozor muvozanati qachon yuzaga keladi?",
                     ["Talab va taklif miqdorlari teng bo'lganda", "Narx eng past bo'lganda",
                      "Taklif nolga teng bo'lganda", "Davlat narx belgilaganda"],
                     "Muvozanat nuqtasida talab miqdori taklif miqdoriga teng."),
                    ("Narx muvozanatdan yuqori bo'lsa nima yuz beradi?",
                     ["Taklif ortiqchaligi", "Tovar taqchilligi", "Muvozanat", "Talab ortadi"],
                     "Yuqori narxda sotuvchilar ko'p taklif qiladi, xaridorlar kam oladi."),
                    ("Qaysi tovarga talab odatda noelastik?", ["Non", "Sayohat", "Zargarlik buyumlari", "Restoran"],
                     "Zarur tovarlar narxi oshsa ham iste'mol deyarli kamaymaydi."),
                    ("Taklif qonuniga ko'ra narx oshsa, taklif miqdori…",
                     ["ortadi", "kamayadi", "o'zgarmaydi", "nolga tushadi"],
                     "Yuqori narx sotuvchilar uchun foydaliroq, shuning uchun taklif ortadi."),
                ]),
            },
            {
                "title": "Inflyatsiya",
                "description": "Inflyatsiya turlari, sabablari va o'lchash.",
                "materials": [("Inflyatsiya — ma'ruza", "lecture", """Inflyatsiya

Inflyatsiya — narxlar umumiy darajasining uzoq muddat davomida barqaror o'sishidir.
Inflyatsiya iste'mol narxlari indeksi (INI) yordamida o'lchanadi.
Talab inflyatsiyasi yalpi talab ishlab chiqarish imkoniyatlaridan oshib ketganda yuzaga keladi.
Xarajatlar inflyatsiyasi ishlab chiqarish xarajatlari, masalan, xomashyo narxi oshganda yuzaga keladi.
Yillik 100 foizdan yuqori inflyatsiya giperinflyatsiya deb ataladi.
Markaziy bank inflyatsiyani jilovlash uchun asosiy stavkani oshirishi mumkin.
Narxlarning umumiy darajasi pasayishi deflyatsiya deyiladi.
""")],
                "quiz": ("Inflyatsiya — test", "medium", [
                    ("Inflyatsiya qaysi ko'rsatkich bilan o'lchanadi?",
                     ["Iste'mol narxlari indeksi", "Ishsizlik darajasi", "Valyuta kursi", "Soliq stavkasi"],
                     "INI iste'mol savatchasi narxining o'zgarishini ko'rsatadi."),
                    ("Narxlar umumiy darajasining pasayishi nima deyiladi?",
                     ["Deflyatsiya", "Stagflyatsiya", "Devalvatsiya", "Retsessiya"],
                     "Deflyatsiya — inflyatsiyaning teskarisi."),
                    ("Xomashyo narxi oshishidan kelib chiqqan inflyatsiya turi?",
                     ["Xarajatlar inflyatsiyasi", "Talab inflyatsiyasi", "Giperinflyatsiya", "Yashirin inflyatsiya"],
                     "Ishlab chiqarish xarajatlari oshsa, narxlar ham ko'tariladi."),
                    ("Markaziy bank inflyatsiyani pasaytirish uchun nima qiladi?",
                     ["Asosiy stavkani oshiradi", "Ko'proq pul chiqaradi", "Soliqlarni bekor qiladi",
                      "Importni taqiqlaydi"],
                     "Yuqori stavka kreditni qimmatlashtirib, talabni sovutadi."),
                    ("Giperinflyatsiya qachon deyiladi?",
                     ["Yillik inflyatsiya 100% dan oshganda", "Yillik 5% bo'lganda", "Narxlar tushganda",
                      "Ish haqi oshganda"],
                     "Juda yuqori — yiliga 100% dan ortiq narx o'sishi giperinflyatsiya hisoblanadi."),
                ]),
            },
        ],
    },
    {
        "teacher": "teacher2",
        "subject": "Huquqshunoslik asoslari",
        "description": "Konstitutsiyaviy va mehnat huquqi asoslari.",
        "topics": [
            {
                "title": "Konstitutsiyaviy huquq asoslari",
                "description": "Konstitutsiya, davlat hokimiyati tarmoqlari.",
                "materials": [("Konstitutsiyaviy huquq — ma'ruza", "lecture", """Konstitutsiyaviy huquq

Konstitutsiya davlatning oliy yuridik kuchga ega bo'lgan asosiy qonunidir.
Boshqa barcha qonunlar va normativ hujjatlar Konstitutsiyaga zid bo'lishi mumkin emas.
Davlat hokimiyati qonun chiqaruvchi, ijro etuvchi va sud hokimiyatiga bo'linadi.
Hokimiyatlar bo'linishi tamoyili hokimiyatni bir qo'lda to'planib qolishining oldini oladi.
Inson huquqlari va erkinliklari Konstitutsiya bilan kafolatlanadi.
Sud hokimiyati boshqa hokimiyat tarmoqlaridan mustaqil holda faoliyat yuritadi.
"""), ("Konstitutsiyaviy normalar — tanlangan moddalar", "law", """Ushbu hujjat o'quv maqsadida tayyorlangan namunaviy matn bo'lib, rasmiy qonun matni emas.
Konstitutsiya oliy yuridik kuchga ega.
Davlat hokimiyati tizimi hokimiyatning qonun chiqaruvchi, ijro etuvchi va sud hokimiyatiga bo'linishi prinsipiga asoslanadi.
Har kim sud orqali o'z huquq va erkinliklarini himoya qilish huquqiga ega.
""")],
                "quiz": ("Konstitutsiyaviy huquq — test", "medium", [
                    ("Davlatning oliy yuridik kuchga ega asosiy qonuni?",
                     ["Konstitutsiya", "Fuqarolik kodeksi", "Prezident farmoni", "Hukumat qarori"],
                     "Konstitutsiya boshqa barcha qonunlardan ustun turadi."),
                    ("Hokimiyatlar bo'linishi tamoyiliga ko'ra hokimiyat nechta tarmoqqa bo'linadi?",
                     ["Uchta", "Ikkita", "To'rtta", "Beshta"],
                     "Qonun chiqaruvchi, ijro etuvchi va sud hokimiyati."),
                    ("Hokimiyatlar bo'linishining asosiy maqsadi?",
                     ["Hokimiyatning bir qo'lda to'planishining oldini olish", "Soliqlarni kamaytirish",
                      "Saylovlarni bekor qilish", "Sudlarni tugatish"],
                     "Tarmoqlar bir-birini o'zaro nazorat qiladi va muvozanatlaydi."),
                    ("Qonun Konstitutsiyaga zid bo'lsa…",
                     ["u qo'llanilmaydi", "Konstitutsiya o'zgaradi", "ikkalasi teng kuchga ega",
                      "qonun ustun turadi"],
                     "Konstitutsiyaning oliy yuridik kuchi shuni anglatadi."),
                    ("Sud hokimiyatining asosiy xususiyati?", ["Mustaqillik", "Ijro hokimiyatiga bo'ysunish",
                                                               "Qonun chiqarish", "Saylovlarni o'tkazish"],
                     "Sudlar mustaqil va faqat qonunga bo'ysunadi."),
                ]),
            },
            {
                "title": "Mehnat huquqi asoslari",
                "description": "Mehnat shartnomasi, ish vaqti va dam olish.",
                "materials": [("Mehnat huquqi — ma'ruza", "lecture", """Mehnat huquqi

Mehnat shartnomasi xodim va ish beruvchi o'rtasidagi kelishuvdir.
Mehnat shartnomasi yozma shaklda tuziladi.
Ish vaqti va dam olish vaqti qonun hujjatlari bilan tartibga solinadi.
Xodim har yili haq to'lanadigan mehnat ta'tili olish huquqiga ega.
""")],
                "draft": True,
                "quiz": ("Mehnat huquqi — test (qoralama)", "easy", [
                    ("Mehnat shartnomasi qanday shaklda tuziladi?", ["Yozma", "Og'zaki", "Ixtiyoriy", "Faqat elektron"],
                     "Mehnat shartnomasi yozma shaklda tuziladi."),
                    ("Mehnat shartnomasi kimlar o'rtasida tuziladi?",
                     ["Xodim va ish beruvchi", "Ikki xodim", "Xodim va kasaba uyushmasi", "Ish beruvchi va sud"],
                     "Shartnoma taraflari — xodim va ish beruvchi."),
                ]),
            },
        ],
    },
]

TEACHERS = {
    "teacher": dict(full_name="Karimova Dilnoza Rustamovna", position="Dotsent", academic_title="PhD",
                    subjects_taught="Informatika, Ma'lumotlar bazalari"),
    "teacher2": dict(full_name="Usmonov Bekzod Anvarovich", position="Katta o'qituvchi",
                     academic_title="Iqtisod fanlari nomzodi", subjects_taught="Iqtisodiyot, Huquq"),
}

# (login, F.I.Sh., kurs, guruh, qobiliyat 0..1)
STUDENTS = [
    ("student", "Aliyev Jasur Bahodirovich", 1, "101", None),
    ("student2", "Tursunova Madina Akmalovna", 1, "101", 0.88),
    ("student3", "Rahimov Sardor Ulug'bekovich", 1, "101", 0.55),
    ("student4", "Qodirova Nilufar Sherzodovna", 1, "101", 0.74),
    ("student5", "Ergashev Doniyor Ravshanovich", 1, "101", 0.42),
    ("student6", "Yusupova Shahnoza Ilhomovna", 1, "101", 0.81),
    ("student7", "Mirzayev Otabek Komilovich", 1, "101", 0.63),
    ("student8", "Abdullayeva Zarina Botirovna", 1, "102", 0.92),
    ("student9", "Xolmatov Bobur Farhodovich", 1, "102", 0.58),
    ("student10", "Saidova Malika Rustamovna", 1, "102", 0.71),
    ("student11", "Nazarov Sanjar Erkinovich", 1, "102", 0.47),
    ("student12", "Karimova Sevara Davronovna", 1, "102", 0.79),
    ("student13", "Ismoilov Javohir Alisherovich", 2, "201", 0.84),
    ("student14", "Hamidova Dilfuza Odilovna", 2, "201", 0.66),
    ("student15", "Rustamov Aziz Baxtiyorovich", 2, "201", 0.52),
    ("student16", "Olimova Feruza Shuhratovna", 2, "201", 0.9),
    ("student17", "Toshpulatov Ulug'bek Nodirovich", 2, "201", 0.61),
]

# Asosiy demo talaba uchun mavzu bo'yicha natijalar dinamikasi (urinishlar ketma-ketligi, foizda)
MAIN_STUDENT_PLAN = {
    "Algoritmlar va ularning xossalari": [50, 67, 100],
    "Ma'lumotlar tuzilmalari": [60, 80],
    "Dasturlash tillari va paradigmalari": [80],
    "Relyatsion model": [60, 80],
    "SQL asoslari": [33, 50],
    "Talab va taklif": [100],
    "Inflyatsiya": [40, 60],
}

CHAT = [
    ("user", "Binar qidiruv nima uchun faqat saralangan massivda ishlaydi?"),
    ("assistant", "Yaxshi savol! Binar qidiruv har qadamda **o'rtadagi element** bilan taqqoslaydi:\n\n"
                  "1. Agar qidirilayotgan son o'rtadagidan kichik bo'lsa — chap yarmida qidiriladi.\n"
                  "2. Katta bo'lsa — o'ng yarmida.\n\n"
                  "Bu mantiq faqat elementlar **tartiblangan** bo'lsagina to'g'ri ishlaydi. Manbada ham shunday deyilgan: "
                  "«Binar qidiruv faqat saralangan massivda ishlaydi va uning murakkabligi O(log n) ga teng»."),
    ("user", "O(log n) ni oddiy misolda tushuntirib bera olasizmi?"),
    ("assistant", "Albatta. 1024 ta elementli saralangan massivni olaylik. Har qadamda qidiruv sohasi ikki marta kichrayadi:\n\n"
                  "- 1024 → 512 → 256 → 128 → 64 → 32 → 16 → 8 → 4 → 2 → 1\n\n"
                  "Ya'ni ko'pi bilan **10 ta** taqqoslash yetadi, chunki 2¹⁰ = 1024. Chiziqli qidiruvda esa 1024 tagacha taqqoslash kerak bo'lardi."),
]
