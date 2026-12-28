-- Akun demo. Buat dulu tiga user di Supabase Dashboard > Authentication > Add user
-- (centang "Auto Confirm User"), password demo123:
--   2455201001@siakad.app, 0401018901@siakad.app, admin@siakad.app
-- Lalu jalankan file ini di SQL Editor.
insert into public.profiles (id, username, nama, role)
select u.id, v.username, v.nama, v.role
from (values
  ('2455201001', 'Rina Putri', 'mahasiswa'),
  ('0401018901', 'Budi Santoso', 'dosen'),
  ('admin', 'Sari BAAK', 'admin')
) as v (username, nama, role)
join auth.users u on u.email = v.username || '@siakad.app'
on conflict (id) do update set username = excluded.username, nama = excluded.nama, role = excluded.role;
