import 'package:flutter/material.dart';

class AppConstants {
  static const List<String> categories = [
    'Crédit',
    'Internet',
    'Solde',
    'Transfert',
    'Paiement',
  ];

  static const Map<String, String> categoryColors = {
    'Crédit': '#FF8C00',
    'Internet': '#0066CC',
    'Solde': '#0EA5E9',
    'Transfert': '#00CC66',
    'Paiement': '#9333EA',
  };

  static const String codeUssdPattern = r'^\*[0-9*#]+#$';

  static Color getCategoryColor(String categorie) {
    final colorHex = categoryColors[categorie] ?? '#6B7280';
    return Color(int.parse(colorHex.substring(1), radix: 16) + 0xFF000000);
  }

  static List<Color> getCategoryGradient(String categorie) {
    final baseColor = getCategoryColor(categorie);
    return [baseColor, Color.lerp(baseColor, Colors.white, 0.3)!];
  }
}
