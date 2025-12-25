import 'package:flutter/material.dart';
import '../utils/constants.dart';

class EditMenuScreen extends StatefulWidget {
  final String? menuId;

  const EditMenuScreen({super.key, this.menuId});

  @override
  State<EditMenuScreen> createState() => _EditMenuScreenState();
}

class _EditMenuScreenState extends State<EditMenuScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titreController = TextEditingController();
  final TextEditingController _codeController = TextEditingController();
  final TextEditingController _fournisseurController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  String _selectedCategorie = 'Crédit';

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.menuId != null;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FF),
      appBar: AppBar(
        title: Text(isEditing ? 'Modifier le code' : 'Nouveau code'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Titre
            TextFormField(
              controller: _titreController,
              decoration: const InputDecoration(
                labelText: 'Titre',
                hintText: 'Nom du service',
                prefixIcon: Icon(Icons.title),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Le titre est requis';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Code USSD
            TextFormField(
              controller: _codeController,
              decoration: const InputDecoration(
                labelText: 'Code USSD',
                hintText: '*400#',
                prefixIcon: Icon(Icons.dialpad),
              ),
              keyboardType: TextInputType.phone,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Le code est requis';
                }
                if (!RegExp(AppConstants.codeUssdPattern).hasMatch(value)) {
                  return 'Format invalide (ex: *400#)';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Catégorie
            DropdownButtonFormField<String>(
              value: _selectedCategorie,
              decoration: const InputDecoration(
                labelText: 'Catégorie',
                prefixIcon: Icon(Icons.category),
              ),
              items: AppConstants.categories.map((cat) {
                return DropdownMenuItem(
                  value: cat,
                  child: Row(
                    children: [
                      Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: AppConstants.getCategoryColor(cat),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(cat),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedCategorie = value!;
                });
              },
            ),
            const SizedBox(height: 16),

            // Fournisseur
            TextFormField(
              controller: _fournisseurController,
              decoration: const InputDecoration(
                labelText: 'Fournisseur',
                hintText: 'Opérateur/Fournisseur',
                prefixIcon: Icon(Icons.business),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Le fournisseur est requis';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),

            // Description
            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (optionnel)',
                hintText: 'Détails supplémentaires',
                prefixIcon: Icon(Icons.description),
                alignLabelWithHint: true,
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 24),

            // Boutons d'action
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Annuler'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _validerEtSauvegarder,
                    child: const Text('Enregistrer'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _validerEtSauvegarder() {
    if (_formKey.currentState!.validate()) {
      // Sauvegarder les données
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Code USSD enregistré'),
          backgroundColor: Colors.green,
        ),
      );
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    _titreController.dispose();
    _codeController.dispose();
    _fournisseurController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }
}
