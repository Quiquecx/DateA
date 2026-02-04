import 'package:flutter_test/flutter_test.dart';
import 'package:date_a/presentation/views/login_screen.dart';
import 'package:flutter/material.dart';

void main() {
  testWidgets('Login screen smoke test', (WidgetTester tester) async {
    // 1. Construimos la pantalla de Login dentro de un MaterialApp 
    // para que el test pueda renderizarla correctamente.
    await tester.pumpWidget(
      const MaterialApp(
        home: LoginScreen(),
      ),
    );

    // 2. Verificamos que el título "DATEA" aparezca en pantalla.
    // Esto confirma que la UI neón cargó bien.
    expect(find.text('DATEA'), findsOneWidget);

    // 3. Verificamos que existan los campos de texto.
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);

    // 4. Verificamos que el botón de LOGIN esté presente.
    expect(find.text('LOGIN'), findsOneWidget);
  });
}