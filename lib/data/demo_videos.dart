import '../models/video_content.dart';

final List<VideoContent> demoVideos = [
  VideoContent(
    id: 'v1',
    title: 'Resumen informativo: lo más importante del día',
    description:
        'Las noticias más relevantes de Guatemala y el mundo en un resumen de 10 minutos.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-noticias/800/450',
    categoryId: 'nacionales',
    duration: '10:32',
    publishedAt: DateTime.now().subtract(const Duration(hours: 1)),
  ),
  VideoContent(
    id: 'v2',
    title: 'Entrevista exclusiva con artistas guatemaltecos',
    description:
        'Conversamos con los músicos y artistas que están revolucionando la escena cultural del país.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-artistas/800/450',
    categoryId: 'espectaculos',
    duration: '25:14',
    publishedAt: DateTime.now().subtract(const Duration(hours: 3)),
  ),
  VideoContent(
    id: 'v3',
    title: 'Análisis: la Liga Nacional jornada 15',
    description:
        'Repasamos los mejores momentos y goles de la jornada 15 del fútbol guatemalteco.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-deportes/800/450',
    categoryId: 'deportes',
    duration: '18:45',
    publishedAt: DateTime.now().subtract(const Duration(hours: 5)),
  ),
  VideoContent(
    id: 'v4',
    title: 'Tips para manejar tus finanzas personales',
    description:
        'Consejos prácticos para ahorrar, invertir y manejar tu dinero de manera inteligente.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-finanzas/800/450',
    categoryId: 'finanzas',
    duration: '12:08',
    publishedAt: DateTime.now().subtract(const Duration(hours: 7)),
  ),
  VideoContent(
    id: 'v5',
    title: 'GTV Noticias — Edición estelar',
    description:
        'Transmisión en vivo del noticiero estelar de Guate Visión con la información más actual.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-envivo/800/450',
    categoryId: 'nacionales',
    duration: 'EN VIVO',
    isLive: true,
    publishedAt: DateTime.now(),
  ),
  VideoContent(
    id: 'v6',
    title: 'Recetas chapinas: Pepián tradicional',
    description:
        'Aprende a preparar el pepián, uno de los platillos más emblemáticos de la cocina guatemalteca.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-cocina/800/450',
    categoryId: 'cultura',
    duration: '15:30',
    publishedAt: DateTime.now().subtract(const Duration(hours: 9)),
  ),
  VideoContent(
    id: 'v7',
    title: 'Eclipse solar: cómo verlo desde Guatemala',
    description:
        'Todo lo que necesitas saber para disfrutar del próximo eclipse solar de manera segura.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-eclipse/800/450',
    categoryId: 'ciencia',
    duration: '8:22',
    publishedAt: DateTime.now().subtract(const Duration(hours: 11)),
  ),
  VideoContent(
    id: 'v8',
    title: 'Lo más viral de la semana',
    description:
        'Los videos más compartidos y comentados de la semana en Guatemala y el mundo.',
    thumbnailUrl: 'https://picsum.photos/seed/gv-viral/800/450',
    categoryId: 'espectaculos',
    duration: '7:15',
    publishedAt: DateTime.now().subtract(const Duration(hours: 13)),
  ),
];
