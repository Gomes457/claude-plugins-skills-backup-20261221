# Revisão de segurança do pacote

## Alterações aplicadas nesta cópia

- Removidos arquivos `.pyc` e diretórios `__pycache__`; o pacote fica com os fontes legíveis, sem bytecode de uma máquina/desenvolvimento anterior.
- Criado `.gitignore` na raiz para evitar incluir `.env`, chaves, caches, ambientes virtuais, dependências instaladas e mídia gerada em commits futuros.
- Melhorada a leitura de `ELEVENLABS_API_KEY` no script de exemplo: agora informa claramente quando `.env` não existe, sem imprimir o valor da chave.
- Preservados os fontes e os assets de Remotion; não foram apagados arquivos de referência só por conterem URLs/documentação.

## Comportamentos externos identificados

- `scripts/voiceover.py` e `examples/poco-artesiano/scripts/voiceover.py` enviam texto de narração e configurações de voz para `https://api.elevenlabs.io` quando o usuário escolhe a ElevenLabs. A chave é enviada no cabeçalho `xi-api-key`, como esperado pela API. Não use essa opção sem aceitar esse envio e eventuais custos/limites da conta.
- O script principal também pode usar Edge TTS. Isso exige comunicação com o serviço correspondente.
- Os scripts de áudio chamam `ffmpeg` por `subprocess` usando listas de argumentos, sem `shell=True`. Eles processam arquivos que o usuário indicar.
- O script de stills usa Remotion/Chromium para renderizar frames localmente. A instalação npm pode baixar e executar código de dependências, como ocorre em projetos Node.

## Limitações que permanecem

- Nenhuma instalação npm/Python foi executada durante esta limpeza. A tentativa de resolver dependências npm falhou com `EAI_AGAIN` ao acessar `registry.npmjs.org`; não foi criado `package-lock.json` artificial. Consulte `DEPENDENCY_RESOLUTION.md` e execute `scripts/resolve-dependencies.ps1` em uma máquina com acesso ao registro npm.
- Não foram certificados os pacotes transitivos efetivamente instalados, avisos de CVE atuais, comportamento dinâmico, nem a procedência original de cada arquivo de documentação.
- O projeto usa intervalos de versão (`^`) para algumas dependências. `requirements.txt` fixa as dependências Python diretas, mas ainda não fixa a árvore transitiva com hashes. Para builds reproduzíveis, gere e revise o lockfile npm num ambiente com rede, depois instale a partir dele.

## Recomendações de uso seguro

1. Mantenha `.env` apenas localmente; nunca envie nem publique esse arquivo.
2. Antes de instalar, revise as dependências e gere `package-lock.json` com uma versão suportada do Node/npm. Confira `npm audit` e a origem dos pacotes; não trate o resultado como garantia absoluta.
3. Instale/teste primeiro em uma VM ou ambiente de usuário sem privilégios administrativos, com cópias dos arquivos de mídia.
4. Use apenas vídeos/áudios próprios ou confiáveis como entrada para FFmpeg. Mantenha FFmpeg, Node.js e Python atualizados.
5. Não execute scripts com permissões de administrador.

## Resultado

A limpeza removeu artefatos compilados desnecessários e melhorou a proteção contra inclusão acidental de segredos. Esta é uma limpeza estática, não uma certificação de ausência de malware.
