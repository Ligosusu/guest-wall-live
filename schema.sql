-- Guest Wall Live — Supabase schema (run in SQL Editor)
create table if not exists public.guest_wall_feedback (
  id uuid primary key default gen_random_uuid(),
  ten_khach text not null,
  phong text,
  so_sao int not null check (so_sao between 1 and 5),
  noi_dung text not null,
  da_xu_ly boolean not null default false,
  created_at timestamptz not null default now()
);

alter table public.guest_wall_feedback enable row level security;

create policy "gwl public read"   on public.guest_wall_feedback for select to anon, authenticated using (true);
create policy "gwl public insert" on public.guest_wall_feedback for insert to anon, authenticated with check (true);
create policy "gwl public update" on public.guest_wall_feedback for update to anon, authenticated using (true) with check (true);

-- Instant reception wall:
alter publication supabase_realtime add table public.guest_wall_feedback;
