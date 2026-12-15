# Demonstração P4D — Agendamento (Vitta Estética)

Esta pasta é uma CÓPIA do Serviços Agenda feita só para demonstração.
Não tem nenhuma senha, chave ou dado de cliente de verdade. Ela não mexe no projeto original.

A empresa da demonstração é fictícia: **Vitta Estética**, com 3 profissionais,
8 serviços, 15 clientes e 15 agendamentos na semana.

## O que já está pronto

- Código do sistema copiado (sem senhas, sem histórico e sem os dados da cliente).
- Banco de dados em `supabase/migrations`, do 0001 ao 0022, testado do começo ao fim.
- Arquivo `0022_demo_vitta_estetica.sql` com a empresa e os dados fictícios.
- O login da demonstração será **demo@p4dmidia.com.br** (o sistema liga esse e-mail à Vitta Estética sozinho).

## O que falta (o Antigravity faz com o arquivo PROMPT ANTIGRAVITY.md)

1. Criar um projeto novo e gratuito no Supabase só para a demonstração.
2. Rodar as migrações nesse projeto novo.
3. Criar o usuário demo@p4dmidia.com.br.
4. Trocar o nome "Serviços Agenda" da plataforma por um nome neutro.
5. Testar e publicar na Cloudflare em demo-agenda.p4dmidia.com.br.

## Para deixar a agenda cheia de novo

A agenda é criada na semana em que você roda o banco. Na semana seguinte, ela fica vazia.
Para encher de novo, abra o Supabase › SQL Editor e rode:

    SELECT public.demo_atualizar_agenda_vitta();

Faça isso antes de cada call ou antes de gravar vídeo.
