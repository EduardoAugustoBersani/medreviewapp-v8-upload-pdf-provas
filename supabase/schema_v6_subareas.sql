-- Execute este SQL no Supabase SQL Editor para ativar subáreas/temas nas provas

alter table public.prova_areas
add column if not exists subarea text;

alter table public.prova_areas
add column if not exists tema text;
