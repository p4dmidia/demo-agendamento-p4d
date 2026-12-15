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

## Etapa 3 — Teste no Navegador (`localhost`) (Em andamento)
- [ ] Rodar `npm install` e `npm run dev`.
- [ ] Entrar com `demo@p4dmidia.com.br` e conferir: agenda da semana cheia (15 agendamentos), 3 profissionais, 8 serviços e 15 clientes.
- [ ] Abrir página pública `/agendar/vitta-estetica` em modo celular e concluir um agendamento do começo ao fim (validando gravação no banco).
- [ ] Conferir se nenhuma tela exibe `"Bella Vita"`, `"Mariane"` ou `"Serviços Agenda"`.
- [ ] Garantir que as telas de WhatsApp (Z-API) e Agente IA exibam mensagem amigável (sem erros quebrados) na falta das integrações.

## Etapa 4 — Publicação na Cloudflare Pages
- [ ] Garantir redirecionamento SPA (`_redirects`) para não dar erro 404 ao recarregar rotas internas (F5).
- [ ] Publicar na Cloudflare Pages (conta `agenciap4d@gmail.com`) com build `npm run build`, saída `dist` e variáveis `VITE_` do `.env` novo.
- [ ] Conectar e validar o domínio `demo-agenda.p4dmidia.com.br` com HTTPS.
- [ ] Testar o link publicado no computador e no celular e entregar lista final de alterações.
