import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/supabase/supabase_config.dart';
import '../models/pengguna.dart';

class AuthRepository {
  AuthRepository(this._db);
  final SupabaseClient _db;

  Future<Pengguna> login(String username, String password) async {
    final res = await _db.auth.signInWithPassword(
      email: SupabaseConfig.emailFor(username),
      password: password,
    );
    return _profil(res.user!.id);
  }

  /// Pengguna dari sesi tersimpan, atau null jika belum login.
  Future<Pengguna?> current() async {
    final user = _db.auth.currentUser;
    return user == null ? null : _profil(user.id);
  }

  Future<void> logout() => _db.auth.signOut();

  Future<Pengguna> _profil(String id) async {
    final row = await _db.from('profiles').select('id, username, nama, role').eq('id', id).single();
    return Pengguna.fromMap(row);
  }
}
