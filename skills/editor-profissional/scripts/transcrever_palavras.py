# Uso: python transcrever_palavras.py <video_ou_audio> [modelo=medium]
# Grava <arquivo>.palavras.json com frases, palavras (início/fim) e palavras por minuto.
import json, sys, pathlib, subprocess
import numpy as np
from faster_whisper import WhisperModel

src = pathlib.Path(sys.argv[1])
model = WhisperModel(sys.argv[2] if len(sys.argv) > 2 else "medium", device="cpu", compute_type="int8")
# decode via ffmpeg: some PyAV builds reject faster-whisper's open() kwargs
pcm = subprocess.run(["ffmpeg", "-v", "error", "-i", str(src), "-ac", "1", "-ar", "16000", "-f", "s16le", "-"],
                     capture_output=True, check=True).stdout
audio = np.frombuffer(pcm, np.int16).astype(np.float32) / 32768.0
segs, info = model.transcribe(audio, word_timestamps=True, vad_filter=True)

frases, palavras = [], []
for s in segs:
    frases.append({"inicio": round(s.start, 2), "fim": round(s.end, 2), "texto": s.text.strip()})
    palavras += [{"p": w.word.strip(), "inicio": round(w.start, 2), "fim": round(w.end, 2)} for w in s.words]

span = palavras[-1]["fim"] - palavras[0]["inicio"] if palavras else 0
res = {"arquivo": src.name, "idioma": info.language, "frases": frases, "palavras": palavras,
       "n_palavras": len(palavras), "palavras_por_min": round(len(palavras) / span * 60, 1) if span else 0}
out = src.with_suffix(".palavras.json")
out.write_text(json.dumps(res, ensure_ascii=False, indent=1), encoding="utf-8")
print(f"{len(palavras)} palavras, {res['palavras_por_min']} ppm -> {out}")
for f in frases:
    print(f"{f['inicio']:6.2f}-{f['fim']:6.2f}  {f['texto']}")
