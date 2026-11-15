// lib/src/utils/difficulty.dart
import 'package:flutter/material.dart';

/// Stage difficulty levels from the client's classification guide.
enum Difficulty {
  easy('Ușor', Color(0xFF4F7A2E)),
  medium('Mediu', Color(0xFFD99A1E)),
  hard('Dificil', Color(0xFFC0392B)),
  veryHard('Foarte dificil', Color(0xFF6B1F1A));

  final String label;
  final Color color;
  const Difficulty(this.label, this.color);

  static Difficulty? parse(String value) {
    switch (value.trim().toLowerCase()) {
      case 'ușor':
      case 'usor':
        return Difficulty.easy;
      case 'mediu':
        return Difficulty.medium;
      case 'dificil':
        return Difficulty.hard;
      case 'foarte dificil':
        return Difficulty.veryHard;
    }
    return null;
  }

  /// Color for an arbitrary difficulty string; [fallback] if unknown.
  static Color colorOf(String value, {Color fallback = Colors.white70}) =>
      parse(value)?.color ?? fallback;
}
