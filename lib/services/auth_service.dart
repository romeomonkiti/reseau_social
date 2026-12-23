import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_user.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  Future<void> inscription({
    required String nom,
    required String email,
    required String motDePasse,
  }) async {
    // 1. Créer la carte (Authentication)
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: motDePasse,
    );
    final uid = credential.user!.uid;

    // 2. Créer la fiche (Firestore), avec le même identifiant
    final user = AppUser(uid: uid, nom: nom, email: email);
    await _db.collection('users').doc(uid).set(user.toMap());
  }
}
