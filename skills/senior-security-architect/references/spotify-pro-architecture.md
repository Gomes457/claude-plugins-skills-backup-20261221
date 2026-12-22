# Spotify Pro — Arquitetura de Referência (Mode 7)

## Fluxo de OAuth canônico

**Nunca:**
```
Frontend
   |
Spotify Token
   |
Database
```

**Sempre:**
```
Frontend
   ↓
Backend
   ↓
Spotify OAuth
   ↓
Token seguro no servidor (criptografado, PostgreSQL + secret manager pra chave)
```

O frontend nunca vê `access_token` nem `refresh_token` do Spotify — só sabe "usuário logado" via sessão própria da aplicação (cookie de sessão ou JWT da própria app, não o token do Spotify).

## Tokens — o que avaliar

- **Armazenamento:** criptografado no Postgres (AES-256-GCM ou equivalente), nunca texto puro.
- **Criptografia:** chave de criptografia fora do banco — secret manager gerenciado pela cloud, não uma env var estática no mesmo servidor.
- **Rotação:** refresh token idealmente rotacionado a cada uso (refresh token rotation), reduzindo a janela de um token roubado ser útil.
- **Expiração:** `access_token` de curta duração (o Spotify já define isso, tipicamente ~1h), renovado automaticamente via refresh token, sem intervenção do usuário.
- **Revogação:** existe um caminho pro usuário desconectar a conta Spotify (revoga localmente E idealmente chama o endpoint de revogação do Spotify), e um caminho pro sistema invalidar tokens em massa se houver suspeita de comprometimento.

## Features sociais — privacidade e abuso

Com "amigos", "compatibilidade musical" e atividade compartilhada, isso vira uma superfície de privacidade real, não só de segurança técnica:

- **Exposição de atividade:** por padrão, o que fica visível pra quem? Recomendação: opt-in explícito para compartilhar atividade em tempo real (o que está ouvindo agora), não opt-out — histórico musical é informação pessoal sensível pra muita gente.
- **Controle de compartilhamento:** o usuário consegue escolher granularmente o que compartilha (ex: compartilhar top artists mas não histórico completo)? Uma tela de privacidade simples e visível é parte do design de segurança, não só UX.
- **Abuso entre usuários:** pedidos de amizade em massa (spam), stalking via atividade em tempo real, uso de "compatibilidade musical" pra inferir informação que o outro usuário não quis compartilhar diretamente (ex: inferir localização/rotina pelos horários de escuta). Mitigação: rate limit em pedidos de amizade, opção de tornar o perfil não-descobrível, delay/agregação em vez de atividade "ao vivo" se isso preocupar.
- **Isolamento de dados entre grupos de amigos:** garantir que dado de compatibilidade calculado entre A e B não vaza pra C só porque C também é amigo de A.

## Checklist rápido — Modo 7

- [ ] Token do Spotify nunca trafega/persiste no frontend
- [ ] Tokens criptografados no banco, chave fora do banco
- [ ] Rotação e expiração de token implementadas
- [ ] Caminho de revogação existe (usuário e sistema)
- [ ] Atividade em tempo real é opt-in, não opt-out
- [ ] Usuário controla granularmente o que compartilha
- [ ] Rate limit em ações sociais (pedidos de amizade, mensagens)
- [ ] Perfil pode ser tornado não-descobrível/privado
- [ ] Dado de compatibilidade entre dois usuários não vaza pra terceiros
