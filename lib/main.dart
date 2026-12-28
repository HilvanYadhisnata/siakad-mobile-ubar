import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'core/router/app_router.dart';
import 'core/supabase/supabase_config.dart';
import 'core/theme/app_theme.dart';
import 'data/repositories/auth_repository.dart';
import 'providers/auth_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (!SupabaseConfig.isSet) {
    runApp(const _ConfigMissingApp());
    return;
  }
  await Supabase.initialize(url: SupabaseConfig.url, publishableKey: SupabaseConfig.publishableKey);
  final auth = AuthProvider(AuthRepository(Supabase.instance.client));
  await auth.restoreSession();
  runApp(SiakadApp(auth: auth));
}

class SiakadApp extends StatefulWidget {
  const SiakadApp({super.key, required this.auth});
  final AuthProvider auth;

  @override
  State<SiakadApp> createState() => _SiakadAppState();
}

class _SiakadAppState extends State<SiakadApp> {
  late final _router = buildRouter(widget.auth);

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider.value(
      value: widget.auth,
      child: MaterialApp.router(
        title: 'SIAKAD UBAR',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        // shortcut: mengikuti mode gelap HP; tombol ganti mode di Profil (FR-26) belum dibuat.
        themeMode: ThemeMode.system,
        routerConfig: _router,
      ),
    );
  }
}

class _ConfigMissingApp extends StatelessWidget {
  const _ConfigMissingApp();

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Konfigurasi Supabase belum diisi.\n\n'
              'Salin env.example.json menjadi env.json, isi SUPABASE_URL dan SUPABASE_PUBLISHABLE_KEY, '
              'lalu jalankan:\nflutter run --dart-define-from-file=env.json',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}
