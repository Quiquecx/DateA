import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Imports de configuración y rutas
import 'package:date_a/core/constans/constants.dart'; 
import 'package:date_a/core/router/app_routes.dart'; // Tu nuevo archivo de rutas

// Imports de pantallas
import 'package:date_a/presentation/views/login_screen.dart';
import 'package:date_a/presentation/views/register_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inicialización de Supabase con tus constantes
  await Supabase.initialize(
    url: ApiConstants.supabaseUrl,
    anonKey: ApiConstants.supabaseAnonKey,
  );

  runApp(const ProviderScope(child: DateAApp()));
}

class DateAApp extends StatelessWidget {
  const DateAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'DateA',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        // Aquí podrías definir más de tu tema Neo-Brutalista globalmente
      ),
      
      // CONFIGURACIÓN DE NAVEGACIÓN CORE
      initialRoute: AppRoutes.login, 
      routes: {
        AppRoutes.login: (context) => const LoginScreen(),
        AppRoutes.register: (context) => const RegisterScreen(),
        // AppRoutes.home: (context) => const HomeScreen(), // Próximamente
      },
    );
  }
}