import 'package:tester/features/mahasiswa/data/models/mahasiswa_model.dart';

class MahasiswaRepository {
  /// Mendapatkan daftar mahasiswa
  Future<List<MahasiswaModel>> getMahasiswaList() async {
    // Simulasi network delay
    await Future.delayed(const Duration(seconds: 1));

    // Data dummy mahasiswa
    return [
      MahasiswaModel(
        nama: 'Budi Santoso',
        nim: '2201001',
        email: 'budi.santoso@student.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2022',
      ),
      MahasiswaModel(
        nama: 'Siti Aisyah',
        nim: '2201002',
        email: 'siti.aisyah@student.com',
        jurusan: 'Sistem Informasi',
        angkatan: '2022',
      ),
      MahasiswaModel(
        nama: 'Rizky Pratama',
        nim: '2101003',
        email: 'rizky.pratama@student.com',
        jurusan: 'Teknik Informatika',
        angkatan: '2021',
      ),
      MahasiswaModel(
        nama: 'Dewi Lestari',
        nim: '2301004',
        email: 'dewi.lestari@student.com',
        jurusan: 'Manajemen Informatika',
        angkatan: '2023',
      ),
    ];
  }
}