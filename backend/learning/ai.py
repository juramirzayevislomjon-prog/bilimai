"""
AI xizmati: OpenAI yoki Gemini (HTTP orqali), kalit bo'lmasa — "mock" (demo) rejim.

Muhim tamoyillar:
- API kalitlari faqat serverda saqlanadi.
- AI'ga faqat o'quv materiali matni va savollar yuboriladi, shaxsiy ma'lumotlar yuborilmaydi.
- Test bali AI'ga bog'liq emas: u serverda to'g'ri javoblar soni bo'yicha hisoblanadi.
"""
import json
import logging
import random
import re

import requests
from django.conf import settings

logger = logging.getLogger(__name__)


class AIError(Exception):
    pass


LEVELS = ["A1", "A2", "B1", "B2", "C1"]
LANG_NAMES = {"en": "ingliz", "ru": "rus"}
DIFFICULTY_NAMES = {"easy": "oson", "medium": "o'rta", "hard": "qiyin"}


# ---------------------------------------------------------------------------
# Provayderlar
# ---------------------------------------------------------------------------

def provider() -> str:
    p = settings.AI_PROVIDER
    if p == "openai" and settings.OPENAI_API_KEY:
        return "openai"
    if p == "gemini" and settings.GEMINI_API_KEY:
        return "gemini"
    if p == "groq" and settings.GROQ_API_KEY:
        return "groq"
    return "mock"


# OpenAI-mos (OpenAI-compatible) provayderlar: manzil, kalit, model
OPENAI_COMPATIBLE = {
    "openai": ("https://api.openai.com/v1/chat/completions", "OPENAI_API_KEY", "OPENAI_MODEL"),
    "groq": ("https://api.groq.com/openai/v1/chat/completions", "GROQ_API_KEY", "GROQ_MODEL"),
}


def complete(system: str, messages: list[dict], json_mode: bool = False) -> str:
    """messages: [{"role": "user"|"assistant", "content": str}, ...]"""
    p = provider()
    try:
        if p in OPENAI_COMPATIBLE:
            url, key_name, model_name = OPENAI_COMPATIBLE[p]
            payload = {
                "model": getattr(settings, model_name),
                "temperature": 0.4,
                "messages": [{"role": "system", "content": system}, *messages],
            }
            if json_mode:
                payload["response_format"] = {"type": "json_object"}
            r = requests.post(
                url,
                headers={"Authorization": f"Bearer {getattr(settings, key_name)}"},
                json=payload,
                timeout=settings.AI_TIMEOUT,
            )
            if r.status_code >= 400:
                raise AIError(_openai_error(p, r))
            return r.json()["choices"][0]["message"]["content"]

        if p == "gemini":
            config = {"temperature": 0.4}
            if json_mode:
                config["responseMimeType"] = "application/json"
            payload = {
                "systemInstruction": {"parts": [{"text": system}]},
                "contents": [
                    {"role": "model" if m["role"] == "assistant" else "user", "parts": [{"text": m["content"]}]}
                    for m in messages
                ],
                "generationConfig": config,
            }
            r = requests.post(
                f"https://generativelanguage.googleapis.com/v1beta/models/{settings.GEMINI_MODEL}:generateContent",
                headers={"x-goog-api-key": settings.GEMINI_API_KEY},
                json=payload,
                timeout=settings.AI_TIMEOUT,
            )
            if r.status_code >= 400:
                raise AIError(_gemini_error(r))
            data = r.json()
            candidate = (data.get("candidates") or [{}])[0]
            parts = candidate.get("content", {}).get("parts", [])
            text = "".join(part.get("text", "") for part in parts if not part.get("thought"))
            if not text:
                reason = candidate.get("finishReason") or data.get("promptFeedback", {}).get("blockReason") or "bo'sh javob"
                raise AIError(f"Gemini javob qaytarmadi ({reason}).")
            return text
    except AIError as exc:
        logger.warning("AI so'rovida xatolik (%s): %s", p, exc)
        raise
    except (requests.RequestException, KeyError, IndexError, ValueError) as exc:
        logger.warning("AI so'rovida xatolik (%s): %s", p, exc)
        raise AIError("AI xizmati vaqtincha javob bermadi.") from exc
    raise AIError("AI provayder sozlanmagan.")


GEMINI_HINTS = {
    400: "So'rov rad etildi — model nomi (GEMINI_MODEL) yoki kalit noto'g'ri bo'lishi mumkin.",
    401: "API kalit noto'g'ri.",
    403: "API kalitga ruxsat yo'q yoki Generative Language API yoqilmagan.",
    404: "Model topilmadi — GEMINI_MODEL nomini tekshiring.",
    429: "So'rovlar limiti (kvota) tugadi — birozdan keyin urinib ko'ring.",
}


OPENAI_HINTS = {
    400: "So'rov rad etildi — model nomi yoki so'rov noto'g'ri bo'lishi mumkin.",
    401: "API kalit noto'g'ri.",
    403: "API kalitga ruxsat yo'q (mintaqa yoki akkaunt cheklovi bo'lishi mumkin).",
    404: "Model topilmadi — model nomini tekshiring.",
    413: "Matn juda uzun — qisqaroq material bilan urinib ko'ring.",
    429: "So'rovlar limiti tugadi — bir daqiqadan keyin urinib ko'ring yoki qisqaroq material tanlang.",
}


def _openai_error(p: str, r) -> str:
    try:
        msg = r.json().get("error", {}).get("message", "")
    except ValueError:
        msg = ""
    name = "Groq" if p == "groq" else "OpenAI"
    hint = OPENAI_HINTS.get(r.status_code, f"{name} xizmati xatolik qaytardi.")
    return f"{name} {r.status_code}: {hint}" + (f" ({msg[:200]})" if msg else "")


def _gemini_error(r) -> str:
    try:
        msg = r.json().get("error", {}).get("message", "")
    except ValueError:
        msg = ""
    hint = GEMINI_HINTS.get(r.status_code, "Gemini xizmati xatolik qaytardi.")
    if "billing" in msg.lower() or "free tier" in msg.lower():
        hint = ("Bu Google loyihasida bepul tarif yo'q — https://aistudio.google.com/billing "
                "da to'lovni (billing) yoqing yoki boshqa Google akkauntdan kalit oling.")
    return f"Gemini {r.status_code}: {hint}" + (f" ({msg[:200]})" if msg else "")


def status() -> dict:
    p = provider()
    model = {"openai": settings.OPENAI_MODEL, "gemini": settings.GEMINI_MODEL, "groq": settings.GROQ_MODEL}.get(p, "")
    return {
        "provider": p,
        "model": model,
        "requested": settings.AI_PROVIDER,
        "configured": p != "mock",
        "missing_key": settings.AI_PROVIDER in ("openai", "gemini", "groq") and p == "mock",
    }


def _parse_json(text: str):
    text = text.strip()
    text = re.sub(r"^```(?:json)?\s*|\s*```$", "", text)
    try:
        return json.loads(text)
    except json.JSONDecodeError:
        m = re.search(r"\{.*\}", text, re.S)
        if m:
            return json.loads(m.group(0))
        raise


# ---------------------------------------------------------------------------
# Manbadan kontekst olish (MVP: kalit so'zlar bo'yicha; keyinchalik RAG/embeddings)
# ---------------------------------------------------------------------------

WORD_RE = re.compile(r"[\wЀ-ӿʻʼ'‘’-]+", re.U)


def _tokens(text: str) -> set[str]:
    return {w.lower() for w in WORD_RE.findall(text) if len(w) > 3}


def _chunks(text: str, size: int = 900) -> list[str]:
    paras = [p.strip() for p in re.split(r"\n\s*\n|\n", text) if p.strip()]
    chunks, buf = [], ""
    for p in paras:
        if len(buf) + len(p) > size and buf:
            chunks.append(buf)
            buf = ""
        buf = f"{buf}\n{p}" if buf else p
    if buf:
        chunks.append(buf)
    return chunks


def relevant_context(text: str, query: str, max_chars: int = 6000) -> str:
    if not text:
        return ""
    chunks = _chunks(text)
    q = _tokens(query)
    if not q:
        return text[:max_chars]
    scored = sorted(enumerate(chunks), key=lambda ic: -len(q & _tokens(ic[1])))
    picked, total = [], 0
    for idx, ch in scored:
        if total + len(ch) > max_chars:
            continue
        if q & _tokens(ch) or not picked:
            picked.append(idx)
            total += len(ch)
    return "\n\n".join(chunks[i] for i in sorted(picked))


def _sentences(text: str) -> list[str]:
    parts = re.split(r"(?<=[.!?])\s+|\n+", text)
    return [s.strip() for s in parts if 40 <= len(s.strip()) <= 320]


# ---------------------------------------------------------------------------
# Test generatsiyasi
# ---------------------------------------------------------------------------

def _normalize_questions(data, count: int) -> list[dict]:
    items = data.get("questions", []) if isinstance(data, dict) else data
    out = []
    for q in items:
        options = [str(o).strip() for o in q.get("options", []) if str(o).strip()]
        try:
            correct = int(q.get("correct_index", -1))
        except (TypeError, ValueError):
            continue
        if not q.get("text") or len(options) < 2 or not (0 <= correct < len(options)):
            continue
        out.append({
            "text": str(q["text"]).strip(),
            "options": options[:6],
            "correct_index": correct,
            "explanation": str(q.get("explanation", "")).strip(),
        })
    return out[:count]


QUIZ_JSON_SPEC = (
    'Faqat JSON qaytar: {"questions": [{"text": "...", "options": ["A", "B", "C", "D"], '
    '"correct_index": 0, "explanation": "nega bu javob to\'g\'ri"}]}'
)


def generate_quiz(source_text: str, count: int, difficulty: str) -> tuple[list[dict], str]:
    """Qaytaradi: (savollar, ishlatilgan provayder)."""
    if not source_text.strip():
        raise AIError("Manbada matn yo'q. PDF/DOCX/PPTX/TXT faylni yuklang (skaner qilingan PDF o'qilmaydi).")
    if provider() != "mock":
        system = (
            "Sen universitet o'qituvchisi uchun test tuzuvchi yordamchisan. Savollarni FAQAT berilgan manba "
            "asosida, o'zbek tilida tuz. Har bir savolda 4 ta variant va bitta to'g'ri javob bo'lsin. "
            + QUIZ_JSON_SPEC
        )
        user = (
            f"Savollar soni: {count}. Qiyinlik darajasi: {DIFFICULTY_NAMES.get(difficulty, difficulty)}.\n\n"
            f"MANBA:\n{source_text[:15000]}"
        )
        try:
            questions = _normalize_questions(_parse_json(complete(system, [{"role": "user", "content": user}], True)), count)
            if questions:
                return questions, provider()
        except (AIError, ValueError, json.JSONDecodeError):
            logger.warning("AI test generatsiyasi muvaffaqiyatsiz, demo generatorga o'tildi")
    questions = mock_quiz(source_text, count)
    if not questions:
        raise AIError("Manbadan test yaratish uchun yetarli matn topilmadi.")
    return questions, "mock"


STOP = {
    "uchun", "bilan", "hamda", "ammo", "lekin", "yoki", "ushbu", "bunda", "keyin", "bo'lgan", "qilib",
    "orqali", "kabi", "shuning", "boshqa", "barcha", "which", "there", "their", "about", "этого", "который",
}


def mock_quiz(text: str, count: int) -> list[dict]:
    """Kalitsiz demo: manba gaplaridan "bo'sh joyni to'ldiring" savollari."""
    rnd = random.Random(len(text))
    sentences = _sentences(text)
    all_words = [w for w in WORD_RE.findall(text) if len(w) >= 5 and w.lower() not in STOP]
    vocab = list(dict.fromkeys(all_words))
    rnd.shuffle(sentences)
    out = []
    for s in sentences:
        words = [w for w in WORD_RE.findall(s) if len(w) >= 5 and w.lower() not in STOP]
        if not words:
            continue
        answer = max(words, key=len)
        distractors = [w for w in vocab if w.lower() != answer.lower()]
        if len(distractors) < 3:
            continue
        options = rnd.sample(distractors, 3) + [answer]
        rnd.shuffle(options)
        blanked = re.sub(rf"\b{re.escape(answer)}\b", "_____", s, count=1)
        out.append({
            "text": f"Bo'sh joyni to'ldiring: {blanked}",
            "options": options,
            "correct_index": options.index(answer),
            "explanation": f"Manbada shunday deyilgan: «{s}»",
        })
        if len(out) >= count:
            break
    return out


# ---------------------------------------------------------------------------
# Savol-javob, mavzu darsi, xatolar tahlili
# ---------------------------------------------------------------------------

NOT_FOUND = "Yuklangan manbalarda bu savolga javob topilmadi."


PROGRESS_WORDS = ("progress", "natija", "o'zlashtir", "o‘zlashtir", "baho", "ball", "reyting", "zaif",
                  "qanday o'qiyap", "qanday o‘qiyap", "my score", "результат", "прогресс", "успеваем")


def _asks_progress(question: str) -> bool:
    q = question.lower()
    return any(w in q for w in PROGRESS_WORDS)


def answer_question(question: str, context: str, history: list[dict], mode: str = "general", language: str = "",
                    student_info: str = "") -> str:
    if provider() == "mock":
        if mode == "language":
            return mock_language_tutor(question, language, len(history))
        if student_info and _asks_progress(question):
            return "**Sizning progressingiz (tizimdagi ma'lumotlar bo'yicha):**\n\n" + "\n".join(
                f"- {line}" for line in student_info.splitlines())
        return _mock_answer(question, context, mode)
    if mode == "language":
        lang = LANG_NAMES.get(language, "ingliz")
        system = (
            f"Sen {lang} tili o'qituvchisisan. Foydalanuvchi bilan {lang} tilida sodda suhbat qil, "
            "xatolarini muloyimlik bilan tuzat va qisqa izohni o'zbek tilida ber."
        )
    elif context:
        system = (
            "Sen BILIM AI ta'lim yordamchisisan. Talabaga o'zbek tilida, sodda va bosqichma-bosqich tushuntir. "
            "Avvalo quyidagi MANBA'ga tayan. Agar manbada javob bo'lmasa, aynan shunday deb ayt: "
            f"\"{NOT_FOUND}\" va shundan keyingina umumiy bilim asosida qisqa izoh berib, uni "
            "\"(umumiy bilim)\" deb belgilab qo'y.\n\nMANBA:\n" + context
        )
    else:
        system = "Sen BILIM AI ta'lim yordamchisisan. O'zbek tilida aniq, qisqa va tushunarli javob ber."
        if student_info:
            system += (
                "\n\nQuyida shu talabaning BILIM AI tizimidagi haqiqiy natijalari berilgan. Talaba o'z progressi, "
                "baholari, zaif mavzulari yoki nimani takrorlash kerakligi haqida so'rasa, FAQAT shu ma'lumotlarga "
                "tayan, raqamlarni o'zgartirma va yo'q ma'lumotni o'ylab topma. Natijalarni tahlil qilib, aniq "
                "keyingi qadamlarni tavsiya qil. Talaba boshqa tilda yozsa, o'sha tilda javob ber.\n\n"
                "TALABA NATIJALARI:\n" + student_info
            )
    msgs = [*history[-10:], {"role": "user", "content": question}]
    return complete(system, msgs)


def _mock_answer(question: str, context: str, mode: str) -> str:
    prefix = "_(Demo rejim: AI kaliti ulanmagan. Javob manbadan kalit so'zlar bo'yicha olingan.)_\n\n"
    if not context:
        return prefix + "Bu savolga javob berish uchun manba tanlanmagan. Mavzu sahifasidan savol bering."
    q = _tokens(question)
    scored = sorted(((len(q & _tokens(s)), s) for s in _sentences(context)), key=lambda x: -x[0])
    top = scored[0][0] if scored else 0
    hits = [s for n, s in scored if n and n >= max(1, top - 1)]
    if not hits:
        return prefix + NOT_FOUND
    return prefix + "Manbadan topilgan ma'lumotlar:\n\n" + "\n".join(f"- {s}" for s in hits[:5])


def topic_lesson(title: str, context: str) -> str:
    if provider() == "mock":
        sentences = _sentences(context)
        if not sentences:
            return f"## {title}\n\nBu mavzu uchun hali o'quv materiali yuklanmagan."
        step = max(1, len(sentences) // 5)
        parts = [f"## {title}: bosqichma-bosqich o'rganish\n",
                 "_(Demo rejim: matn manbadan avtomatik ajratilgan.)_\n"]
        for i, start in enumerate(range(0, min(len(sentences), step * 5), step), start=1):
            parts.append(f"### {i}-qadam\n" + " ".join(sentences[start:start + step]))
        parts.append("### Mustahkamlash\nAsosiy tushunchalarni o'z so'zlaringiz bilan qayta yozing va yakuniy testni topshiring.")
        return "\n\n".join(parts)
    system = (
        "Sen tajribali o'qituvchisan. Berilgan manba asosida mavzuni o'zbek tilida 4-6 qadamda bosqichma-bosqich "
        "tushuntir: har qadamda asosiy g'oya, sodda misol va o'zini tekshirish uchun 1 savol. Markdown ishlat. "
        "Manbada yo'q faktlarni o'ylab topma."
    )
    return complete(system, [{"role": "user", "content": f"Mavzu: {title}\n\nMANBA:\n{context[:12000]}"}])


def mistakes_feedback(topic_title: str, score: float, mistakes: list[dict]) -> str:
    if not mistakes:
        return "Barcha javoblar to'g'ri. Ajoyib natija! Keyingi mavzuga o'tishingiz mumkin."
    if provider() == "mock":
        lines = [f"**Natija: {score:.0f}%.** Quyidagi savollarda xato bo'ldi:\n"]
        for m in mistakes[:8]:
            lines.append(f"- {m['question']}\n  - To'g'ri javob: **{m['correct']}**")
        lines.append(
            "\n**Individual topshiriqlar:**\n"
            "1. Xato qilingan savollarga oid bo'limlarni materialdan qayta o'qing.\n"
            "2. Har bir to'g'ri javobni nima uchun to'g'ri ekanini 1-2 gapda yozing.\n"
            "3. «Mashq testi» tugmasi orqali shu xatolar bo'yicha qayta mashq qiling."
        )
        return "\n".join(lines)
    payload = "\n".join(
        f"- Savol: {m['question']}\n  Tanlangan: {m['chosen']}\n  To'g'ri: {m['correct']}\n  Izoh: {m['explanation']}"
        for m in mistakes[:15]
    )
    system = (
        "Sen talabaga yordam beruvchi o'qituvchisan. Xatolar asosida o'zbek tilida qisqa tahlil yoz: "
        "1) qaysi bilim bo'shliqlari borligi, 2) har bir xatoning sababi qisqacha, 3) 3 ta aniq individual "
        "topshiriq. Markdown ishlat. Talabani ruhlantir."
    )
    return complete(system, [{"role": "user", "content": f"Mavzu: {topic_title}\nBall: {score:.0f}%\nXatolar:\n{payload}"}])


# ---------------------------------------------------------------------------
# Chet tillari
# ---------------------------------------------------------------------------

def level_from_score(score: float) -> str:
    if score < 20:
        return "A1"
    if score < 40:
        return "A2"
    if score < 60:
        return "B1"
    if score < 80:
        return "B2"
    return "C1"


LANG_BANK = {
    "en": [
        ("A1", "She ___ a student.", ["is", "are", "am", "be"], 0),
        ("A1", "I ___ coffee every morning.", ["drink", "drinks", "drinking", "drank"], 0),
        ("A2", "We ___ to London last summer.", ["went", "go", "have gone", "going"], 0),
        ("A2", "There isn't ___ milk in the fridge.", ["any", "some", "many", "a"], 0),
        ("B1", "If it rains, we ___ at home.", ["will stay", "stayed", "would stay", "stay"], 0),
        ("B1", "I have lived here ___ 2015.", ["since", "for", "from", "during"], 0),
        ("B2", "The report ___ by the time the manager arrived.", ["had been finished", "has finished", "was finishing", "finishes"], 0),
        ("B2", "I'd rather you ___ smoke here.", ["didn't", "don't", "won't", "not"], 0),
        ("C1", "___ had I arrived than the phone rang.", ["No sooner", "Hardly", "Scarcely", "As soon"], 0),
        ("C1", "The findings ___ doubt on the original theory.", ["cast", "threw", "put", "made"], 0),
    ],
    "ru": [
        ("A1", "Это ___ книга.", ["моя", "мой", "моё", "мои"], 0),
        ("A1", "Я ___ студент.", ["—", "есть", "быть", "был"], 0),
        ("A2", "Вчера мы ___ в кино.", ["ходили", "ходим", "пойдём", "ходить"], 0),
        ("A2", "У меня нет ___.", ["брата", "брат", "брату", "братом"], 0),
        ("B1", "Если бы я знал, я бы ___.", ["пришёл", "приду", "прихожу", "приходить"], 0),
        ("B1", "Я думаю ___ своей семье.", ["о", "про", "на", "в"], 0),
        ("B2", "Несмотря ___ дождь, мы пошли гулять.", ["на", "в", "с", "за"], 0),
        ("B2", "Книга, ___ я читаю, очень интересная.", ["которую", "которая", "которой", "который"], 0),
        ("C1", "Он сделал это ___ своей воли.", ["помимо", "кроме", "вместо", "вследствие"], 0),
        ("C1", "Выберите синоним слова «незыблемый»:", ["непоколебимый", "неустойчивый", "незаметный", "невероятный"], 0),
    ],
}


def _bank_questions(language: str, levels: list[str], count: int, seed: int) -> list[dict]:
    rnd = random.Random(seed)
    items = [q for q in LANG_BANK.get(language, LANG_BANK["en"]) if q[0] in levels]
    rnd.shuffle(items)
    out = []
    for level, text, options, correct in sorted(items[:count], key=lambda x: LEVELS.index(x[0])):
        opts = options[:]
        right = opts[correct]
        rnd.shuffle(opts)
        out.append({
            "text": f"[{level}] {text}",
            "options": opts,
            "correct_index": opts.index(right),
            "explanation": f"To'g'ri javob: {right}",
        })
    return out


def language_quiz(language: str, level: str | None, count: int, seed: int = 0) -> tuple[list[dict], str]:
    lang = LANG_NAMES.get(language, "ingliz")
    if provider() != "mock":
        if level:
            task = f"{level} darajasidagi {count} ta grammatika va lug'at savoli"
        else:
            task = f"A1 dan C1 gacha darajalar bo'yicha teng taqsimlangan, osondan qiyinga {count} ta savol"
        system = (
            f"Sen {lang} tili bo'yicha test tuzuvchisan. Savollar {lang} tilida, izohlar o'zbek tilida bo'lsin. "
            "Har bir savol matni boshida [A1]..[C1] kabi darajani yoz. " + QUIZ_JSON_SPEC
        )
        try:
            qs = _normalize_questions(_parse_json(complete(system, [{"role": "user", "content": task}], True)), count)
            if qs:
                return qs, provider()
        except (AIError, ValueError, json.JSONDecodeError):
            logger.warning("Til testi generatsiyasi muvaffaqiyatsiz, savollar bankiga o'tildi")
    levels = [level] if level else LEVELS
    if level and level in LEVELS:
        i = LEVELS.index(level)
        levels = LEVELS[max(0, i - 1): i + 2]
    return _bank_questions(language, levels, count, seed), "mock"


def language_lesson(language: str, level: str, lesson_no: int) -> str:
    lang = LANG_NAMES.get(language, "ingliz")
    if provider() == "mock":
        return (
            f"## {lang.capitalize()} tili — {level} daraja, {lesson_no}-dars\n\n"
            "_(Demo rejim: AI kaliti ulanmagan, dars namunaviy.)_\n\n"
            "### Grammatika\nGap tuzilishi va zamonlarni takrorlang: har bir zamon uchun 3 tadan misol yozing.\n\n"
            "### Lug'at\nBugungi mavzu bo'yicha 10 ta yangi so'z yozib oling va ular bilan gap tuzing.\n\n"
            "### Amaliyot\nAI yordamchi bilan shu tilda 5 daqiqa yozma suhbat qiling, so'ng dars testini topshiring."
        )
    system = (
        f"Sen {lang} tili o'qituvchisisan. {level} darajadagi o'quvchi uchun qisqa dars tuz: grammatika qoidasi "
        "(misollar bilan), 8-10 ta yangi so'z (tarjimasi bilan), 2 ta amaliy mashq. Tushuntirishlar o'zbek tilida, "
        "misollar o'rganilayotgan tilda. Markdown ishlat."
    )
    return complete(system, [{"role": "user", "content": f"{lesson_no}-dars, daraja {level}."}])


# ---------------------------------------------------------------------------
# Demo til tutori (AI kalitisiz): oddiy grammatik xatolarni topadi va suhbatni davom ettiradi
# ---------------------------------------------------------------------------

_I_FORMS = {"goes": "go", "does": "do", "has": "have", "is": "am", "likes": "like", "wants": "want", "plays": "play",
            "works": "work", "lives": "live"}
_HE_FORMS = {"go": "goes", "do": "does", "have": "has", "like": "likes", "want": "wants", "play": "plays",
             "work": "works", "live": "lives", "are": "is", "don't": "doesn't"}
_PL_FORMS = {"is": "are", "was": "were", "has": "have", "goes": "go", "likes": "like"}
_PAST = {"went": "go", "saw": "see", "ate": "eat", "came": "come", "took": "take", "made": "make", "wrote": "write"}
_RU_YA = {"идти": "иду", "быть": "буду", "делать": "делаю", "читать": "читаю", "писать": "пишу",
          "работать": "работаю", "жить": "живу", "любить": "люблю", "хотеть": "хочу"}
_RU_ON = {"идти": "идёт", "делать": "делает", "читать": "читает", "работать": "работает", "жить": "живёт"}


def _alt(words):
    return "|".join(re.escape(w) for w in words)


EN_RULES = [
    (r"(^|\s)i(?=\s|')", lambda m: f"{m.group(1)}I", "“I” har doim bosh harf bilan yoziladi."),
    (rf"\b(I)\s+({_alt(_I_FORMS)})\b", lambda m: f"I {_I_FORMS[m.group(2).lower()]}",
     "“I” bilan fe’l -s qo‘shimchasisiz ishlatiladi, “to be” esa “am” bo‘ladi."),
    (rf"\b(he|she|it|He|She|It)\s+({_alt(_HE_FORMS)})(?![\w'])", lambda m: f"{m.group(1)} {_HE_FORMS[m.group(2).lower()]}",
     "3-shaxs birlikda (he/she/it) fe’lga -s/-es qo‘shiladi: he goes, she has."),
    (rf"\b(you|we|they|You|We|They)\s+({_alt(_PL_FORMS)})\b", lambda m: f"{m.group(1)} {_PL_FORMS[m.group(2).lower()]}",
     "you/we/they bilan ko‘plik shakli ishlatiladi: they are, we were."),
    (r"\b([Aa])\s+([aeiouAEIOU]\w*)", lambda m: f"{m.group(1)}n {m.group(2)}",
     "Unli tovush bilan boshlanadigan so‘zdan oldin “an” ishlatiladi: an apple."),
    (rf"\b(didn't|did not)\s+({_alt(_PAST)})\b", lambda m: f"{m.group(1)} {_PAST[m.group(2).lower()]}",
     "“did/didn't” dan keyin fe’lning 1-shakli keladi: didn't go."),
]
RU_RULES = [
    (rf"\b([Яя])\s+({_alt(_RU_YA)})\b", lambda m: f"{m.group(1)} {_RU_YA[m.group(2).lower()]}",
     "Fe’l shaxsga qarab tuslanadi: я иду, я читаю (noaniq shakl emas)."),
    (r"\b([Яя])\s+есть\s+", lambda m: f"{m.group(1)} ", "Hozirgi zamonda “есть” odatda tushib qoladi: «Я студент»."),
    (rf"\b(Он|он|Она|она)\s+({_alt(_RU_ON)})\b", lambda m: f"{m.group(1)} {_RU_ON[m.group(2).lower()]}",
     "3-shaxs birlikda: он идёт, она читает."),
]
FOLLOW_UP = {
    "en": ["What did you do yesterday?", "What is your favourite subject and why?", "Tell me about your family.",
           "What are your plans for the weekend?", "Describe your hometown in three sentences.", "What do you want to be in the future?"],
    "ru": ["Что вы делали вчера?", "Какой ваш любимый предмет и почему?", "Расскажите о своей семье.",
           "Какие у вас планы на выходные?", "Опишите ваш родной город.", "Кем вы хотите стать в будущем?"],
}


def mock_language_tutor(text: str, language: str, turn: int) -> str:
    lang = language if language in FOLLOW_UP else "en"
    rules = RU_RULES if lang == "ru" else EN_RULES
    fixed, notes = text.strip(), []
    for pattern, repl, note in rules:
        new = re.sub(pattern, repl, fixed)
        if new != fixed:
            fixed = new
            notes.append(note)
    if fixed and fixed[0].islower():
        fixed = fixed[0].upper() + fixed[1:]
    if fixed and fixed[-1] not in ".!?":
        fixed += "?" if re.match(r"(?i)^(what|where|why|how|do|does|is|are|can|когда|что|где|почему|как)\b", fixed) else "."
    question = FOLLOW_UP[lang][turn // 2 % len(FOLLOW_UP[lang])]
    praise = "Good job!" if lang == "en" else "Хорошо!"
    parts = []
    if notes:
        parts.append(f"✏️ **To‘g‘rilangan variant:** {fixed}")
        parts.append("**Izoh:**\n" + "\n".join(f"- {n}" for n in notes))
    else:
        parts.append(f"✅ {praise} Grammatik xato topilmadi.")
    parts.append(f"💬 {question}")
    parts.append("_(Demo rejim: oddiy qoidalar asosida tekshirildi. To‘liq AI suhbat uchun OpenAI yoki Gemini kalitini ulang.)_")
    return "\n\n".join(parts)
