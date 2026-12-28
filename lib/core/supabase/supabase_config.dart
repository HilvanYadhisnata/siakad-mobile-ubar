/// Nilai diisi saat build: flutter run --dart-define-from-file=env.json
class SupabaseConfig {
  static const url = String.fromEnvironment('SUPABASE_URL');
  static const publishableKey = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
  static bool get isSet => url.isNotEmpty && publishableKey.isNotEmpty;

  /// Username (NIM/NIDN/admin) diubah ke email karena Supabase Auth login memakai email.
  static String emailFor(String username) => '${username.trim().toLowerCase()}@siakad.app';
}
