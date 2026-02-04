import 'package:flutter/material.dart';
import '../../domain/repositories/auth_repository.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthRepository authRepository;

  LoginViewModel({required this.authRepository});

  // Controladores para los campos de texto
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Estado de carga
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  // Mensaje de error para mostrar en la UI
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  /// Método principal de Login
  /// Retorna [true] si el acceso fue exitoso, [false] si hubo algún error.
  Future<bool> login() async {
    // 1. Validaciones básicas antes de llamar a red
    if (emailController.text.trim().isEmpty || passwordController.text.trim().isEmpty) {
      _setErrorMessage("¡Ey! No olvides llenar todos los campos.");
      return false;
    }

    if (!_isValidEmail(emailController.text.trim())) {
      _setErrorMessage("Ese correo no parece válido.");
      return false;
    }

    // 2. Iniciar estado de carga
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // 3. Llamada al repositorio (Capa de Datos -> Supabase)
      await authRepository.signInWithEmail(
        emailController.text.trim(),
        passwordController.text.trim(),
      );

      _isLoading = false;
      notifyListeners();
      return true; // Éxito
    } catch (e) {
      // 4. Manejo de errores de autenticación
      _isLoading = false;
      
      // Personalizamos el mensaje según el error (opcional)
      if (e.toString().contains('Invalid login credentials')) {
        _setErrorMessage("Correo o contraseña incorrectos.");
      } else {
        _setErrorMessage("Hubo un problema al conectar. Intenta de nuevo.");
      }
      
      return false; // Falló
    }
  }

  // Helper para actualizar el error y notificar
  void _setErrorMessage(String msg) {
    _errorMessage = msg;
    notifyListeners();
  }

  // Validación simple de formato de email
  bool _isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}