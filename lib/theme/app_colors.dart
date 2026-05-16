import 'package:flutter/material.dart';

abstract final class AppColors {
  static const backgroundTop = Color(0xFF0F1020);
  static const backgroundMid = Color(0xFF151628);
  static const backgroundBottom = Color(0xFF0A0B12);
  static const accentStart = Color(0xFF7C5CFF);
  static const accentEnd = Color(0xFF5CE1E6);
  static const accentWarm = Color(0xFFFF6B9D);
  static const surfaceGlass = Color(0x18FFFFFF);
  static const surfaceGlassBorder = Color(0x28FFFFFF);
  static const textPrimary = Color(0xFFF4F4F8);
  static const textSecondary = Color(0x99F4F4F8);
  static const textMuted = Color(0x66F4F4F8);
  static const cardShadow = Color(0x40000000);

  static const List<Color> heroGradient = [
    accentStart,
    accentEnd,
    accentWarm,
  ];
}
