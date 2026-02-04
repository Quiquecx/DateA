import 'package:flutter/material.dart';
// Imports de arquitectura
import 'package:date_a/core/router/app_routes.dart';
import 'package:date_a/data/repositories/supabase_auth_repository_impl.dart';
import 'package:date_a/presentation/viewmodels/register_viewmodel.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  // Paleta de colores DateA (Estilo Neo-Brutalista)
  static const Color visionPurple = Color(0xFFA000FF);
  static const Color prosperaGrow = Color(0xFF96FF70);
  static const Color astralBlack = Color(0xFF000000);
  static const Color whiteBase = Color(0xFFF8F8F8);

  late final RegisterViewModel registerVM;

  @override
  void initState() {
    super.initState();
    // Inyectamos el repositorio al ViewModel
    registerVM = RegisterViewModel(
      authRepository: SupabaseAuthRepositoryImpl(),
    );
    
    // Escuchamos cambios para redibujar la UI
    registerVM.addListener(_onViewModelChange);
  }

  void _onViewModelChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    registerVM.removeListener(_onViewModelChange);
    registerVM.dispose(); // Limpia los controladores de texto para evitar fugas de memoria
    super.dispose();
  }

  // Lógica para procesar el registro con feedback visual
  Future<void> _handleRegister() async {
    final success = await registerVM.register();
    
    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("¡Cuenta creada! Revisa tu email si activaste confirmación."),
          backgroundColor: prosperaGrow,
          behavior: SnackBarBehavior.floating,
        ),
      );
      // Regresamos al login usando el sistema de rutas
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(registerVM.errorMessage ?? "Error al crear la cuenta"),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: astralBlack,
      // SingleChildScrollView es vital aquí para que el teclado no cause "Overflow"
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildBackButton(),
              const SizedBox(height: 30),
              _buildHeader(),
              const SizedBox(height: 40),

              _buildInputField(
                label: "NOMBRE COMPLETO",
                hint: "Tu nombre aquí",
                icon: Icons.person_outline,
                controller: registerVM.nameController,
              ),
              
              const SizedBox(height: 20),
              
              _buildInputField(
                label: "TU MEJOR CORREO",
                hint: "hola@mundo.com",
                icon: Icons.alternate_email,
                controller: registerVM.emailController,
              ),
              
              const SizedBox(height: 20),

              _buildInputField(
                label: "CONTRASEÑA",
                hint: "••••••••",
                icon: Icons.lock_outline,
                isPassword: true,
                controller: registerVM.passwordController,
              ),

              const SizedBox(height: 40),

              _buildRegisterButton(),

              const SizedBox(height: 30),
              _buildFooter(),
            ],
          ),
        ),
      ),
    );
  }

  // --- COMPONENTES DE UI ---

  Widget _buildBackButton() {
    return InkWell(
      onTap: () => Navigator.pop(context),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: whiteBase,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: astralBlack, width: 2),
          boxShadow: const [
            BoxShadow(color: prosperaGrow, offset: Offset(4, 4))
          ],
        ),
        child: const Icon(Icons.arrow_back, color: astralBlack),
      ),
    );
  }

  Widget _buildHeader() {
    return const Text(
      "Crea tu\nperfil DateA",
      style: TextStyle(
        color: whiteBase,
        fontSize: 40,
        fontWeight: FontWeight.w900,
        height: 1.0,
      ),
    );
  }

  Widget _buildInputField({
    required String label, 
    required String hint, 
    required IconData icon, 
    required TextEditingController controller,
    bool isPassword = false
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label, 
          style: const TextStyle(
            color: whiteBase, 
            fontWeight: FontWeight.w900, 
            fontSize: 12, 
            letterSpacing: 1.5
          )
        ),
        const SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF1A1A1A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: whiteBase.withValues(alpha: 0.1)),
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword,
            style: const TextStyle(color: whiteBase),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: whiteBase.withValues(alpha: 0.3)),
              prefixIcon: Icon(icon, color: prosperaGrow, size: 20),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 18),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildRegisterButton() {
    return Container(
      width: double.infinity,
      height: 65,
      decoration: BoxDecoration(
        color: prosperaGrow,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: visionPurple, offset: Offset(6, 6))
        ],
      ),
      child: ElevatedButton(
        onPressed: registerVM.isLoading ? null : _handleRegister,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: registerVM.isLoading 
          ? const CircularProgressIndicator(color: astralBlack)
          : const Text(
              "REGISTRARME",
              style: TextStyle(
                color: astralBlack, 
                fontSize: 18, 
                fontWeight: FontWeight.w900
              ),
            ),
      ),
    );
  }

  Widget _buildFooter() {
    return Center(
      child: TextButton(
        // Usamos pop para volver a la pantalla de Login que está debajo en el Stack
        onPressed: () => Navigator.pop(context),
        child: RichText(
          text: const TextSpan(
            text: "¿Ya tienes cuenta? ",
            style: TextStyle(color: whiteBase),
            children: [
              TextSpan(
                text: "LOGUÉATE",
                style: TextStyle(
                  color: visionPurple, 
                  fontWeight: FontWeight.bold, 
                  decoration: TextDecoration.underline
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}