from django.conf import settings
from django.core.management.base import BaseCommand, CommandError

from learning import ai


class Command(BaseCommand):
    help = "AI provayder (Gemini/OpenAI/Groq) ulanishini tekshiradi: chat va JSON test generatsiyasi."

    def handle(self, *args, **options):
        st = ai.status()
        self.stdout.write(f"AI_PROVIDER={settings.AI_PROVIDER} → ishlatilmoqda: {st['provider']} {st['model']}")
        if st["missing_key"]:
            raise CommandError(f"{settings.AI_PROVIDER.upper()} kaliti .env faylida ko'rsatilmagan — demo rejim ishlayapti.")
        if not st["configured"]:
            raise CommandError("Demo (mock) rejim. .env da AI_PROVIDER (gemini/openai/groq) va mos API kalitni belgilang.")
        try:
            reply = ai.complete("Qisqa javob ber.", [{"role": "user", "content": "Salom! Bir gapda o'zingni tanishtir."}])
            self.stdout.write(self.style.SUCCESS(f"✔ Chat: {reply.strip()[:200]}"))
            qs, used = ai.generate_quiz(
                "Algoritm — masalani yechish uchun chekli va tartiblangan amallar ketma-ketligi. "
                "Binar qidiruv faqat saralangan massivda ishlaydi va murakkabligi O(log n).", 2, "easy",
            )
            if used == "mock":
                raise CommandError("Test generatsiyasi AI orqali ishlamadi (demo generatorga o'tdi). Loglarni tekshiring.")
            self.stdout.write(self.style.SUCCESS(f"✔ Test generatsiyasi: {len(qs)} ta savol — «{qs[0]['text'][:80]}»"))
        except ai.AIError as exc:
            raise CommandError(f"✘ {exc}")
        self.stdout.write(self.style.SUCCESS("AI ulanishi ishlayapti."))
