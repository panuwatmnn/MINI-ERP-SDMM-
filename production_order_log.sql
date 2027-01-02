create table if not exists public.production_order_log (
  id bigserial primary key,
  exported_at timestamptz not null default now(),
  month text not null,
  plan_version text,
  po text not null,
  category text,
  sku text not null,
  item_name text,
  monthly_qty numeric,
  bom_rows int,
  exported_by text
);
alter table public.production_order_log enable row level security;
create policy "log_all_auth" on public.production_order_log
  for all to authenticated using (true) with check (true);
