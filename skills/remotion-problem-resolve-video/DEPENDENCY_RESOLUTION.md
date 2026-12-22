# Resolução de dependências — estado desta cópia

## JavaScript / Remotion

O projeto Remotion está em `examples/poco-artesiano/`. O `package.json` declara as dependências diretas, mas esta cópia **não inclui um `package-lock.json` real**: a tentativa de resolvê-lo neste ambiente falhou porque o registro npm não pôde ser acessado (`EAI_AGAIN` ao consultar `registry.npmjs.org`). Não foi criado um lockfile incompleto ou inventado, pois isso poderia dar uma falsa sensação de reprodutibilidade.

Em uma máquina com acesso ao registro npm, abra PowerShell na raiz extraída e execute:

```powershell
Set-ExecutionPolicy -Scope Process Bypass
.\scripts\resolve-dependencies.ps1
```

O script gera o lockfile com `--ignore-scripts` (não executa scripts de instalação), valida a árvore e grava `npm-audit-report.json`. A consulta de auditoria pode retornar código diferente de zero se encontrar vulnerabilidades ou se o registro estiver indisponível; leia o relatório em vez de ignorar o aviso. Depois de revisar o lockfile e o relatório, use `npm ci --ignore-scripts` para uma instalação inicial mais controlada. Alguns recursos de pacotes podem exigir etapas de instalação legítimas; não habilite scripts indiscriminadamente.

## Python

`requirements.txt` fixa as versões diretas observadas nos imports dos scripts: NumPy, SciPy, SoundFile e Pillow. `edge-tts` é opcional e só é necessário para a opção de narração Edge TTS. Isso fixa as dependências diretas, mas **não é um lockfile transitivo com hashes**; pip ainda pode resolver dependências indiretas.

## Limitações

- A rede deste ambiente não resolveu `registry.npmjs.org`, então não foi possível obter a árvore transitiva npm real, executar `npm audit` nem testar `npm ci`.
- As versões Python foram conferidas nas páginas oficiais do PyPI, mas não foi possível baixar/instalar/testar os pacotes aqui.
- Não interprete a ausência de avisos nesta cópia como prova de ausência de vulnerabilidades.
