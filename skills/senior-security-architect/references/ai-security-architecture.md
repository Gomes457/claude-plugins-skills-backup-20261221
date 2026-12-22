# AI Security Architecture (Mode 6)

## Padrão recomendado: AI Gateway

```
Usuário
   ↓
Backend
   ↓
AI Gateway
   ↓
LLM (OpenAI / Claude / outro)
```

O AI Gateway é uma camada própria (pode ser um módulo no backend, não precisa ser um serviço separado no início) que centraliza:
- **Filtros** — sanitização de input antes de montar o prompt, separação clara entre instrução do sistema e dado do usuário/terceiro.
- **Validação** — schema esperado da resposta do modelo, principalmente se a resposta aciona alguma ação automática.
- **Limites** — rate limit e budget de tokens por usuário, timeout, tamanho máximo de contexto.
- **Logs seguros** — registrar metadados (user_id, timestamp, modelo usado, contagem de tokens) sem logar o conteúdo sensível em claro por padrão.

Nunca deixar o frontend chamar a API do LLM diretamente — isso exporia a API key do provedor e removeria toda a camada de controle.

## Prompt Injection
**Pergunta arquitetural:** o usuário pode manipular as instruções que o modelo recebe?
- Direto: usuário digita instrução manipuladora no que deveria ser só um dado (ex: campo de busca, mensagem de chat).
- Indireto: conteúdo gerado por outro usuário ou por uma API externa entra no contexto do modelo carregando instrução escondida.
- Mitigação arquitetural: roles separados na API do modelo (system vs user vs tool), nunca concatenar dado de terceiro dentro do system prompt; tratar toda saída do modelo como não-confiável antes de qualquer ação automatizada.

## Data Leakage
**Pergunta arquitetural:** dados privados chegam ao modelo, e o que acontece com eles depois?
- Mapear exatamente quais campos do usuário entram no prompt.
- Se o provedor de LLM é terceiro, isso é dado saindo da sua infraestrutura — checar política de retenção/treinamento do provedor e cobrir isso na política de privacidade.
- Cache de prompt/resposta precisa ser isolado por usuário — nunca compartilhado entre usuários diferentes sem escopo explícito.

## Context Security
**Pergunta arquitetural:** quanto dado é enviado, e é o mínimo necessário?
- Minimização: mandar só os campos relevantes pra tarefa (ex: top 10 artistas, não o histórico de escuta completo dos últimos 5 anos, se a feature não precisa disso).
- RAG/embeddings, se usados: a busca vetorial respeita isolamento por usuário? Um embedding de um usuário pode ser recuperado na busca de outro?

## Tool Security
**Pergunta arquitetural:** a IA pode executar ações perigosas, e quem reautoriza isso?
- Toda tool/function-call exposta ao modelo é revalidada no backend com a mesma autorização de uma request normal do usuário — o modelo "decidir" chamar uma tool não é permissão suficiente.
- Ferramentas com efeito colateral (escrever, deletar, gastar créditos, enviar notificação) merecem escopo mais restrito e talvez confirmação extra, comparado a ferramentas read-only.
- Nunca expor ao modelo uma ferramenta genérica demais (SQL arbitrário, HTTP request arbitrário) — isso combina prompt injection com RCE/SSRF de fato.

## Memory Security
**Pergunta arquitetural:** memórias/histórico de conversa armazenam dado sensível, por quanto tempo, e quem pode ler?
- Se o sistema guarda memória entre sessões (ex: preferências aprendidas), tratar essa store com a mesma seriedade que qualquer outro dado de usuário — isolamento por `user_id`, expiração/retenção definida, direito de exclusão (relevante para privacidade/LGPD).
- Memória nunca deve acumular secrets/tokens por acidente (ex: um erro de contexto que grava um token na "memória" do usuário).

## Aplicado ao Spotify Pro

Features de IA prováveis: recomendações personalizadas, resumo/análise do perfil musical, compatibilidade musical entre amigos.
- Compatibilidade musical é um caso interessante: o modelo processa dados de **dois usuários** ao mesmo tempo — garantir que a resposta não vaza detalhes do histórico de um pro outro além do que ambos consentiram compartilhar.
- Análise musical pode usar dados extensos do Spotify (histórico, top tracks) — aplicar minimização mesmo assim; não é porque o dado está disponível via API que ele precisa ir inteiro pro prompt.
