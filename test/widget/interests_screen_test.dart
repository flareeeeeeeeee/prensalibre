import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:prensa_libre_app/providers/auth_provider.dart';
import 'package:prensa_libre_app/providers/preferences_provider.dart';
import 'package:prensa_libre_app/screens/onboarding/interests_screen.dart';

void main() {
  Widget createTestWidget() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..loginAsGuest()),
        ChangeNotifierProvider(create: (_) => PreferencesProvider()),
      ],
      child: MaterialApp(
        routes: {
          '/home': (_) => const Scaffold(body: Text('Home')),
        },
        home: const InterestsScreen(),
      ),
    );
  }

  testWidgets('InterestsScreen shows title', (tester) async {
    await tester.pumpWidget(createTestWidget());
    expect(find.text('¿Qué te interesa?'), findsOneWidget);
  });

  testWidgets('InterestsScreen shows categories', (tester) async {
    await tester.pumpWidget(createTestWidget());
    expect(find.text('Política'), findsOneWidget);
    expect(find.text('Deportes'), findsOneWidget);
  });

  testWidgets('Comenzar button is disabled with less than 3 selections',
      (tester) async {
    await tester.pumpWidget(createTestWidget());

    final button = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Comenzar'),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('Comenzar button enables after 3 selections', (tester) async {
    await tester.pumpWidget(createTestWidget());

    // Tap first 3 categories which are visible (Política, Nacionales, Deportes)
    await tester.tap(find.text('Política'));
    await tester.pump();
    await tester.tap(find.text('Nacionales'));
    await tester.pump();
    await tester.tap(find.text('Deportes'));
    await tester.pump();

    final button = tester.widget<ElevatedButton>(
      find.widgetWithText(ElevatedButton, 'Comenzar'),
    );
    expect(button.onPressed, isNotNull);
  });

  testWidgets('Shows selected count', (tester) async {
    await tester.pumpWidget(createTestWidget());

    expect(find.text('0 seleccionados'), findsOneWidget);

    await tester.tap(find.text('Política'));
    await tester.pump();

    expect(find.text('1 seleccionados'), findsOneWidget);
  });
}
