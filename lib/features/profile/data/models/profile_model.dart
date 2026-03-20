class ProfileModel {
  final String nama;
  final String username;
  final String email;
  final String noHp;
  final String alamat;
  final String bio;

  ProfileModel({
    required this.nama,
    required this.username,
    required this.email,
    required this.noHp,
    required this.alamat,
    required this.bio,
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) {
    return ProfileModel(
      nama: json['nama'] ?? '',
      username: json['username'] ?? '',
      email: json['email'] ?? '',
      noHp: json['no_hp'] ?? '',
      alamat: json['alamat'] ?? '',
      bio: json['bio'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nama': nama,
      'username': username,
      'email': email,
      'no_hp': noHp,
      'alamat': alamat,
      'bio': bio,
    };
  }
}