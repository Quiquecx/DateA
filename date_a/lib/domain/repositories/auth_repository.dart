// lib/domain/repositories/auth_repository.dart
abstract class AuthRepository {
  //Metodo Login
  Future<void> signInWithEmail(String email, String password);
  // Metodo Register
  Future<void> signUpWithEmail(String email, String password, String fullName);
}