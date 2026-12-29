from fastapi import FastAPI, File, HTTPException, UploadFile
from PIL import Image, UnidentifiedImageError
import pytesseract
from io import BytesIO

app = FastAPI(title="NILO OCR Service", version="0.1.0")

@app.get("/health")
def health():
    return {"status": "healthy"}

@app.post("/ocr")
async def extract_text(file: UploadFile = File(...)):
    allowed = {"image/png", "image/jpeg", "image/tiff"}
    if file.content_type not in allowed:
        raise HTTPException(status_code=415, detail="Unsupported image type")

    content = await file.read()
    if len(content) > 10 * 1024 * 1024:
        raise HTTPException(status_code=413, detail="File exceeds 10 MB limit")

    try:
        image = Image.open(BytesIO(content))
        text = pytesseract.image_to_string(image, lang="eng")
    except (UnidentifiedImageError, OSError):
        raise HTTPException(status_code=400, detail="Invalid or unreadable image")

    return {
        "filename": file.filename,
        "content_type": file.content_type,
        "text": text.strip(),
        "character_count": len(text.strip())
    }
