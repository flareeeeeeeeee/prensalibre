import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:prensa_libre_app/providers/paywall_provider.dart';
import 'package:prensa_libre_app/screens/paywall/paywall_modal.dart';

void main() {
  Widget createTestWidget(PaywallProvider provider) {
    return MaterialApp(
      home: ChangeNotifierProvider.value(
        value: provider,
        child: const PaywallModal(),
      ),
    );
  }

  testWidgets('PaywallModal shows subscription plans', (tester) async {
    final provider = PaywallProvider();
    for (var i = 0; i < 5; i++) {
      provider.recordArticleRead();
    }

    await tester.pumpWidget(createTestWidget(provider));

    expect(find.text('Básico'), findsOneWidget);
    expect(find.text('Premium'), findsOneWidget);
    expect(find.text('Familia'), findsOneWidget);
  });

  testWidgets('PaywallModal shows article count', (tester) async {
    final provider = PaywallProvider();
    for (var i = 0; i < 5; i++) {
      provider.recordArticleRead();
    }

    await tester.pumpWidget(createTestWidget(provider));

    expect(find.textContaining('5 de 5'), findsOneWidget);
  });

  testWidgets('PaywallModal shows prices', (tester) async {
    final provider = PaywallProvider();
    await tester.pumpWidget(createTestWidget(provider));

    expect(find.text('Q15'), findsOneWidget);
    expect(find.text('Q30'), findsOneWidget);
    expect(find.text('Q50'), findsOneWidget);
  });

  testWidgets('Demo bypass button exists', (tester) async {
    final provider = PaywallProvider();
    await tester.pumpWidget(createTestWidget(provider));

    expect(find.textContaining('DEMO'), findsOneWidget);
  });
}
