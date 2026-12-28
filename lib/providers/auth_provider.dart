import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/models/pengguna.dart';
import '../data/repositories/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  AuthProvider(this._repo);
  final AuthRepository _repo;

  Pengguna? user;
  bool loading = false;
  String? error;

  Future<void> restoreSession() async {
    try {
      user = await _repo.current();
    } catch (_) {
      user = null; // sesi rusak/kedaluwarsa: kembali ke login
    }
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      user = await _repo.login(username, password);
      return true;
    } on AuthException {
      error = 'Username atau password salah';
    } catch (_) {
      error = 'Tidak dapat terhubung ke server. Coba lagi.';
    } finally {
      loading = false;
      notifyListeners();
    }
    return false;
  }

  Future<void> logout() async {
    await _repo.logout();
    user = null;
    notifyListeners();
  }
}
