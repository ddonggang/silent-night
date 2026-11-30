-- Silent Night card tree: run this once in Supabase > SQL Editor

create table if not exists public.cards (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  message text not null check (char_length(message) between 1 and 200),
  to_name text not null default '' check (char_length(to_name) <= 40),
  from_name text not null default '' check (char_length(from_name) <= 30),
  color text not null default 'red' check (color in ('red','green','cream','gold'))
);

alter table public.cards enable row level security;

-- Anyone can read every card
create policy "anyone can read cards"
  on public.cards for select
  to anon, authenticated
  using (true);

-- Anyone can hang a new card (no editing or deleting from the website)
create policy "anyone can hang a card"
  on public.cards for insert
  to anon, authenticated
  with check (true);

-- To remove a card: Supabase > Table Editor > cards > select the row > Delete.
