create table shelf (
  user_id uuid primary key default auth.uid(),
  data jsonb not null,
  updated_at timestamptz default now()
);
alter table shelf enable row level security;
create policy "only me" on shelf for all
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
