import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:prensa_libre_app/models/article.dart';
import 'package:prensa_libre_app/providers/articles_provider.dart';
import 'package:prensa_libre_app/screens/home/feed_card.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  setUpAll(() async {
    await initializeDateFormatting('es', null);
  });

  final testArticle = Article(
    id: 'test-1',
    title: 'Título de prueba para artículo',
    excerpt: 'Este es un extracto de prueba.',
    body: 'Cuerpo del artículo de prueba.',
    imageUrl: 'https://picsum.photos/seed/test/800/450',
    categoryId: 'nacionales',
    author: 'Autor Prueba',
    authorAvatarUrl: 'https://i.pravatar.cc/150?u=test',
    publishedAt: DateTime.now().subtract(const Duration(hours: 2)),
  );

  Widget createTestWidget({required VoidCallback onTap}) {
    return MaterialApp(
      home: ChangeNotifierProvider(
        create: (_) => ArticlesProvider(),
        child: Scaffold(
          body: SingleChildScrollView(
            child: FeedCard(
              article: testArticle,
              onTap: onTap,
            ),
          ),
        ),
      ),
    );
  }

  testWidgets('FeedCard displays article title', (tester) async {
    await tester.pumpWidget(createTestWidget(onTap: () {}));
    // Advance past the Future.delayed(800ms) in ArticlesProvider
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Título de prueba para artículo'), findsOneWidget);
  });

  testWidgets('FeedCard displays author name', (tester) async {
    await tester.pumpWidget(createTestWidget(onTap: () {}));
    await tester.pump(const Duration(seconds: 1));
    expect(find.textContaining('Autor Prueba'), findsOneWidget);
  });

  testWidgets('FeedCard displays excerpt', (tester) async {
    await tester.pumpWidget(createTestWidget(onTap: () {}));
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Este es un extracto de prueba.'), findsOneWidget);
  });

  testWidgets('FeedCard calls onTap when tapped', (tester) async {
    var tapped = false;
    await tester.pumpWidget(createTestWidget(onTap: () => tapped = true));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byType(FeedCard));
    expect(tapped, true);
  });
}
