-- Meu acompanhamento: tabela única de registros, um por item (refeições do dia, doses, medições, treinos...).
-- Rode este arquivo inteiro no Supabase: SQL Editor → New query → colar → Run.

create table if not exists public.registros (
  user_id    uuid        not null default auth.uid() references auth.users (id) on delete cascade,
  colecao    text        not null,  -- bio, doses, treinos, dias, config, compras
  id         text        not null,
  dados      jsonb       not null default '{}'::jsonb,
  atualizado timestamptz not null default now(),
  primary key (user_id, colecao, id)
);

-- Cada pessoa só enxerga e altera os próprios registros.
alter table public.registros enable row level security;

drop policy if exists "ler os próprios" on public.registros;
drop policy if exists "criar os próprios" on public.registros;
drop policy if exists "alterar os próprios" on public.registros;
drop policy if exists "apagar os próprios" on public.registros;

create policy "ler os próprios" on public.registros
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "criar os próprios" on public.registros
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "alterar os próprios" on public.registros
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "apagar os próprios" on public.registros
  for delete to authenticated using ((select auth.uid()) = user_id);

revoke all on public.registros from anon;
grant select, insert, update, delete on public.registros to authenticated;
