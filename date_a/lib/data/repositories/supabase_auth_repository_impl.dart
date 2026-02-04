import 'package:supabase_flutter/supabase_flutter.dart';
import '../../domain/repositories/auth_repository.dart';

class SupabaseAuthRepositoryImpl implements AuthRepository {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Método para Iniciar Sesión (Login)
  @override
  Future<void> signInWithEmail(String email, String password) async {
    await _supabase.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  // Método para Registro (SignUp)
  @override
  Future<void> signUpWithEmail(String email, String password, String fullName) async {
    await _supabase.auth.signUp(
      email: email,
      password: password,
      // Los 'data' aquí son los que tu Trigger de SQL recibirá como 'raw_user_meta_data'
      data: {
        'full_name': fullName,
      },
    );
  }
}