import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:prensa_libre_app/app.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Onboarding Flow', () {
    testWidgets('Complete flow: splash → welcome → register → interests → feed',
        (tester) async {
      await initializeDateFormatting('es', null);
      await tester.pumpWidget(const PrensaLibreApp());

      // Splash screen shows
      expect(find.text('Prensa Libre'), findsOneWidget);

      // Wait for navigation to welcome
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Welcome screen
      expect(find.text('Crear Cuenta Gratis'), findsOneWidget);
      expect(find.text('Explorar sin cuenta'), findsOneWidget);

      // Tap create account
      await tester.tap(find.text('Crear Cuenta Gratis'));
      await tester.pumpAndSettle();

      // Register screen
      expect(find.text('Crear cuenta'), findsOneWidget);

      // Fill form
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Ej: Juan Pérez'),
        'Usuario Demo',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'correo@ejemplo.com'),
        'demo@test.com',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Mínimo 6 caracteres'),
        '123456',
      );

      // Tap continue
      await tester.tap(find.text('Continuar'));
      await tester.pumpAndSettle();

      // Interests screen
      expect(find.text('¿Qué te interesa?'), findsOneWidget);

      // Select 3 categories
      await tester.tap(find.text('Política'));
      await tester.pump();
      await tester.tap(find.text('Deportes'));
      await tester.pump();
      await tester.tap(find.text('Economía'));
      await tester.pump();

      // Tap comenzar
      await tester.tap(find.text('Comenzar'));
      await tester.pumpAndSettle();

      // Home feed should appear
      expect(find.text('Prensa Libre'), findsOneWidget);
      expect(find.text('Para Ti'), findsOneWidget);
    });
  });
}
