import 'package:tester/features/profile/data/models/profile_model.dart';

class ProfileRepository {
  /// Mendapatkan data profile (single user)
  Future<ProfileModel> getProfile() async {
    // Simulasi network delay
    await Future.delayed(const Duration(seconds: 1));

    // Data dummy profile
    return ProfileModel(
      nama: 'Arga Pradito',
      username: 'Arga.dev',
      email: 'arga.pradito@example.com',
      noHp: '081234567890',
      alamat: 'Malang, Jawa Timur',
      bio: 'Mahasiswa Informatika.',
    );
  }
}