-- ============================================================
-- Cometa OS · estrutura do banco (Supabase)
-- Rode isto em: Supabase › SQL Editor › New query › Run
-- ============================================================

create table if not exists public.estado (
  id             text primary key,
  dados          jsonb       not null default '{}'::jsonb,
  atualizado_em  timestamptz not null default now(),
  atualizado_por text
);

alter table public.estado enable row level security;

-- só quem estiver logado enxerga e altera
drop policy if exists "logados leem"    on public.estado;
drop policy if exists "logados inserem" on public.estado;
drop policy if exists "logados alteram" on public.estado;

create policy "logados leem"    on public.estado for select to authenticated using (true);
create policy "logados inserem" on public.estado for insert to authenticated with check (true);
create policy "logados alteram" on public.estado for update to authenticated using (true) with check (true);

-- avisa os outros aparelhos quando algo muda (sincronismo ao vivo)
alter publication supabase_realtime add table public.estado;
