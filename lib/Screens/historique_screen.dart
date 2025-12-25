import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';

class HistoriqueScreen extends StatelessWidget {
  const HistoriqueScreen({super.key});

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inMinutes < 60) {
      return 'Il y a ${difference.inMinutes} min';
    } else if (difference.inHours < 24) {
      return 'Il y a ${difference.inHours}h';
    } else if (difference.inDays == 1) {
      return 'Hier ${date.hour}:${date.minute.toString().padLeft(2, '0')}';
    } else if (difference.inDays < 7) {
      return 'Il y a ${difference.inDays} jours';
    } else {
      return '${date.day}/${date.month}/${date.year}';
    }
  }

  @override
  Widget build(BuildContext context) {
    // Historique d'exécutions exemples
    final historique = [
      {
        'titre': 'Achat crédit Moov',
        'code': '*400#',
        'date': DateTime.now().subtract(const Duration(minutes: 5)),
        'categorie': 'Crédit',
        'fournisseur': 'Moov Togo',
      },
      {
        'titre': 'Forfait Internet Moov',
        'code': '*400*1#',
        'date': DateTime.now().subtract(const Duration(hours: 2)),
        'categorie': 'Internet',
        'fournisseur': 'Moov Togo',
      },
      {
        'titre': 'Achat crédit Yas',
        'code': '*900#',
        'date': DateTime.now().subtract(const Duration(hours: 5)),
        'categorie': 'Crédit',
        'fournisseur': 'Yas',
      },
      {
        'titre': 'Paiement facture Moov',
        'code': '*155*1#',
        'date': DateTime.now().subtract(const Duration(days: 1)),
        'categorie': 'Paiement',
        'fournisseur': 'Moov Togo',
      },
      {
        'titre': 'Solde compte Moov',
        'code': '*400*2#',
        'date': DateTime.now().subtract(const Duration(days: 1, hours: 3)),
        'categorie': 'Solde',
        'fournisseur': 'Moov Togo',
      },
      {
        'titre': 'Forfait Internet Yas',
        'code': '*900*1#',
        'date': DateTime.now().subtract(const Duration(days: 2)),
        'categorie': 'Internet',
        'fournisseur': 'Yas',
      },
      {
        'titre': 'Paiement en ligne Yas',
        'code': '*145*1#',
        'date': DateTime.now().subtract(const Duration(days: 3)),
        'categorie': 'Paiement',
        'fournisseur': 'Yas',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Historique'),
            Text(
              '${historique.length} exécution${historique.length > 1 ? 's' : ''}',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_outline),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Effacer l\'historique'),
                  content: const Text(
                    'Voulez-vous vraiment effacer tout l\'historique ?',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Annuler'),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('Historique effacé'),
                            backgroundColor: Colors.red,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                      child: const Text('Effacer'),
                    ),
                  ],
                ),
              );
            },
            tooltip: 'Effacer l\'historique',
          ),
        ],
      ),
      body: historique.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.history, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Aucune exécution',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'L\'historique apparaîtra ici',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: historique.length,
              itemBuilder: (context, index) {
                final item = historique[index];
                final date = item['date'] as DateTime;
                final timeAgo = _formatDate(date);

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: const Color(0xFF201192).withOpacity(0.1),
                      child: const Icon(
                        Icons.phone,
                        color: Color(0xFF201192),
                        size: 20,
                      ),
                    ),
                    title: Text(
                      item['titre'] as String,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text(
                          item['code'] as String,
                          style: const TextStyle(
                            fontFamily: 'monospace',
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(
                              Icons.access_time,
                              size: 12,
                              color: Colors.grey[600],
                            ),
                            const SizedBox(width: 4),
                            Text(
                              timeAgo,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    trailing: PopupMenuButton(
                      icon: const Icon(Icons.more_vert),
                      itemBuilder: (context) => [
                        const PopupMenuItem(
                          value: 'reexecute',
                          child: Row(
                            children: [
                              Icon(Icons.replay),
                              SizedBox(width: 8),
                              Text('Réexécuter'),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'delete',
                          child: Row(
                            children: [
                              Icon(Icons.delete, color: Colors.red),
                              SizedBox(width: 8),
                              Text(
                                'Supprimer',
                                style: TextStyle(color: Colors.red),
                              ),
                            ],
                          ),
                        ),
                      ],
                      onSelected: (value) {
                        if (value == 'reexecute') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Exécution de ${item['code']}'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        } else if (value == 'delete') {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Élément supprimé'),
                              backgroundColor: Colors.red,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                );
              },
            ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 1),
    );
  }
}
