-- Guia Litoral Hits - schema base escalável
create extension if not exists "pgcrypto";

create table if not exists public.cidades (
  id uuid primary key default gen_random_uuid(),
  nome text not null unique,
  created_at timestamptz not null default now()
);

create table if not exists public.categorias (
  id uuid primary key default gen_random_uuid(),
  nome text not null unique,
  created_at timestamptz not null default now()
);

do $$
begin
  if not exists (select 1 from pg_type where typname = 'plano_lojista') then
    create type public.plano_lojista as enum ('basico', 'destaque', 'premium');
  end if;
end $$;

create table if not exists public.lojistas (
  id uuid primary key default gen_random_uuid(),
  nome text not null,
  cidade_id uuid not null references public.cidades(id) on delete restrict,
  categoria_id uuid not null references public.categorias(id) on delete restrict,
  plano public.plano_lojista not null default 'basico',
  destaque boolean not null default false,
  prioridade integer not null default 0,
  endereco text,
  horario text,
  whatsapp text,
  instagram text,
  logo_url text,
  ordem_exibicao integer not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.pontos_turisticos (
  id uuid primary key default gen_random_uuid(),
  nome text not null,
  cidade_id uuid not null references public.cidades(id) on delete cascade,
  descricao text,
  imagem_url text,
  maps_link text,
  ordem_exibicao integer not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.pedidos_musica (
  id uuid primary key default gen_random_uuid(),
  nome text not null,
  cidade text not null,
  musica text not null,
  mensagem text,
  status text not null default 'novo',
  created_at timestamptz not null default now()
);

-- Perfil e role para admins do painel
do $$
begin
  if not exists (select 1 from pg_type where typname = 'user_role') then
    create type public.user_role as enum ('admin', 'editor');
  end if;
end $$;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  role public.user_role not null default 'editor',
  created_at timestamptz not null default now()
);

create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id)
  values (new.id)
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
after insert on auth.users
for each row execute procedure public.handle_new_user();

create or replace function public.is_admin(user_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (
    select 1
    from public.profiles p
    where p.id = user_id
      and p.role = 'admin'
  );
$$;

-- Prioridade para monetização sem refatorar consultas
create or replace view public.lojistas_ordenados as
select *
from public.lojistas
order by
  case plano
    when 'premium' then 3
    when 'destaque' then 2
    else 1
  end desc,
  destaque desc,
  prioridade desc,
  ordem_exibicao asc,
  created_at desc;

-- RLS básico para App e admin
alter table public.cidades enable row level security;
alter table public.categorias enable row level security;
alter table public.lojistas enable row level security;
alter table public.pontos_turisticos enable row level security;
alter table public.pedidos_musica enable row level security;
alter table public.profiles enable row level security;

drop policy if exists "public read cidades" on public.cidades;
create policy "public read cidades" on public.cidades
for select to anon, authenticated using (true);

drop policy if exists "public read categorias" on public.categorias;
create policy "public read categorias" on public.categorias
for select to anon, authenticated using (true);

drop policy if exists "public read lojistas" on public.lojistas;
create policy "public read lojistas" on public.lojistas
for select to anon, authenticated using (true);

drop policy if exists "public read pontos" on public.pontos_turisticos;
create policy "public read pontos" on public.pontos_turisticos
for select to anon, authenticated using (true);

drop policy if exists "public insert pedidos musica" on public.pedidos_musica;
create policy "public insert pedidos musica" on public.pedidos_musica
for insert to anon, authenticated with check (true);

drop policy if exists "admin manage cidades" on public.cidades;
create policy "admin manage cidades" on public.cidades
for all to authenticated
using (public.is_admin(auth.uid()))
with check (public.is_admin(auth.uid()));

drop policy if exists "admin manage categorias" on public.categorias;
create policy "admin manage categorias" on public.categorias
for all to authenticated
using (public.is_admin(auth.uid()))
with check (public.is_admin(auth.uid()));

drop policy if exists "admin manage lojistas" on public.lojistas;
create policy "admin manage lojistas" on public.lojistas
for all to authenticated
using (public.is_admin(auth.uid()))
with check (public.is_admin(auth.uid()));

drop policy if exists "admin manage pontos" on public.pontos_turisticos;
create policy "admin manage pontos" on public.pontos_turisticos
for all to authenticated
using (public.is_admin(auth.uid()))
with check (public.is_admin(auth.uid()));

drop policy if exists "user read own profile" on public.profiles;
create policy "user read own profile" on public.profiles
for select to authenticated
using (id = auth.uid());

drop policy if exists "admin manage profiles" on public.profiles;
create policy "admin manage profiles" on public.profiles
for all to authenticated
using (public.is_admin(auth.uid()))
with check (public.is_admin(auth.uid()));

-- Storage para imagens
insert into storage.buckets (id, name, public)
values ('media', 'media', true)
on conflict (id) do nothing;

drop policy if exists "public read media" on storage.objects;
create policy "public read media" on storage.objects
for select to anon, authenticated
using (bucket_id = 'media');

drop policy if exists "admin upload media" on storage.objects;
create policy "admin upload media" on storage.objects
for insert to authenticated
with check (bucket_id = 'media' and public.is_admin(auth.uid()));

drop policy if exists "admin update media" on storage.objects;
create policy "admin update media" on storage.objects
for update to authenticated
using (bucket_id = 'media' and public.is_admin(auth.uid()))
with check (bucket_id = 'media' and public.is_admin(auth.uid()));

drop policy if exists "admin delete media" on storage.objects;
create policy "admin delete media" on storage.objects
for delete to authenticated
using (bucket_id = 'media' and public.is_admin(auth.uid()));
