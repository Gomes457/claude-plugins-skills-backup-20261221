"""Trata a narração antes de medir os tempos da legenda: nivela o volume frase a frase, deixa a primeira frase
(o gancho) mais alta que o resto, encurta as pausas, tira o silêncio do começo e acelera a fala sem mudar o tom.

Uso: python tratar_voz.py <entrada.mp3|wav> <saida.wav> [--palavras N | --velocidade K] [--pausa 0.3] [--gancho 3]
  --palavras N    número de palavras da narração, contadas no texto (não chute): a velocidade só sobe se, depois de cortar
                  as pausas, a fala ficar abaixo de ~2,6 palavras por segundo, e no máximo até 1,15x
  --velocidade K  ou fixe a velocidade (1.0 a 1.15)
  --pausa S       pausa máxima entre frases, em segundos, antes de acelerar (padrão 0.3)
  --gancho DB     quantos dB a primeira frase fica acima das outras (padrão 3; nos virais medidos, 3 a 5)
  --teste         roda a checagem interna e sai

Imprime os trechos de fala da saída (para `sentences`) e os pares [tempo antigo, tempo novo], que servem para
reaproveitar um episódio que já estava montado com a narração sem tratamento. Precisa do ffmpeg no PATH.
"""
import argparse, array, math, statistics, subprocess, sys, tempfile, wave
from pathlib import Path

SR = 44100
WIN = SR // 100  # 10 ms
PAD = int(SR * 0.03)  # ar mantido antes e depois de cada frase, para não comer consoante
# Virais medidos: 2,0 a 2,5 palavras por segundo no vídeo inteiro, com rajadas de 2,5 a 3,5 dentro das frases.
# A 3,3 a narração soou corrida (versão B do EP 1); o que arrasta uma voz a 2,4 são as pausas, não a velocidade.
ALVO_PPS = 2.6
MAX_VEL = 1.15


def db(x):
    return 10 * math.log10(max(1e-12, sum(v * v for v in x) / max(1, len(x))) / 32768.0**2)


def trechos_de_fala(a, piso_db=-35.0, min_sil=0.18):
    """[(início, fim)] em amostras: trechos acima do piso separados por silêncio de min_sil s ou mais."""
    alto = [db(a[i:i + WIN]) > piso_db for i in range(0, len(a), WIN)]
    precisa = int(min_sil * 100)
    segs, ini, quieto = [], None, 0
    for i, l in enumerate(alto):
        if l:
            ini, quieto = (i if ini is None else ini), 0
        elif ini is not None:
            quieto += 1
            if quieto >= precisa:
                segs.append((ini * WIN, (i - quieto + 1) * WIN))
                ini = None
    if ini is not None:
        segs.append((ini * WIN, len(a)))
    return segs


def tratar(a, pausa, gancho_db=3.0):
    """Devolve (amostras tratadas, [(início antigo, fim antigo, início novo, fim novo)] em segundos)."""
    segs = trechos_de_fala(a)
    if not segs:
        sys.exit("não achei fala no arquivo")
    alvo = statistics.median(db(a[s:e]) for s, e in segs)
    out, mapa = array.array("h"), []
    for i, (s, e) in enumerate(segs):
        # todas as frases no mesmo volume, menos a primeira: o gancho entra mais forte que o resto.
        # As outras descem em vez de a primeira subir, porque subir esbarra no limite de pico.
        ganho_db = max(-6.0, min(6.0, alvo - db(a[s:e]))) - (0.0 if i == 0 else gancho_db)
        pico = max(abs(v) for v in a[s:e]) or 1
        ganho = min(10 ** (ganho_db / 20), 0.89 * 32767 / pico)  # nunca passa de -1 dBFS
        if i:
            silencio = min((s - segs[i - 1][1]) / SR, pausa)
            out.extend([0] * max(0, int(silencio * SR) - 2 * PAD))
        s0, e0 = max(0, s - PAD), min(len(a), e + PAD)
        novo_ini = (len(out) + (s - s0)) / SR
        out.extend(int(v * ganho) for v in a[s0:e0])
        mapa.append((s / SR, e / SR, novo_ini, novo_ini + (e - s) / SR))
    return out, mapa


def _teste():
    tom = lambda dur, amp: [int(amp * math.sin(2 * math.pi * 220 * i / SR)) for i in range(int(dur * SR))]
    a = array.array("h", [0] * SR + tom(0.5, 3000) + [0] * SR + tom(0.5, 12000) + [0] * SR)
    niveis = lambda out, mapa: [db(out[int(m[2] * SR):int(m[3] * SR)]) for m in mapa]
    out, mapa = tratar(a, 0.3, 0.0)
    assert len(mapa) == 2, mapa
    n = niveis(out, mapa)
    assert abs(n[0] - n[1]) < 1.0, n  # 12 dB de diferença viram menos de 1
    assert mapa[0][2] < 0.05, mapa  # a fala começa no início do arquivo
    assert mapa[1][2] - mapa[0][3] <= 0.31, mapa  # a pausa de 1 s caiu para 0,3
    n = niveis(*tratar(a, 0.3, 3.0))
    assert 2.0 < n[0] - n[1] < 4.0, n  # com gancho de 3 dB, a primeira frase fica ~3 dB acima
    print("teste ok")


if __name__ == "__main__":
    if "--teste" in sys.argv:
        _teste()
        sys.exit()
    p = argparse.ArgumentParser()
    p.add_argument("entrada")
    p.add_argument("saida")
    p.add_argument("--palavras", type=int)
    p.add_argument("--velocidade", type=float)
    p.add_argument("--pausa", type=float, default=0.3)
    p.add_argument("--gancho", type=float, default=3.0)
    args = p.parse_args()

    bruto = subprocess.run(["ffmpeg", "-v", "error", "-i", args.entrada, "-ac", "1", "-ar", str(SR), "-f", "s16le", "-"], capture_output=True, check=True).stdout
    a = array.array("h")
    a.frombytes(bruto)
    out, mapa = tratar(a, args.pausa, args.gancho)

    fala = mapa[-1][3] - mapa[0][2]
    k = args.velocidade or (min(MAX_VEL, max(1.0, ALVO_PPS * fala / args.palavras)) if args.palavras else 1.0)
    k = round(k, 2)
    with tempfile.TemporaryDirectory() as tmp:
        cru = Path(tmp) / "cru.wav"
        with wave.open(str(cru), "wb") as w:
            w.setnchannels(1)
            w.setsampwidth(2)
            w.setframerate(SR)
            w.writeframes(out.tobytes())
        Path(args.saida).parent.mkdir(parents=True, exist_ok=True)
        subprocess.run(["ffmpeg", "-v", "error", "-y", "-i", str(cru), "-af", f"atempo={k}", "-c:a", "pcm_s16le", args.saida], check=True)

    if args.palavras:
        antes = args.palavras / (mapa[-1][1] - mapa[0][0])
        print(f"ritmo: {antes:.2f} -> {args.palavras / (fala / k):.2f} palavras por segundo")
    print(f"velocidade: {k}x · duração: {len(a) / SR:.2f} -> {len(out) / SR / k:.2f} s")
    print("trechos de fala da saída (para sentences):")
    for _, _, s, e in mapa:
        print(f'  [{s / k:.2f}, {e / k:.2f}, ""],')
    print("mapa [tempo antigo, tempo novo]:")
    print("  " + ", ".join(f"[{o:.2f}, {n / k:.2f}]" for m in mapa for o, n in ((m[0], m[2]), (m[1], m[3]))))
