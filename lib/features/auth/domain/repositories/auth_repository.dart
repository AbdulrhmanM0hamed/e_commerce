import 'package:e_commerce/features/auth/data/models/user_model.dart';

abstract class AuthRepository {
  Future<UserModel> signInWithEmailAndPassword(String email, String password);
  Future<UserModel> signUpWithEmailAndPassword(String name, String email, String password);
  Future<UserModel> signInWithGoogle();
  Future<UserModel> signInWithApple();
  Future<UserModel> signInWithFacebook();
  Future<void> resetPassword(String email);
  Future<void> signOut();
  Stream<UserModel?> get authStateChanges;
} 