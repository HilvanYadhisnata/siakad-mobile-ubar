-- Akun dan peran pengguna. Skema lengkap (PRD bagian 9) menyusul di migrasi berikutnya.
create table public.profiles (
  id uuid primary key references auth.users (id) on delete cascade,
  username text not null unique,
  nama text not null,
  role text not null check (role in ('admin', 'dosen', 'mahasiswa')),
  fcm_token text,
  created_at timestamptz not null default now()
);

-- Peran pengguna yang sedang login; dipakai semua kebijakan RLS.
create or replace function public.auth_role()
returns text
language sql
stable
security definer
set search_path = public
as $$
  select role from public.profiles where id = auth.uid()
$$;

alter table public.profiles enable row level security;

create policy "profil sendiri dapat dibaca" on public.profiles
  for select using (id = auth.uid());

create policy "admin membaca semua profil" on public.profiles
  for select using (public.auth_role() = 'admin');

create policy "admin mengelola profil" on public.profiles
  for all using (public.auth_role() = 'admin') with check (public.auth_role() = 'admin');

-- Hak akses Data API; tetap dibatasi RLS di atas. Ditulis eksplisit agar tidak bergantung
-- pada opsi "Grant API access to new tables automatically" di dashboard.
grant select, insert, update, delete on public.profiles to authenticated;
grant execute on function public.auth_role() to authenticated;
