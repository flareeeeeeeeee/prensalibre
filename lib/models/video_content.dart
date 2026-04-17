class VideoContent {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String categoryId;
  final String duration;
  final bool isLive;
  final DateTime publishedAt;

  const VideoContent({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.categoryId,
    required this.duration,
    this.isLive = false,
    required this.publishedAt,
  });
}
