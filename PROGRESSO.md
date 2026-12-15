# Progresso do Projeto — Demonstração P4D (Agenda Online / Vitta Estética)

## Preparação Inicial
- [x] Leitura das regras (`AGENTS.md` e `LEIA-ME DEMO.md`) e da estrutura do projeto (`src/`, `supabase/migrations/`).
- [x] Inicialização do Git (`git init`) e primeiro commit (`estado inicial`) antes de qualquer alteração.
- [x] Criação deste arquivo `PROGRESSO.md`.

## Etapa 1 — Banco de Dados (Supabase Novo e Isolado) (Concluída e aprovada)
- [x] Projeto novo `demo-agendamento-p4d` conectado (`snihejgfybxbsmqkmgtg`).
- [x] Removidas URLs/chaves antigas de fallback em `src/lib/supabase.ts` e `src/services/zapiWebhookHandler.ts` para isolamento total do projeto original.
- [x] Migrações `0001` a `0022` aplicadas na ordem + migração `0023_demo_grants_and_owner_link.sql` criada e aplicada (permissões PostgREST, plano Pro ativo na Vitta Estética e vínculo `owner`).
- [x] Usuário `demo@p4dmidia.com.br` criado no Authentication (já confirmado) e vinculado como `owner` da Vitta Estética em `public.tenant_members`.
- [x] Arquivo `.env` criado na raiz apenas com `VITE_SUPABASE_URL` e `VITE_SUPABASE_ANON_KEY` (ignorado pelo Git, sem `service_role`/secret key).

## Etapa 2 — Marca da Plataforma e Identidade Visual (Concluída e aprovada)
- [x] Trocado o nome `"Serviços Agenda"` por `"Agenda Online"` em todo o sistema (título da página, metadados, logotipo, splash de carregamento, landing page, contrato, modais, textos, PIX e webhooks).
- [x] Removidas todas as menções residuais a `"Bella Vita"` e `"Mariane"` das telas visíveis.
- [x] Aplicada a cor principal da Vitta Estética (`#0EA5A4`, lida dinamicamente do banco em `settings.primary_color`) nas telas da empresa e no agendamento público sem alterar a lógica do sistema.

## Etapa 3 — Teste no Navegador (`localhost`) (Concluída e aprovada)
- [x] Rodado `npm install` e `npm run dev` (servidor local ativo e validado sem erros de console ou rede).
- [x] Login com `demo@p4dmidia.com.br` validado: agenda da semana cheia (15 agendamentos iniciais distribuídos de segunda a sábado), 3 profissionais (`Juliana Rocha`, `Patrícia Lima`, `Renata Souza`), 8 serviços e 15 clientes.
- [x] Página pública `/agendar/vitta-estetica` aberta em modo celular (`390x844`) e agendamento completo realizado do começo ao fim (voucher `#VI-5674`, confirmado no banco em `public.appointments` para 16/12 às 15:00 com `Patrícia Lima`).
- [x] Conferido em todas as telas visitadas (`/landing`, `/login`, painel interno completo e `/agendar/vitta-estetica`) que nenhuma exibe `"Bella Vita"`, `"Mariane"` ou `"Serviços Agenda"`.
- [x] Ajustadas mensagens amigáveis de demonstração em `src/services/zapiService.ts` e `src/components/WhatsAppView.tsx` para evitar chamadas vazias à Z-API e esconder caixas vermelhas de erro quando WhatsApp/IA não estão configurados.

## Etapa 4 — Publicação na Cloudflare Pages (Em andamento)
- [ ] Garantir redirecionamento SPA (`_redirects`) para não dar erro 404 ao recarregar rotas internas (F5).
- [ ] Publicar na Cloudflare Pages (conta `agenciap4d@gmail.com`) com build `npm run build`, saída `dist` e variáveis `VITE_` do `.env` novo.
- [ ] Conectar e validar o domínio `demo-agenda.p4dmidia.com.br` com HTTPS.
- [ ] Testar o link publicado no computador e no celular e entregar lista final de alterações.
