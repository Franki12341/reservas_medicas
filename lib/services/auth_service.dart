import 'package:firebase_auth/firebase_auth.dart';

import '../models/app_user_model.dart';
import 'user_service.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final UserService _userService = UserService();

  User? get currentUser => _auth.currentUser;

  Stream<User?> get authStateChanges => _auth.authStateChanges();

  Future<void> registerPatient({
    required String nombres,
    required String apellidos,
    required String dni,
    required String correo,
    required String telefono,
    required String password,
  }) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: correo.trim(),
      password: password.trim(),
    );

    final uid = credential.user!.uid;

    final newUser = AppUserModel(
      uid: uid,
      nombres: nombres.trim(),
      apellidos: apellidos.trim(),
      dni: dni.trim(),
      correo: correo.trim(),
      telefono: telefono.trim(),
      rol: 'paciente',
      fechaRegistro: DateTime.now(),
    );

    await _userService.createUserProfile(newUser);
  }

  Future<void> login({required String correo, required String password}) async {
    await _auth.signInWithEmailAndPassword(
      email: correo.trim(),
      password: password.trim(),
    );
  }

  Future<void> resetPassword(String correo) async {
    await _auth.sendPasswordResetEmail(email: correo.trim());
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}
