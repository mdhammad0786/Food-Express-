create table if not exists public.food_orders (id text primary key, customer_name text not null, phone text, address text not null, items jsonb not null default '[]'::jsonb, total numeric(10,2) not null default 0, status text not null default 'Order placed', restaurant_name text not null default 'Pizza Hut', delivery_name text, created_at timestamptz not null default now(), updated_at timestamptz not null default now());
alter table public.food_orders enable row level security;
drop policy if exists "Demo read orders" on public.food_orders;
drop policy if exists "Demo insert orders" on public.food_orders;
drop policy if exists "Demo update orders" on public.food_orders;
create policy "Demo read orders" on public.food_orders for select to anon, authenticated using (true);
create policy "Demo insert orders" on public.food_orders for insert to anon, authenticated with check (true);
create policy "Demo update orders" on public.food_orders for update to anon, authenticated using (true) with check (true);
-- Open policies are for controlled demo only. Replace with role-based policies before public launch.