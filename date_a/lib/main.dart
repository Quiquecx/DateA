import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// Asegúrate de que esta ruta sea la correcta según tu archivo
import 'package:date_a/core/constans/constants.dart'; 
import 'package:date_a/presentation/views/login_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: ApiConstants.supabaseUrl,
    anonKey: ApiConstants.supabaseAnonKey,
  );

  // --- AÑADE ESTO PARA PROBAR ---
  final supabase = Supabase.instance.client;
  try {
    // Intentamos hacer una consulta simple a la tabla 'places' que creaste
    // limit(1) es para no gastar recursos, solo queremos saber si responde
    await supabase.from('places').select().limit(1);
    print("✅ ¡CONEXIÓN EXITOSA! DateA ya habla con Supabase.");
  } catch (e) {
    print("❌ ERROR DE CONEXIÓN: $e");
  }
  // ------------------------------

  runApp(const ProviderScope(child: DateAApp()));
}

class DateAApp extends StatelessWidget {
  const DateAApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: const LoginScreen(),
    );
  }
}