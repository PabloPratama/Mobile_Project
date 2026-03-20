import 'package:tester/features/mahasiswa_aktif/data/models/mahasiswa_aktif_model.dart';

class MahasiswaAktifRepository {
  /// Mendapatkan daftar mahasiswa aktif
  Future<List<MahasiswaAktifModel>> getMahasiswaAktifList() async {
    // Simulasi network delay
    await Future.delayed(const Duration(seconds: 1));

    // Data dummy mahasiswa aktif (semua dianggap aktif)
    return [
      MahasiswaAktifModel(
        nama: 'Ahmad Fauzi',
        nim: '2102001',
        email: 'ahmad.fauzi@student.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2021',
      ),
      MahasiswaAktifModel(
        nama: 'Nabila Putri',
        nim: '2202002',
        email: 'nabila.putri@student.com',
        jurusan: 'Sistem Informasi',
        angkatan: '2022',
      ),
      MahasiswaAktifModel(
        nama: 'Yoga Pratama',
        nim: '2302003',
        email: 'yoga.pratama@student.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2023',
      ),
      MahasiswaAktifModel(
        nama: 'Citra Dewi',
        nim: '2202004',
        email: 'citra.dewi@student.com',
        jurusan: 'Manajemen Informatika',
        angkatan: '2022',
      ),
    ];
  }
}