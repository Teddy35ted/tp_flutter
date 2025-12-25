import 'package:flutter/material.dart';
import '../models/ussd_menu.dart';
import '../widgets/ussd_card.dart';
import '../widgets/bottom_nav_bar.dart';


class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _selectedProvider = 'all';

  // Données exemples avec 5 codes par fournisseur
  final List<UssdMenu> _sampleMenus = [
    // SERVICES MOOV TOGO (5 codes)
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
      id: '2',
      titre: 'Forfait Internet Moov',
      code: '*400*1#',
      categorie: 'Internet',
      fournisseur: 'Moov Togo',
      estFavori: false,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Acheter un forfait internet Moov',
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
      id: '4',
      titre: 'Transfert crédit Moov',
      code: '*400*3#',
      categorie: 'Transfert',
      fournisseur: 'Moov Togo',
      estFavori: false,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Transférer du crédit Moov',
    ),
    UssdMenu(
      id: '5',
      titre: 'Paiement facture Moov',
      code: '*155*1#',
      categorie: 'Paiement',
      fournisseur: 'Moov Togo',
      estFavori: true,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Payer ses factures via Moov',
    ),

    // SERVICES YAS (5 codes)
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
      id: '7',
      titre: 'Forfait Internet Yas',
      code: '*900*1#',
      categorie: 'Internet',
      fournisseur: 'Yas',
      estFavori: false,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Acheter un forfait internet Yas',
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
    UssdMenu(
      id: '9',
      titre: 'Transfert crédit Yas',
      code: '*900*3#',
      categorie: 'Transfert',
      fournisseur: 'Yas',
      estFavori: false,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Transférer du crédit Yas',
    ),
    UssdMenu(
      id: '10',
      titre: 'Paiement en ligne Yas',
      code: '*145*1#',
      categorie: 'Paiement',
      fournisseur: 'Yas',
      estFavori: true,
      dateCreation: DateTime.now(),
      dateModification: DateTime.now(),
      description: 'Payer ses achats en ligne via Yas',
    ),
  ];

  List<UssdMenu> get _filteredMenus {
    return _sampleMenus.where((menu) {
      final matchesSearch =
          _searchController.text.isEmpty ||
          menu.titre.toLowerCase().contains(
            _searchController.text.toLowerCase(),
          ) ||
          menu.code.contains(_searchController.text) ||
          menu.fournisseur.toLowerCase().contains(
            _searchController.text.toLowerCase(),
          );

      final matchesProvider =
          _selectedProvider == 'all' || menu.fournisseur == _selectedProvider;

      return matchesSearch && matchesProvider;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'USSD Manager',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.5,
              ),
            ),
            Text(
              'Gérez vos codes USSD',
              style: TextStyle(
                fontSize: 13,
                color: Colors.white70,
                fontWeight: FontWeight.w400,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search_rounded, size: 26),
            onPressed: () {
              // Toggle search
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: Column(
        children: [
          // Barre de recherche modernisée
          Container(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF201192).withOpacity(0.08),
                  blurRadius: 15,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Rechercher un code USSD...',
                hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 15),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: Colors.grey.shade500,
                  size: 24,
                ),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.clear_rounded,
                          color: Colors.grey.shade600,
                        ),
                        onPressed: () {
                          setState(() {
                            _searchController.clear();
                          });
                        },
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
                filled: true,
                fillColor: const Color(0xFFF8F9FF),
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),

          // Sélecteur de fournisseur modernisé
          Container(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF201192).withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFF201192).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.business_rounded,
                        size: 18,
                        color: Color(0xFF201192),
                      ),
                      SizedBox(width: 6),
                      Text(
                        'Fournisseur',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: Color(0xFF201192),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF201192).withOpacity(0.2),
                      ),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedProvider = 'all';
                              });
                            },
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: _selectedProvider == 'all'
                                    ? const Color(0xFF201192)
                                    : Colors.transparent,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(12),
                                  bottomLeft: Radius.circular(12),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Tous',
                                  style: TextStyle(
                                    color: _selectedProvider == 'all'
                                        ? Colors.white
                                        : const Color(0xFF201192),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedProvider = 'Moov Togo';
                              });
                            },
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: _selectedProvider == 'Moov Togo'
                                    ? const Color(0xFF201192)
                                    : Colors.transparent,
                                border: Border(
                                  left: BorderSide(
                                    color: const Color(
                                      0xFF201192,
                                    ).withOpacity(0.2),
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Moov Togo',
                                  style: TextStyle(
                                    color: _selectedProvider == 'Moov Togo'
                                        ? Colors.white
                                        : const Color(0xFF201192),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedProvider = 'Yas';
                              });
                            },
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: _selectedProvider == 'Yas'
                                    ? const Color(0xFF201192)
                                    : Colors.transparent,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(12),
                                  bottomRight: Radius.circular(12),
                                ),
                                border: Border(
                                  left: BorderSide(
                                    color: const Color(
                                      0xFF201192,
                                    ).withOpacity(0.2),
                                  ),
                                ),
                              ),
                              child: Center(
                                child: Text(
                                  'Yas',
                                  style: TextStyle(
                                    color: _selectedProvider == 'Yas'
                                        ? Colors.white
                                        : const Color(0xFF201192),
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Liste des menus
          Expanded(
            child: _filteredMenus.isEmpty
                ? Center(
                    child: Container(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(28),
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFF201192).withOpacity(0.1),
                                  const Color(0xFF8B5CF6).withOpacity(0.1),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.search_off_rounded,
                              size: 72,
                              color: Colors.grey[400],
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'Aucun code trouvé',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.grey[700],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Essayez de modifier vos filtres',
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[500],
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 16,
                    ),
                    itemCount: _filteredMenus.length,
                    itemBuilder: (context, index) {
                      final menu = _filteredMenus[index];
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
                            Navigator.pushNamed(
                              context,
                              '/edit',
                              arguments: menu.id,
                            );
                          },
                          onDelete: () {
                            _showDeleteDialog(menu);
                          },
                          onToggleFavori: () {
                            setState(() {
                              final index = _sampleMenus.indexWhere(
                                (m) => m.id == menu.id,
                              );
                              if (index != -1) {
                                _sampleMenus[index] = _sampleMenus[index]
                                    .copyWith(
                                      estFavori: !_sampleMenus[index].estFavori,
                                    );
                              }
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  !menu.estFavori
                                      ? '⭐ Ajouté aux favoris'
                                      : 'Retiré des favoris',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            colors: [Color(0xFF8B5CF6), Color(0xFF201192)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF8B5CF6).withOpacity(0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, '/edit');
          },
          backgroundColor: Colors.transparent,
          elevation: 0,
          child: const Icon(Icons.add_rounded, size: 32),
        ),
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 0),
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
                _sampleMenus.removeWhere((m) => m.id == menu.id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('"${menu.titre}" supprimé'),
                  backgroundColor: Colors.red,
                  action: SnackBarAction(
                    label: 'Annuler',
                    textColor: Colors.white,
                    onPressed: () {
                      setState(() {
                        _sampleMenus.add(menu);
                      });
                    },
                  ),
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

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
