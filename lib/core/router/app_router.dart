import 'package:go_router/go_router.dart';

import '../../presentation/auth/login_page.dart';
import '../../presentation/dashboard/dashboard_page.dart';
import '../../providers/auth_provider.dart';

const _roles = ['admin', 'dosen', 'mahasiswa'];

GoRouter buildRouter(AuthProvider auth) => GoRouter(
      initialLocation: '/login',
      refreshListenable: auth,
      redirect: (context, state) {
        final user = auth.user;
        final loc = state.matchedLocation;
        if (user == null) return loc == '/login' ? null : '/login';
        // Sudah login: hanya boleh membuka dashboard perannya sendiri.
        final home = user.tampilkanMenu();
        return loc.startsWith(home) ? null : home;
      },
      routes: [
        GoRoute(path: '/login', builder: (_, _) => const LoginPage()),
        for (final r in _roles) GoRoute(path: '/$r', builder: (_, _) => DashboardPage(role: r)),
      ],
    );
