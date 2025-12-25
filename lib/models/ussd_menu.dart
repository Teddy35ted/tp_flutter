class UssdMenu {
  final String id;
  final String titre;
  final String code;
  final String categorie;
  final String fournisseur;
  final String? description;
  final int? simParDefaut; // 0 ou 1
  final bool estFavori;
  final DateTime dateCreation;
  final DateTime dateModification;

  UssdMenu({
    required this.id,
    required this.titre,
    required this.code,
    required this.categorie,
    required this.fournisseur,
    this.description,
    this.simParDefaut,
    required this.estFavori,
    required this.dateCreation,
    required this.dateModification,
  });

  factory UssdMenu.fromMap(Map<String, dynamic> map) {
    return UssdMenu(
      id: map['id'],
      titre: map['titre'],
      code: map['code'],
      categorie: map['categorie'],
      fournisseur: map['fournisseur'],
      description: map['description'],
      simParDefaut: map['simParDefaut'],
      estFavori: map['estFavori'] == 1,
      dateCreation: DateTime.parse(map['dateCreation']),
      dateModification: DateTime.parse(map['dateModification']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titre': titre,
      'code': code,
      'categorie': categorie,
      'fournisseur': fournisseur,
      'description': description,
      'simParDefaut': simParDefaut,
      'estFavori': estFavori ? 1 : 0,
      'dateCreation': dateCreation.toIso8601String(),
      'dateModification': dateModification.toIso8601String(),
    };
  }

  UssdMenu copyWith({
    String? titre,
    String? code,
    String? categorie,
    String? fournisseur,
    String? description,
    int? simParDefaut,
    bool? estFavori,
  }) {
    return UssdMenu(
      id: id,
      titre: titre ?? this.titre,
      code: code ?? this.code,
      categorie: categorie ?? this.categorie,
      fournisseur: fournisseur ?? this.fournisseur,
      description: description ?? this.description,
      simParDefaut: simParDefaut ?? this.simParDefaut,
      estFavori: estFavori ?? this.estFavori,
      dateCreation: dateCreation,
      dateModification: DateTime.now(),
    );
  }
}
