-- ==============================================================================
-- MIGRATION 0023: PERMISSÕES POSTGREST DO SCHEMA PUBLIC E VÍNCULO DO USUÁRIO DEMO
-- 1. Garante os GRANTs padrão do Supabase no schema public (protegidos por RLS em todas as tabelas)
-- 2. Ativa assinatura 'pro' permanente na empresa fictícia Vitta Estética (sem expirar trial de 7 dias)
-- 3. Vincula o usuário demo@p4dmidia.com.br como proprietário (owner) da Vitta Estética
-- ==============================================================================

-- 1. Permissões de schema, tabelas e sequências para PostgREST (RLS continua ativo em 100% das tabelas)
GRANT USAGE ON SCHEMA public TO postgres, anon, authenticated, service_role;
GRANT ALL ON ALL TABLES IN SCHEMA public TO postgres, anon, authenticated, service_role;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO postgres, anon, authenticated, service_role;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  GRANT ALL ON TABLES TO postgres, anon, authenticated, service_role;

ALTER DEFAULT PRIVILEGES FOR ROLE postgres IN SCHEMA public
  GRANT ALL ON SEQUENCES TO postgres, anon, authenticated, service_role;

-- Preserva revogações explícitas de funções sensíveis
REVOKE ALL ON FUNCTION public.demo_atualizar_agenda_vitta() FROM PUBLIC, anon, authenticated;
REVOKE EXECUTE ON FUNCTION public.register_new_company(TEXT, TEXT, TEXT, TEXT) FROM anon;

-- 2. Garante assinatura ativa na empresa de demonstração (Vitta Estética)
UPDATE public.tenants
SET subscription_status = 'active',
    current_plan = 'pro'
WHERE id = 'aaaaaaaa-0000-4000-8000-000000000001';

-- 3. Vincula demo@p4dmidia.com.br (se já criado no Auth) em profiles e tenant_members como owner
INSERT INTO public.profiles (id, full_name, phone)
SELECT u.id, 'Juliana Rocha', '+5527999990000'
FROM auth.users u
WHERE lower(u.email) = 'demo@p4dmidia.com.br'
ON CONFLICT (id) DO UPDATE
SET full_name = EXCLUDED.full_name,
    phone = EXCLUDED.phone;

INSERT INTO public.tenant_members (tenant_id, user_id, role, is_active, display_name, email)
SELECT
  'aaaaaaaa-0000-4000-8000-000000000001'::uuid,
  u.id,
  'owner',
  true,
  'Juliana Rocha',
  u.email
FROM auth.users u
WHERE lower(u.email) = 'demo@p4dmidia.com.br'
ON CONFLICT (tenant_id, user_id) DO UPDATE
SET role = 'owner',
    is_active = true,
    display_name = EXCLUDED.display_name,
    email = EXCLUDED.email;
