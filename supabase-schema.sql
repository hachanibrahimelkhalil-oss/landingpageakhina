create table if not exists public.orders (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null,
  phone text not null,
  wilaya text not null,
  offer text not null,
  pack_bag text,
  pack_wallet text,
  bag_color text,
  wallet_color text,
  delivery_type text,
  delivery_price integer default 0,
  product_price integer default 0,
  total_price integer default 0,
  status text not null default 'new'
);

alter table public.orders enable row level security;

create policy "public can insert orders"
on public.orders for insert to anon, authenticated with check (true);

create policy "authenticated can read orders"
on public.orders for select to authenticated using (true);

create policy "authenticated can update orders"
on public.orders for update to authenticated using (true) with check (true);
