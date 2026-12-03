"""Yuklangan fayllardan matn ajratish (server tomonida)."""
import logging

logger = logging.getLogger(__name__)
MAX_CHARS = 300_000


def extract_text(path: str, ext: str) -> str:
    ext = ext.lower()
    text = ""
    try:
        if ext == ".pdf":
            from pypdf import PdfReader

            reader = PdfReader(path)
            text = "\n".join((page.extract_text() or "") for page in reader.pages)
        elif ext == ".docx":
            import docx

            doc = docx.Document(path)
            text = "\n".join(p.text for p in doc.paragraphs)
        elif ext == ".pptx":
            from pptx import Presentation

            prs = Presentation(path)
            parts = []
            for i, slide in enumerate(prs.slides, start=1):
                parts.append(f"--- Slayd {i} ---")
                for shape in slide.shapes:
                    if getattr(shape, "has_text_frame", False) and shape.has_text_frame:
                        parts.append(shape.text_frame.text)
            text = "\n".join(parts)
        elif ext == ".txt":
            with open(path, "rb") as f:
                text = f.read().decode("utf-8", errors="ignore")
        # .doc va .ppt (eski formatlar) uchun matn ajratilmaydi: fayl saqlanadi, AI uchun matn bo'lmaydi.
    except Exception:  # buzilgan yoki shifrlangan fayl
        logger.exception("Matn ajratishda xatolik: %s", path)
        return ""
    return text.replace("\x00", "").strip()[:MAX_CHARS]
