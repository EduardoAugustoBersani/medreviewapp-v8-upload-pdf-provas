-- Execute este SQL no Supabase SQL Editor para ativar upload de PDFs

create table if not exists public.prova_pdfs (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  nome text not null,
  local_residencia text not null,
  arquivo_nome text not null,
  arquivo_path text not null,
  status text default 'enviado',
  observacoes text,
  created_at timestamp with time zone default now()
);

alter table public.prova_pdfs enable row level security;

drop policy if exists "Usuários veem seus PDFs de prova" on public.prova_pdfs;
drop policy if exists "Usuários criam seus PDFs de prova" on public.prova_pdfs;
drop policy if exists "Usuários editam seus PDFs de prova" on public.prova_pdfs;
drop policy if exists "Usuários apagam seus PDFs de prova" on public.prova_pdfs;

create policy "Usuários veem seus PDFs de prova"
on public.prova_pdfs for select
using (auth.uid() = user_id);

create policy "Usuários criam seus PDFs de prova"
on public.prova_pdfs for insert
with check (auth.uid() = user_id);

create policy "Usuários editam seus PDFs de prova"
on public.prova_pdfs for update
using (auth.uid() = user_id);

create policy "Usuários apagam seus PDFs de prova"
on public.prova_pdfs for delete
using (auth.uid() = user_id);

-- IMPORTANTE:
-- Crie manualmente no Supabase Storage um bucket chamado:
-- provas-pdf
--
-- Recomendação:
-- Bucket privado.
-- O app salva arquivos no caminho user_id/nome-do-arquivo.pdf
