Este projeto é uma cópia de DEMONSTRAÇÃO do Serviços Agenda. Antes de começar, leia o arquivo AGENTS.md (regras do projeto, valem para tudo) e o arquivo "LEIA-ME DEMO.md".
Trabalhe em etapas (1 a 4 abaixo), seguindo a "Entrega de cada etapa" do AGENTS.md e esperando o meu OK entre uma etapa e outra.
Regras: não use nenhuma chave, banco ou projeto Supabase do Serviços Agenda original. Tudo aqui é novo e separado.

1. Banco de dados
   - Me ajude a criar um projeto NOVO no Supabase chamado "demo-agendamento-p4d" (eu faço o login e crio pelo painel se precisar; me diga o passo a passo).
   - Rode todas as migrações da pasta supabase/migrations na ordem, do 0001 ao 0022 (pode usar a Supabase CLI com "supabase link" e "supabase db push", ou o SQL Editor).
   - No Authentication do Supabase, crie o usuário demo@p4dmidia.com.br com uma senha que eu vou te passar, e já confirmado.
   - Crie o arquivo .env com VITE_SUPABASE_URL e VITE_SUPABASE_ANON_KEY do projeto novo (nunca a service role key).

2. Marca da plataforma
   - Troque o nome "Serviços Agenda" por "Agenda Online" em todo o sistema (telas, título da página, e-mails e textos).
   - Não mude a lógica do sistema, só os textos.
   - Deixe a cor principal da Vitta Estética (#0EA5A4) aparecendo nas telas da empresa.

3. Teste no navegador (localhost)
   - npm install e npm run dev.
   - Entre com demo@p4dmidia.com.br e confira: agenda da semana cheia, 3 profissionais, 8 serviços e 15 clientes.
   - Abra a página pública de agendamento da Vitta Estética (slug vitta-estetica) no celular e marque um horário do começo ao fim.
   - Confira se nenhuma tela mostra "Bella Vita", "Mariane" ou "Serviços Agenda".
   - As funções de WhatsApp (Z-API) e de IA não precisam funcionar na demonstração. Se alguma tela der erro por falta delas, esconda o erro com uma mensagem amigável.

4. Publicação
   - Publique na Cloudflare Pages (conta agenciap4d@gmail.com), com as variáveis do .env novo.
   - Ligue o domínio demo-agenda.p4dmidia.com.br.
   - Me mande o link final e a lista do que foi alterado.
