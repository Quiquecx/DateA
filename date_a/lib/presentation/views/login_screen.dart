import 'package:flutter/material.dart';
// Asegúrate de que estos paths coincidan con tu estructura de carpetas
import 'package:date_a/domain/repositories/auth_repository.dart';
import 'package:date_a/data/repositories/supabase_auth_repository_impl.dart';
import 'package:date_a/presentation/viewmodels/login_viewmodel.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Paleta de colores DateA
  static const Color visionPurple = Color(0xFFA000FF);
  static const Color prosperaGrow = Color(0xFF96FF70);
  static const Color astralBlack = Color(0xFF000000);
  static const Color whiteBase = Color(0xFFF8F8F8);
  static const Color limitlessSky = Color(0xFF7EE8FC);

  late final LoginViewModel loginVM;

  @override
  void initState() {
    super.initState();
    // Inyección de dependencias manual
    loginVM = LoginViewModel(
      authRepository: SupabaseAuthRepositoryImpl(),
    );
    
    // Escuchamos los cambios para reconstruir la UI (cargando, etc.)
    loginVM.addListener(_onViewModelChange);
  }

  void _onViewModelChange() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    loginVM.removeListener(_onViewModelChange);
    // Nota: loginVM.dispose() se encarga de los controladores de texto
    loginVM.dispose();
    super.dispose();
  }

  // Método para manejar la acción de login y mostrar feedback visual
  void _handleLogin() async {
    final success = await loginVM.login();
    
    if (!mounted) return;

    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("¡Bienvenido a DateA! Acceso correcto."),
          backgroundColor: prosperaGrow,
          behavior: SnackBarBehavior.floating,
        ),
      );
      // TODO: Navegar al Home
      // Navigator.pushReplacementNamed(context, '/home');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loginVM.errorMessage ?? "Error al iniciar sesión"),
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
      resizeToAvoidBottomInset: false, 
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              const Spacer(flex: 1),
              _buildHeader(),
              const Spacer(flex: 2),

              _buildInputField(
                label: "TU CORREO",
                hint: "hola@mundo.com",
                icon: Icons.alternate_email,
                controller: loginVM.emailController,
              ),
              
              const SizedBox(height: 16),
              
              _buildInputField(
                label: "CONTRASEÑA",
                hint: "••••••••",
                icon: Icons.lock_outline,
                isPassword: true,
                controller: loginVM.passwordController,
              ),

              _buildForgotLink(),
              const Spacer(flex: 2),

              _buildPrimaryButton(),

              const SizedBox(height: 12),
              _buildSocialButton(),

              const Spacer(flex: 2),
              _buildFooter(),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }

  // --- COMPONENTES DE UI ---

  Widget _buildTopBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: prosperaGrow,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [BoxShadow(color: visionPurple, offset: Offset(3, 3))],
          ),
          child: const Icon(Icons.bolt, color: astralBlack, size: 22),
        ),
        TextButton(
          onPressed: () {}, 
          child: const Text("CREAR CUENTA", 
            style: TextStyle(color: prosperaGrow, fontWeight: FontWeight.w900, fontSize: 12)),
        ),
      ],
    );
  }

  Widget _buildHeader() {
    return const Text(
      "Hola,\n¿Listo para DateA?",
      style: TextStyle(color: whiteBase, fontSize: 36, fontWeight: FontWeight.w900, height: 1.0),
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
        Text(label, style: const TextStyle(color: whiteBase, fontWeight: FontWeight.w900, fontSize: 11, letterSpacing: 1.2)),
        const SizedBox(height: 6),
        Container(
          decoration: BoxDecoration(
            color: const Color(0xFF121212),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: whiteBase.withValues(alpha: 0.1), width: 1),
          ),
          child: TextField(
            controller: controller,
            obscureText: isPassword,
            style: const TextStyle(color: whiteBase, fontSize: 14),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: TextStyle(color: whiteBase.withValues(alpha: 0.15)),
              prefixIcon: Icon(icon, color: whiteBase.withValues(alpha: 0.4), size: 18),
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildForgotLink() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: () {},
        child: Text("¿Olvidaste todo?", 
          style: TextStyle(color: limitlessSky.withValues(alpha: 0.8), fontWeight: FontWeight.bold, fontSize: 12)),
      ),
    );
  }

  Widget _buildPrimaryButton() {
    return Container(
      width: double.infinity,
      height: 58,
      decoration: BoxDecoration(
        color: visionPurple,
        borderRadius: BorderRadius.circular(16),
        boxShadow: const [BoxShadow(color: prosperaGrow, offset: Offset(3, 3))],
      ),
      child: ElevatedButton(
        onPressed: loginVM.isLoading ? null : _handleLogin, 
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        child: loginVM.isLoading 
          ? const SizedBox(height: 20, width: 20, 
              child: CircularProgressIndicator(color: whiteBase, strokeWidth: 2))
          : const Text("ENTRAR AHORA", 
              style: TextStyle(color: whiteBase, fontSize: 16, fontWeight: FontWeight.w900)),
      ),
    );
  }

  Widget _buildSocialButton() {
    return Container(
      width: double.infinity,
      height: 58,
      decoration: BoxDecoration(
        color: astralBlack,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: whiteBase.withValues(alpha: 0.1)),
      ),
      child: InkWell(
        onTap: () {},
        borderRadius: BorderRadius.circular(16),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.g_mobiledata, color: whiteBase, size: 35),
            SizedBox(width: 4),
            Text("GOOGLE", style: TextStyle(color: whiteBase, fontWeight: FontWeight.w900, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _buildFooter() {
    return Center(
      child: RichText(
        text: const TextSpan(
          text: "¿No eres parte? ",
          style: TextStyle(color: whiteBase, fontSize: 13),
          children: [
            TextSpan(
              text: "REGÍSTRATE AQUÍ",
              style: TextStyle(color: prosperaGrow, fontWeight: FontWeight.w900, decoration: TextDecoration.underline),
            ),
          ],
        ),
      ),
    );
  }
}