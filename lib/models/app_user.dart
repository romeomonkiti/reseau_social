class AppUser {
  final String uid;
  final String nom;
  final String email;
  final String role; // 'user' ou 'admin'
  final String status; // 'active' ou 'suspended'

  const AppUser({
    required this.uid,
    required this.nom,
    required this.email,
    this.role = 'user',
    this.status = 'active',
  });

  // Firestore -> objet Dart
  factory AppUser.fromMap(String uid, Map<String, dynamic> data) {
    return AppUser(
      uid: uid,
      nom: data['nom'] ?? '',
      email: data['email'] ?? '',
      role: data['role'] ?? 'user',
      status: data['status'] ?? 'active',
    );
  }

  // Objet Dart -> Firestore
  Map<String, dynamic> toMap() {
    return {
      'nom': nom,
      'email': email,
      'role': role,
      'status': status,
    };
  }

  bool get isAdmin => role == 'admin';
  bool get isSuspended => status == 'suspended';
}