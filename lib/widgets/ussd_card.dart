import 'package:flutter/material.dart';
import '../models/ussd_menu.dart';
import '../utils/constants.dart';

class UssdCard extends StatelessWidget {
  final UssdMenu menu;
  final VoidCallback onExecute;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onToggleFavori;

  const UssdCard({
    super.key,
    required this.menu,
    required this.onExecute,
    required this.onEdit,
    required this.onDelete,
    required this.onToggleFavori,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shadowColor: const Color(0xFF201192).withOpacity(0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(color: Colors.grey.shade100, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bande de couleur avec gradient moderne
          Container(
            height: 6,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: AppConstants.getCategoryGradient(menu.categorie),
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(20),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header: Titre + Favori
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        menu.titre,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 17,
                          color: Color(0xFF150861),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: menu.estFavori
                            ? Colors.amber.withOpacity(0.15)
                            : Colors.grey.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: Icon(
                          menu.estFavori
                              ? Icons.star_rounded
                              : Icons.star_border_rounded,
                          color: menu.estFavori
                              ? Colors.amber.shade700
                              : Colors.grey.shade500,
                          size: 26,
                        ),
                        onPressed: onToggleFavori,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Code USSD avec fond coloré
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF201192).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0xFF201192).withOpacity(0.2),
                      width: 1.5,
                    ),
                  ),
                  child: Text(
                    menu.code,
                    style: const TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF201192),
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Chips: Catégorie et Fournisseur
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    Chip(
                      label: Text(menu.categorie),
                      backgroundColor: AppConstants.getCategoryColor(
                        menu.categorie,
                      ).withOpacity(0.1),
                      labelStyle: TextStyle(
                        color: AppConstants.getCategoryColor(menu.categorie),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                    Chip(
                      label: Text(menu.fournisseur),
                      backgroundColor: Colors.grey[200],
                      labelStyle: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                  ],
                ),

                // Description (si existe)
                if (menu.description != null &&
                    menu.description!.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    menu.description!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: Colors.grey[600]),
                  ),
                ],

                const SizedBox(height: 16),

                // Boutons d'actions modernisés
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: onExecute,
                        icon: const Icon(Icons.phone_rounded, size: 20),
                        label: const Text(
                          'Exécuter',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF201192),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          elevation: 3,
                          shadowColor: const Color(0xFF201192).withOpacity(0.4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        color: const Color(0xFF8B5CF6).withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.edit_rounded, size: 22),
                        onPressed: onEdit,
                        color: const Color(0xFF8B5CF6),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.red.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.delete_rounded, size: 22),
                        onPressed: onDelete,
                        color: Colors.red.shade600,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
