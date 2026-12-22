---
name: init
description: Instala o Claude Code Game Studios (agentes, skills, hooks, regras, suporte a Roblox) na pasta atual, sem sobrescrever nada. Use quando o usuário quiser começar um jogo com o studio em qualquer pasta.
disable-model-invocation: true
allowed-tools: Bash(cp -rn *), Bash(ls *), Bash(pwd)
---

# Instalar o Game Studios na pasta atual

1. Rode `pwd` e mostre a pasta ao usuário. Se for a pasta pessoal (home), Desktop, Documents ou Downloads em si, pare e peça uma pasta própria do jogo.
2. Diga em uma frase que vai copiar o studio para esta pasta sem sobrescrever arquivos existentes (`.claude/`, `CLAUDE.md`, `project.yaml`, `design/`, `production/`, `docs/`, `src/`), e peça confirmação antes de copiar.
3. Com o sim, rode: `cp -rn "${CLAUDE_PLUGIN_ROOT}/payload/." .`
4. Se já existia um `CLAUDE.md` na pasta, avise que o do studio foi pulado e que o usuário pode mesclar manualmente com `${CLAUDE_PLUGIN_ROOT}/payload/CLAUDE.md`.
5. Diga para reiniciar a sessão nesta pasta (as skills e os hooks só carregam ao abrir) e depois usar `/start`, ou `/setup-engine roblox` com o Roblox Studio aberto.
