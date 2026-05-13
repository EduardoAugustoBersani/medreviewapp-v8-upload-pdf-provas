-- Execute este SQL no Supabase SQL Editor para ativar a revisão inteligente de questões

create table if not exists public.questoes_revisao (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  titulo text not null,
  area text not null,
  nivel integer not null default 0,
  status text default 'ativa',
  created_at timestamp with time zone default now()
);

create table if not exists public.revisoes_questoes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  questao_id uuid not null references public.questoes_revisao(id) on delete cascade,
  data_revisao date not null,
  status text default 'pendente',
  intervalo_dias integer not null,
  nivel integer not null default 0,
  created_at timestamp with time zone default now()
);

alter table public.questoes_revisao enable row level security;
alter table public.revisoes_questoes enable row level security;

drop policy if exists "Usuários veem suas questões de revisão" on public.questoes_revisao;
drop policy if exists "Usuários criam suas questões de revisão" on public.questoes_revisao;
drop policy if exists "Usuários editam suas questões de revisão" on public.questoes_revisao;
drop policy if exists "Usuários apagam suas questões de revisão" on public.questoes_revisao;

create policy "Usuários veem suas questões de revisão"
on public.questoes_revisao for select
using (auth.uid() = user_id);

create policy "Usuários criam suas questões de revisão"
on public.questoes_revisao for insert
with check (auth.uid() = user_id);

create policy "Usuários editam suas questões de revisão"
on public.questoes_revisao for update
using (auth.uid() = user_id);

create policy "Usuários apagam suas questões de revisão"
on public.questoes_revisao for delete
using (auth.uid() = user_id);

drop policy if exists "Usuários veem suas revisões de questões" on public.revisoes_questoes;
drop policy if exists "Usuários criam suas revisões de questões" on public.revisoes_questoes;
drop policy if exists "Usuários editam suas revisões de questões" on public.revisoes_questoes;
drop policy if exists "Usuários apagam suas revisões de questões" on public.revisoes_questoes;

create policy "Usuários veem suas revisões de questões"
on public.revisoes_questoes for select
using (auth.uid() = user_id);

create policy "Usuários criam suas revisões de questões"
on public.revisoes_questoes for insert
with check (auth.uid() = user_id);

create policy "Usuários editam suas revisões de questões"
on public.revisoes_questoes for update
using (auth.uid() = user_id);

create policy "Usuários apagam suas revisões de questões"
on public.revisoes_questoes for delete
using (auth.uid() = user_id);
