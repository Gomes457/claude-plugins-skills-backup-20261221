"""Gera uma trilha chiptune (8-bit, 125 BPM) e os efeitos sonoros do estilo, sem custo e sem direitos autorais.

Uso: python gerar_audio.py <pasta public do Remotion> [duração da música em s] [semente da série]
Saída: <public>/music.wav e <public>/sfx/{pop,whoosh,carimbo,caixa,notificacao,tada,moeda,tique,impacto}.wav

A semente (um número inteiro, o mesmo em todos os episódios da série) dá a cada série a sua própria trilha,
com duas partes (A A B A). Sem semente sai a trilha original, para as séries que começaram com ela.
"""
import math, random, struct, sys, wave
from pathlib import Path

SR = 22050


def save(path: Path, samples):
    path.parent.mkdir(parents=True, exist_ok=True)
    peak = max(1e-9, max(abs(s) for s in samples))
    k = 0.89 / peak
    with wave.open(str(path), "wb") as w:
        w.setnchannels(1)
        w.setsampwidth(2)
        w.setframerate(SR)
        w.writeframes(b"".join(struct.pack("<h", int(max(-1, min(1, s * k)) * 32767)) for s in samples))


def sq(f, t, duty=0.5):
    return 1.0 if (f * t) % 1.0 < duty else -1.0


def midi(n):
    return 440.0 * 2 ** ((n - 69) / 12)


CHORDS = [[60, 64, 67], [57, 60, 64], [53, 57, 60], [55, 59, 62]]  # C Am F G
MELODY = [72, None, 76, 79, 76, None, 74, 72, 69, None, 72, 76, 74, None, 71, 67]
PROGS = [
    CHORDS,
    [[57, 60, 64], [53, 57, 60], [60, 64, 67], [55, 59, 62]],  # Am F C G
    [[60, 64, 67], [55, 59, 62], [57, 60, 64], [53, 57, 60]],  # C G Am F
    [[53, 57, 60], [55, 59, 62], [60, 64, 67], [57, 60, 64]],  # F G C Am
]


def song(seed):
    """Partes da música, cada uma (acordes de 4 compassos, melodia em colcheias)."""
    if seed is None:
        return [(CHORDS, MELODY)]
    rng = random.Random(seed)

    def part(chords):
        return chords, [None if rng.random() < 0.3 else rng.choice(chords[i // 8]) + 12 for i in range(32)]

    a, b = (part(c) for c in rng.sample(PROGS, 2))
    return [a, a, b, a]


def music(seconds, seed=None):
    rng = random.Random(7)
    bpm = 125
    beat = 60 / bpm
    six = beat / 4
    parts = song(seed)
    n = int(seconds * SR)
    out = [0.0] * n
    for i in range(n):
        t = i / SR
        step = int(t / six)
        bar = int(t / (beat * 4))
        chords, melody = parts[(bar // 4) % len(parts)]
        ch = chords[bar % 4]
        tin = t - step * six
        env = math.exp(-tin * 18)
        v = 0.18 * sq(midi(ch[step % 3] + 12), t, 0.125) * env  # arpeggio
        v += 0.22 * sq(midi(ch[0] - 12), t, 0.5) * (1 if (step % 2 == 0) else 0.6) * math.exp(-tin * 6)  # bass
        m = melody[(step // 2) % len(melody)]
        if m is not None:
            v += 0.16 * sq(midi(m), t, 0.25) * math.exp(-(t % (six * 2)) * 4)  # lead
        if step % 4 == 2:
            v += 0.10 * (rng.random() * 2 - 1) * math.exp(-tin * 60)  # hat
        if step % 8 == 0:
            v += 0.5 * math.sin(2 * math.pi * (110 - 400 * tin) * tin) * math.exp(-tin * 25)  # kick
        out[i] = v
    fade = int(1.0 * SR)
    for i in range(fade):
        out[n - 1 - i] *= i / fade
    return out


def tone(dur, f0, f1=None, kind="sin", decay=8.0, duty=0.5):
    n = int(dur * SR)
    out, ph = [], 0.0
    for i in range(n):
        t = i / SR
        f = f0 if f1 is None else f0 + (f1 - f0) * t / dur
        ph += f / SR
        s = math.sin(2 * math.pi * ph) if kind == "sin" else (1.0 if ph % 1 < duty else -1.0)
        out.append(s * math.exp(-t * decay))
    return out


def noise(dur, shape, seed=1, smooth=0.0):
    rng = random.Random(seed)
    n = int(dur * SR)
    out, prev = [], 0.0
    for i in range(n):
        x = rng.random() * 2 - 1
        prev = prev * smooth + x * (1 - smooth)
        out.append(prev * shape(i / n))
    return out


def mix(*parts):
    n = max(len(p) for p in parts)
    return [sum(p[i] for p in parts if i < len(p)) for i in range(n)]


def sfx():
    return {
        "pop": tone(0.09, 380, 950, decay=30),
        "whoosh": noise(0.38, lambda x: math.sin(math.pi * x) ** 2, smooth=0.92),
        "carimbo": mix(tone(0.18, 95, 55, decay=18), noise(0.05, lambda x: 1 - x, seed=3)),
        "caixa": mix(noise(0.03, lambda x: 1 - x, seed=5), [0.0] * int(0.06 * SR) + tone(0.6, 1320, decay=6), [0.0] * int(0.06 * SR) + tone(0.6, 1760, decay=7)),
        "notificacao": tone(0.12, 880, decay=10) + [0.0] * int(0.03 * SR) + tone(0.22, 1175, decay=9),
        "tada": sum((tone(0.07, midi(n), kind="sq", decay=4, duty=0.25) for n in (72, 76, 79)), []) + tone(0.45, midi(84), kind="sq", decay=5, duty=0.25),
        "moeda": tone(0.07, 988, kind="sq", decay=2, duty=0.5) + tone(0.32, 1319, kind="sq", decay=9, duty=0.5),
        "tique": tone(0.04, 1800, decay=80),
        "impacto": mix(tone(0.32, 140, 40, decay=9), noise(0.12, lambda x: (1 - x) ** 2, seed=9, smooth=0.5)),
    }


if __name__ == "__main__":
    public = Path(sys.argv[1])
    seconds = float(sys.argv[2]) if len(sys.argv) > 2 else 60
    seed = int(sys.argv[3]) if len(sys.argv) > 3 else None
    for name, s in sfx().items():
        save(public / "sfx" / f"{name}.wav", s)
    save(public / "music.wav", music(seconds, seed))
    print("ok", public)
