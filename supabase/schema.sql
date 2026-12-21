-- Esquema de la base de datos de DYCAM (Supabase / Postgres)

create table public.products (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  price numeric(10,2) not null check (price >= 0),
  descr text not null default '',
  code text not null unique,
  img_path text,
  updated_at timestamptz not null default now(),
  updated_by text
);

create table public.sales (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  items jsonb not null,
  total numeric(10,2) not null,
  seller text
);
create index sales_created_at_idx on public.sales (created_at desc);

create table public.settings (
  key text primary key,
  value jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.products enable row level security;
alter table public.sales enable row level security;
alter table public.settings enable row level security;

-- Acceso abierto: la app no tiene inicio de sesión, cualquiera con la dirección puede usarla.
create policy "acceso abierto products" on public.products for all to anon, authenticated using (true) with check (true);
create policy "acceso abierto sales" on public.sales for all to anon, authenticated using (true) with check (true);
create policy "acceso abierto settings" on public.settings for all to anon, authenticated using (true) with check (true);

create or replace function public.touch_product() returns trigger
language plpgsql set search_path = public as $$
begin
  new.updated_at = now();
  new.updated_by = coalesce(auth.jwt() ->> 'email', new.updated_by);
  return new;
end $$;
create trigger products_touch before insert or update on public.products
for each row execute function public.touch_product();

insert into storage.buckets (id, name, public) values ('fotos', 'fotos', true) on conflict (id) do nothing;
create policy "acceso abierto fotos" on storage.objects for all to anon, authenticated
using (bucket_id = 'fotos') with check (bucket_id = 'fotos');

alter publication supabase_realtime add table public.products, public.sales, public.settings;
