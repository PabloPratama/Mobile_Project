import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tester/core/services/local_storage_service.dart';
import 'package:tester/features/mahasiswa/data/models/mahasiswa_model.dart';
import 'package:tester/features/mahasiswa/data/repositories/mahasiswa_repository.dart';

/// ================= REPOSITORY =================
final mahasiswaRepositoryProvider = Provider<MahasiswaRepository>((ref) {
  return MahasiswaRepository();
});

/// ================= LOCAL STORAGE =================
final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});

/// ================= GET SAVED USERS =================
final savedUsersMahasiswaProvider =
    FutureProvider<List<Map<String, String>>>((ref) async {
  final storage = ref.watch(localStorageServiceProvider);
  return storage.getSavedUsers();
});

/// ================= GET CURRENT USER =================
final savedUserMahasiswaProvider =
    FutureProvider<Map<String, String?>>((ref) async {
  final storage = ref.watch(localStorageServiceProvider);

  final userId = await storage.getUserId();
  final username = await storage.getUsername();
  final token = await storage.getToken();

  return {
    'userId': userId,
    'username': username,
    'token': token,
  };
});

/// ================= STATE NOTIFIER =================
class MahasiswaNotifier
    extends StateNotifier<AsyncValue<List<MahasiswaModel>>> {
  final MahasiswaRepository _repository;
  final LocalStorageService _storage;

  MahasiswaNotifier(this._repository, this._storage)
      : super(const AsyncValue.loading()) {
    loadMahasiswaList();
  }

  Future<void> loadMahasiswaList() async {
    try {
      state = const AsyncValue.loading();
      final data = await _repository.getMahasiswaList();
      state = AsyncValue.data(data);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  Future<void> refresh() async {
    await loadMahasiswaList();
  }

  /// ================= LOCAL STORAGE =================

  Future<void> saveSelectedMahasiswa(MahasiswaModel mahasiswa) async {
    await _storage.addUserToSavedList(
      userId: mahasiswa.id.toString(),
      username: mahasiswa.name, // sesuaikan field model
    );
  }

  Future<void> removeSavedUser(String userId) async {
    await _storage.removeSavedUser(userId);
  }

  Future<void> clearSavedUsers() async {
    await _storage.clearSavedUsers();
  }
}

/// ================= NOTIFIER PROVIDER =================
final mahasiswaNotifierProvider = StateNotifierProvider.autoDispose<
    MahasiswaNotifier,
    AsyncValue<List<MahasiswaModel>>>((ref) {
  final repository = ref.watch(mahasiswaRepositoryProvider);
  final storage = ref.watch(localStorageServiceProvider);

  return MahasiswaNotifier(repository, storage);
});