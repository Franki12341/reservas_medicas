import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/app_user_model.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<void> createUserProfile(AppUserModel user) async {
    await _firestore.collection('usuarios').doc(user.uid).set(user.toMap());
  }

  Future<AppUserModel?> getUserProfile(String uid) async {
    final doc = await _firestore.collection('usuarios').doc(uid).get();

    if (!doc.exists || doc.data() == null) {
      return null;
    }

    return AppUserModel.fromMap(doc.data()!);
  }

  Future<void> updateUserProfile({
    required String uid,
    required Map<String, dynamic> data,
  }) async {
    await _firestore.collection('usuarios').doc(uid).update(data);
  }
}
