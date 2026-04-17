class Article {
  final String id;
  final String title;
  final String excerpt;
  final String body;
  final String imageUrl;
  final String categoryId;
  final String author;
  final String authorAvatarUrl;
  final DateTime publishedAt;
  final int readTimeMinutes;
  final bool isBreaking;
  final bool isGuateVision;

  const Article({
    required this.id,
    required this.title,
    required this.excerpt,
    required this.body,
    required this.imageUrl,
    required this.categoryId,
    required this.author,
    required this.authorAvatarUrl,
    required this.publishedAt,
    this.readTimeMinutes = 4,
    this.isBreaking = false,
    this.isGuateVision = false,
  });
}
