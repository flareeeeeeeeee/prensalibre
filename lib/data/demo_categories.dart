import 'package:flutter/material.dart';
import '../models/category.dart';
import '../theme/app_theme.dart';

final List<Category> demoCategories = [
  const Category(
    id: 'politica',
    name: 'Política',
    icon: Icons.account_balance,
    color: AppColors.plDark,
  ),
  const Category(
    id: 'nacionales',
    name: 'Nacionales',
    icon: Icons.flag,
    color: AppColors.plOrange,
  ),
  const Category(
    id: 'deportes',
    name: 'Deportes',
    icon: Icons.sports_soccer,
    color: Color(0xFF2E7D32),
  ),
  const Category(
    id: 'economia',
    name: 'Economía',
    icon: Icons.trending_up,
    color: Color(0xFF1565C0),
  ),
  const Category(
    id: 'opinion',
    name: 'Opinión',
    icon: Icons.chat_bubble_outline,
    color: Color(0xFF6A1B9A),
  ),
  const Category(
    id: 'internacional',
    name: 'Internacional',
    icon: Icons.public,
    color: Color(0xFF00838F),
  ),
  const Category(
    id: 'tecnologia',
    name: 'Tecnología',
    icon: Icons.devices,
    color: Color(0xFF37474F),
  ),
  const Category(
    id: 'cultura',
    name: 'Cultura',
    icon: Icons.palette,
    color: Color(0xFFE65100),
  ),
  const Category(
    id: 'espectaculos',
    name: 'Espectáculos',
    icon: Icons.movie,
    color: AppColors.gvRed,
  ),
  const Category(
    id: 'ciencia',
    name: 'Ciencia',
    icon: Icons.science,
    color: Color(0xFF0277BD),
  ),
  const Category(
    id: 'salud',
    name: 'Salud',
    icon: Icons.health_and_safety,
    color: Color(0xFF2E7D32),
  ),
  const Category(
    id: 'finanzas',
    name: 'Finanzas',
    icon: Icons.attach_money,
    color: Color(0xFF4CAF50),
  ),
];
