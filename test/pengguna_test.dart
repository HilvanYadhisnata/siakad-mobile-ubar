import 'package:flutter_test/flutter_test.dart';
import 'package:siakad_mobile_ubar/core/supabase/supabase_config.dart';
import 'package:siakad_mobile_ubar/data/models/pengguna.dart';

void main() {
  test('profil dipetakan ke class turunan sesuai peran', () {
    for (final (role, type) in [('admin', Admin), ('dosen', Dosen), ('mahasiswa', Mahasiswa)]) {
      final p = Pengguna.fromMap({'id': '1', 'username': 'u', 'nama': 'N', 'role': role});
      expect(p.runtimeType, type);
      expect(p.tampilkanMenu(), '/$role');
    }
  });

  test('peran tidak dikenal ditolak', () {
    expect(() => Pengguna.fromMap({'id': '1', 'username': 'u', 'nama': 'N', 'role': 'tamu'}),
        throwsArgumentError);
  });

  test('username diubah ke email login', () {
    expect(SupabaseConfig.emailFor(' 2455201001 '), '2455201001@siakad.app');
  });
}
