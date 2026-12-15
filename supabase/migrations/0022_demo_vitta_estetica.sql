-- ==============================================================================
-- DEMO P4D - VITTA ESTÉTICA (EMPRESA FICTÍCIA PARA DEMONSTRAÇÃO)
-- Todos os nomes, telefones e e-mails abaixo são inventados.
-- ==============================================================================

-- 1. EMPRESA
INSERT INTO public.tenants (id, name, slug, segment, status, plan, monthly_fee, owner_name, owner_email, owner_phone, address, settings)
VALUES (
  'aaaaaaaa-0000-4000-8000-000000000001', 'Vitta Estética', 'vitta-estetica', 'estetica', 'ativo', 'Pro', 250.00,
  'Juliana Rocha', 'demo@p4dmidia.com.br', '+5527999990000', 'Rua das Palmeiras, 120 - Centro, Vitória/ES',
  '{"allow_signal_booking": false, "signal_amount": 0.0, "primary_color": "#0EA5A4", "reminder_hours_before": [24, 2]}'::jsonb
) ON CONFLICT (id) DO NOTHING;

-- 2. PROFISSIONAIS
INSERT INTO public.professionals (id, tenant_id, name, role, phone, email, color_class, is_active) VALUES
  ('aaaaaaaa-0000-4000-8000-000000000101', 'aaaaaaaa-0000-4000-8000-000000000001', 'Juliana Rocha',  'Esteticista e proprietária', '+5527999990001', 'juliana@vitta-demo.com.br', 'bg-teal-500',  true),
  ('aaaaaaaa-0000-4000-8000-000000000102', 'aaaaaaaa-0000-4000-8000-000000000001', 'Patrícia Lima',  'Designer de sobrancelhas',   '+5527999990002', 'patricia@vitta-demo.com.br', 'bg-pink-500', true),
  ('aaaaaaaa-0000-4000-8000-000000000103', 'aaaaaaaa-0000-4000-8000-000000000001', 'Renata Souza',   'Massoterapeuta',             '+5527999990003', 'renata@vitta-demo.com.br',  'bg-amber-500', true)
ON CONFLICT (id) DO NOTHING;

-- 3. SERVIÇOS
INSERT INTO public.services (id, tenant_id, name, category, duration_minutes, price, description, is_active) VALUES
  ('aaaaaaaa-0000-4000-8000-000000000201', 'aaaaaaaa-0000-4000-8000-000000000001', 'Limpeza de pele',            'Facial',     60, 160.00, 'Higienização profunda, extração e máscara calmante.', true),
  ('aaaaaaaa-0000-4000-8000-000000000202', 'aaaaaaaa-0000-4000-8000-000000000001', 'Design de sobrancelha',      'Sobrancelha',30,  45.00, 'Design personalizado de acordo com o formato do rosto.', true),
  ('aaaaaaaa-0000-4000-8000-000000000203', 'aaaaaaaa-0000-4000-8000-000000000001', 'Design com henna',           'Sobrancelha',40,  60.00, 'Design de sobrancelha com aplicação de henna.', true),
  ('aaaaaaaa-0000-4000-8000-000000000204', 'aaaaaaaa-0000-4000-8000-000000000001', 'Massagem relaxante',         'Corporal',   60, 130.00, 'Massagem com óleos aromáticos para aliviar tensões.', true),
  ('aaaaaaaa-0000-4000-8000-000000000205', 'aaaaaaaa-0000-4000-8000-000000000001', 'Drenagem linfática',         'Corporal',   50, 120.00, 'Técnica manual para reduzir inchaço e retenção de líquido.', true),
  ('aaaaaaaa-0000-4000-8000-000000000206', 'aaaaaaaa-0000-4000-8000-000000000001', 'Depilação a laser - axilas', 'Depilação',  20,  90.00, 'Sessão de depilação a laser na região das axilas.', true),
  ('aaaaaaaa-0000-4000-8000-000000000207', 'aaaaaaaa-0000-4000-8000-000000000001', 'Peeling químico',            'Facial',     45, 220.00, 'Renovação da pele para manchas e textura.', true),
  ('aaaaaaaa-0000-4000-8000-000000000208', 'aaaaaaaa-0000-4000-8000-000000000001', 'Hidratação facial',          'Facial',     40, 110.00, 'Hidratação profunda com ativos para pele seca.', true)
ON CONFLICT (id) DO NOTHING;

-- 4. CLIENTES
INSERT INTO public.clients (id, tenant_id, name, phone, email, status) VALUES
  ('aaaaaaaa-0000-4000-8000-000000000301', 'aaaaaaaa-0000-4000-8000-000000000001', 'Ana Beatriz Costa', '+5527999100001', 'ana.costa@email-demo.com',    'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000302', 'aaaaaaaa-0000-4000-8000-000000000001', 'Camila Ferreira',   '+5527999100002', 'camila.f@email-demo.com',     'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000303', 'aaaaaaaa-0000-4000-8000-000000000001', 'Larissa Mendes',    '+5527999100003', NULL,                          'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000304', 'aaaaaaaa-0000-4000-8000-000000000001', 'Fernanda Alves',    '+5527999100004', 'fernanda.a@email-demo.com',   'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000305', 'aaaaaaaa-0000-4000-8000-000000000001', 'Gabriela Teixeira', '+5527999100005', NULL,                          'Novo'),
  ('aaaaaaaa-0000-4000-8000-000000000306', 'aaaaaaaa-0000-4000-8000-000000000001', 'Letícia Pires',     '+5527999100006', 'leticia.p@email-demo.com',    'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000307', 'aaaaaaaa-0000-4000-8000-000000000001', 'Bruna Carvalho',    '+5527999100007', NULL,                          'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000308', 'aaaaaaaa-0000-4000-8000-000000000001', 'Paula Ribeiro',     '+5527999100008', 'paula.r@email-demo.com',      'Novo'),
  ('aaaaaaaa-0000-4000-8000-000000000309', 'aaaaaaaa-0000-4000-8000-000000000001', 'Isabela Martins',   '+5527999100009', NULL,                          'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000310', 'aaaaaaaa-0000-4000-8000-000000000001', 'Tatiane Gomes',     '+5527999100010', 'tatiane.g@email-demo.com',    'Sem retorno (+30d)'),
  ('aaaaaaaa-0000-4000-8000-000000000311', 'aaaaaaaa-0000-4000-8000-000000000001', 'Carolina Dias',     '+5527999100011', NULL,                          'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000312', 'aaaaaaaa-0000-4000-8000-000000000001', 'Vanessa Moreira',   '+5527999100012', 'vanessa.m@email-demo.com',    'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000313', 'aaaaaaaa-0000-4000-8000-000000000001', 'Priscila Nunes',    '+5527999100013', NULL,                          'Novo'),
  ('aaaaaaaa-0000-4000-8000-000000000314', 'aaaaaaaa-0000-4000-8000-000000000001', 'Aline Barbosa',     '+5527999100014', 'aline.b@email-demo.com',      'Ativo'),
  ('aaaaaaaa-0000-4000-8000-000000000315', 'aaaaaaaa-0000-4000-8000-000000000001', 'Débora Santos',     '+5527999100015', NULL,                          'Sem retorno (+60d)')
ON CONFLICT (id) DO NOTHING;

-- 5. FUNÇÃO QUE (RE)CRIA A AGENDA DA SEMANA ATUAL
-- Rode "SELECT public.demo_atualizar_agenda_vitta();" no SQL Editor sempre que quiser a agenda cheia na semana corrente.
CREATE OR REPLACE FUNCTION public.demo_atualizar_agenda_vitta()
RETURNS void
LANGUAGE plpgsql
SECURITY DEFINER
SET search_path = public
AS $$
DECLARE
  v_tenant UUID := 'aaaaaaaa-0000-4000-8000-000000000001';
  v_monday DATE := date_trunc('week', (now() AT TIME ZONE 'America/Sao_Paulo'))::date;
BEGIN
  DELETE FROM public.appointments WHERE tenant_id = v_tenant;

  INSERT INTO public.appointments (tenant_id, client_id, service_id, professional_id, client_name, client_phone,
                                   service_name, professional_name, scheduled_at, duration_minutes, status, price)
  SELECT v_tenant, c.id, s.id, p.id, c.name, c.phone, s.name, p.name,
         ((v_monday + a.dia) + a.hora) AT TIME ZONE 'America/Sao_Paulo',
         s.duration_minutes,
         CASE WHEN ((v_monday + a.dia) + a.hora) AT TIME ZONE 'America/Sao_Paulo' < now() THEN 'CONCLUIDO'
              WHEN a.dia % 2 = 0 THEN 'CONFIRMADO' ELSE 'AGENDADO' END,
         s.price
  FROM (VALUES
    (0, TIME '09:00', 101, 201, 301), (0, TIME '10:30', 102, 202, 302), (0, TIME '14:00', 103, 204, 303),
    (1, TIME '09:30', 101, 207, 304), (1, TIME '11:00', 102, 203, 305), (1, TIME '15:00', 103, 205, 306),
    (2, TIME '10:00', 101, 208, 307), (2, TIME '13:30', 102, 202, 308), (2, TIME '16:00', 103, 204, 309),
    (3, TIME '09:00', 101, 201, 310), (3, TIME '11:00', 103, 205, 311), (4, TIME '10:00', 102, 206, 312),
    (4, TIME '14:00', 101, 207, 313), (5, TIME '09:00', 103, 204, 314), (5, TIME '10:30', 102, 203, 315)
  ) AS a(dia, hora, prof, serv, cli)
  JOIN public.professionals p ON p.id = ('aaaaaaaa-0000-4000-8000-000000000' || a.prof)::uuid
  JOIN public.services      s ON s.id = ('aaaaaaaa-0000-4000-8000-000000000' || a.serv)::uuid
  JOIN public.clients       c ON c.id = ('aaaaaaaa-0000-4000-8000-000000000' || a.cli)::uuid;
END;
$$;

REVOKE ALL ON FUNCTION public.demo_atualizar_agenda_vitta() FROM PUBLIC, anon, authenticated;

SELECT public.demo_atualizar_agenda_vitta();
