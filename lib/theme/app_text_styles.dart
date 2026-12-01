import 'package:flutter/material.dart';

abstract final class AppTextStyles {
  static const titleLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
  );
  static const titleMedium = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );
  static const bodyMedium = TextStyle(fontSize: 16, height: 1.5);
  static const bodySmall = TextStyle(fontSize: 14);
}
