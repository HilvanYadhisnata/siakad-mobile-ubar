import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';

/// Kerangka dashboard; menu tiap peran (PRD bagian 2.5 poin d) dibuat di modul masing-masing.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key, required this.role});
  final String role;

  static const _menu = {
    'admin': ['Data Mahasiswa', 'Data Dosen', 'Mata Kuliah', 'Kelas Perkuliahan', 'Jadwal Perkuliahan', 'Data KRS', 'Laporan Akademik'],
    'dosen': ['Profil', 'Jadwal Mengajar', 'Daftar Mahasiswa', 'Input Nilai', 'Ubah Nilai', 'Rekap Nilai'],
    'mahasiswa': ['Profil', 'Mata Kuliah', 'Pengisian KRS', 'KRS Saya', 'Jadwal', 'Nilai', 'Transkrip'],
  };

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text('Dashboard ${role[0].toUpperCase()}${role.substring(1)}'),
        actions: [
          IconButton(tooltip: 'Logout', icon: const Icon(Icons.logout), onPressed: auth.logout),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text('Halo, ${auth.user?.nama ?? ''}', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          for (final m in _menu[role]!)
            Card(
              child: ListTile(
                title: Text(m),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => ScaffoldMessenger.of(context)
                    .showSnackBar(SnackBar(content: Text('$m belum dibuat'))),
              ),
            ),
        ],
      ),
    );
  }
}
