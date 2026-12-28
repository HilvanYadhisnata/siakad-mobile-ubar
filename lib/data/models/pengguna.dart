/// Class induk semua pengguna (ketentuan UAS bagian 2.5 poin f).
abstract class Pengguna {
  Pengguna({required this.id, required this.username, required this.nama});

  final String id;
  final String username;
  final String nama;

  String get role;

  /// Rute dashboard sesuai peran; dipakai router setelah login.
  String tampilkanMenu() => '/$role';

  factory Pengguna.fromMap(Map<String, dynamic> m) {
    final id = m['id'] as String;
    final username = m['username'] as String;
    final nama = m['nama'] as String;
    switch (m['role']) {
      case 'admin':
        return Admin(id: id, username: username, nama: nama);
      case 'dosen':
        return Dosen(id: id, username: username, nama: nama);
      case 'mahasiswa':
        return Mahasiswa(id: id, username: username, nama: nama);
      default:
        throw ArgumentError('Peran tidak dikenal: ${m['role']}');
    }
  }
}

class Admin extends Pengguna {
  Admin({required super.id, required super.username, required super.nama});
  @override
  String get role => 'admin';
}

class Dosen extends Pengguna {
  Dosen({required super.id, required super.username, required super.nama});
  @override
  String get role => 'dosen';
  String get nidn => username;
}

class Mahasiswa extends Pengguna {
  Mahasiswa({required super.id, required super.username, required super.nama});
  @override
  String get role => 'mahasiswa';
  String get nim => username;
}
