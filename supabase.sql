-- 圣诞树留言墙：Supabase 建表脚本
-- 用法：Supabase 控制台 → SQL Editor → New query → 粘贴整段 → Run

create table if not exists public.notes (
  id    text primary key,
  text  text not null,
  name  text,
  row   int4 not null,
  slot  int4 not null,
  ts    int8 not null
);

-- 开启行级安全
alter table public.notes enable row level security;

-- 任何人（匿名访客）都可以读
drop policy if exists "anyone can read" on public.notes;
create policy "anyone can read"
  on public.notes for select
  using (true);

-- 任何人（匿名访客）都可以插入，但不能改、不能删
drop policy if exists "anyone can write" on public.notes;
create policy "anyone can write"
  on public.notes for insert
  with check (
    length(text) between 1 and 60
    and length(coalesce(name, '')) <= 12
  );
