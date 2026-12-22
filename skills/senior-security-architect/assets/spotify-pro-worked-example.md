# Exemplo resolvido — "Quero criar um app parecido com Spotify usando Spotify OAuth, IA e recursos sociais"

Este é o nível de profundidade/tom esperado ao combinar Modes 1+3+4 numa resposta real.

---

# Security Architect Review

## Resumo Executivo
Ideia viável, mas o desenho ingênuo mais comum (frontend recebendo o token do Spotify direto) seria um erro crítico de arquitetura — vou partir do princípio que isso ainda não foi decidido e recomendar a forma correta desde já. Os pontos de maior risco são: fluxo de token OAuth, isolamento de dados no recurso social, e o novo componente de IA como superfície de prompt injection/vazamento.

## Arquitetura Recomendada
```
Usuário (navegador/app)
   ↓
Frontend (Next.js / React Native) — zona pública, nunca vê tokens de terceiros
   ↓
Backend/API (Node.js + TypeScript) — zona privada, orquestra tudo
   ↓ ↓ ↓
Spotify OAuth (zona externa)     AI Gateway → LLM (zona externa)     PostgreSQL (zona sensível, tokens criptografados)
```

Pontos críticos: (1) o backend é o único que fala com Spotify e com o LLM — o frontend nunca tem credenciais de terceiro; (2) o AI Gateway é uma camada própria dentro do backend, não uma chamada direta e sem controle pro provedor de LLM.

## Problemas Encontrados (assumindo o desenho ingênuo mais comum)

1. **Token do Spotify no frontend.** Se a implementação padrão de "OAuth do lado do cliente" for usada (comum em tutoriais), o `access_token` do Spotify fica em `localStorage` — qualquer XSS na aplicação vira roubo total de conta Spotify vinculada de qualquer usuário afetado.
2. **Feature social sem trust boundary clara entre "amigos".** Se compatibilidade musical for calculada comparando dados brutos entre dois usuários numa query que não isola por relação de amizade confirmada, um usuário pode potencialmente consultar compatibilidade/dados de alguém que não é seu amigo.
3. **IA sem AI Gateway.** Se o frontend ou uma função sem camada de controle chamar a API do LLM direto, isso expõe a API key do provedor e remove qualquer possibilidade de rate limit/log/validação centralizados.

## Riscos
- Problema 1: Crítico — impacto = controle de conta de usuário; probabilidade = alta se o padrão comum de tutorial for seguido sem revisão.
- Problema 2: Alto — impacto = vazamento de dado pessoal (histórico musical) entre usuários não relacionados; probabilidade = média, depende de como a query é escrita.
- Problema 3: Alto — impacto = custo descontrolado + exposição de API key; probabilidade = alta se não houver uma camada intermediária desde o design inicial.

## Recomendações
1. Implementar o fluxo OAuth server-side desde o primeiro commit (ver `references/spotify-pro-architecture.md`) — mais barato corrigir agora do que depois de ter usuários reais conectados.
2. Toda query de compatibilidade/social passa por uma checagem explícita de relação de amizade confirmada antes de qualquer cálculo — nunca confiar em "ambos os IDs existem" como suficiente.
3. Criar o AI Gateway como módulo do backend desde o início (não precisa ser um serviço separado ainda) — já nasce com rate limit por usuário e log estruturado sem dado sensível em claro.

## Próximos Passos
1. Confirmar desenho do fluxo OAuth antes de escrever o primeiro endpoint de auth.
2. Desenhar o schema de "amizade"/relacionamento no Postgres com a checagem de trust boundary já embutida na query, não como camada adicional depois.
3. Rodar Mode 6 (AI Security Architecture) completo assim que a primeira feature de IA for especificada em detalhe.
