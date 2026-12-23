-- Execute no SQL Editor de um projeto Supabase seu.
-- Uma cápsula por unidade; conteúdo e datas autenticados e criptografados no servidor.
create table if not exists public.capsules_2027 (
  unit_id text primary key,
  unit_name text not null,
  sealed_token text not null,
  created_at timestamptz not null default now()
);
alter table public.capsules_2027 enable row level security;
revoke all on public.capsules_2027 from anon, authenticated;
grant select, insert, update, delete on public.capsules_2027 to service_role;
-- Não crie políticas públicas. O site usa API server-side.
