import 'package:flutter/material.dart';
import '../widgets/bottom_nav_bar.dart';
import '../models/ussd_menu.dart';
import '../widgets/ussd_card.dart';

class FavorisScreen extends StatefulWidget {
  const FavorisScreen({super.key});

  @override
  State<FavorisScreen> createState() => _FavorisScreenState();
}

class _FavorisScreenState extends State<FavorisScreen> {
  // Codes favoris exemples
  final List<UssdMenu> _favoris = [
    UssdMenu(
      id: '1',
      titre: 'Achat crédit Moov',
      code: '*400#',
      categorie: 'Crédit',
      fournisseur: 'Moov Togo',
      estFavori: true,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Acheter du crédit de communication Moov',
    ),
    UssdMenu(
      id: '6',
      titre: 'Achat crédit Yas',
      code: '*900#',
      categorie: 'Crédit',
      fournisseur: 'Yas',
      estFavori: true,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Acheter du crédit de communication Yas',
    ),
    UssdMenu(
      id: '3',
      titre: 'Solde compte Moov',
      code: '*400*2#',
      categorie: 'Solde',
      fournisseur: 'Moov Togo',
      estFavori: true,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Consulter son solde Moov',
    ),
    UssdMenu(
      id: '8',
      titre: 'Solde compte Yas',
      code: '*900*2#',
      categorie: 'Solde',
      fournisseur: 'Yas',
      estFavori: true,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Consulter son solde Yas',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Favoris'),
            Text(
              '${_favoris.length} code${_favoris.length > 1 ? 's' : ''} favori${_favoris.length > 1 ? 's' : ''}',
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
      body: _favoris.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.star_border, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 16),
                  Text(
                    'Aucun code favori',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Ajoutez vos codes les plus utilisés',
                    style: TextStyle(color: Colors.grey[500]),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _favoris.length,
              itemBuilder: (context, index) {
                final menu = _favoris[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: UssdCard(
                    menu: menu,
                    onExecute: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Exécution de ${menu.code}'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                    onEdit: () {
                      Navigator.pushNamed(context, '/edit', arguments: menu.id);
                    },
                    onDelete: () {
                      _showDeleteDialog(menu);
                    },
                    onToggleFavori: () {
                      setState(() {
                        _favoris.removeWhere((m) => m.id == menu.id);
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('"${menu.titre}" retiré des favoris'),
                          action: SnackBarAction(
                            label: 'Annuler',
                            onPressed: () {
                              setState(() {
                                _favoris.add(menu);
                              });
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }

  void _showDeleteDialog(UssdMenu menu) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Supprimer le code'),
        content: Text('Voulez-vous vraiment supprimer "${menu.titre}" ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _favoris.removeWhere((m) => m.id == menu.id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('"${menu.titre}" supprimé'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Supprimer'),
          ),
        ],
      ),
    );
  }
}
