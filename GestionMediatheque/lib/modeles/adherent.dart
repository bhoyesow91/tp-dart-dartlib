import 'package:gestion_mediatheque/config.dart';
import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/notifiable.dart';

class Adherent with Notifiable {
  final String id;
  @override
  String nom;
  double penaliteImpayee = 0;
  final List<Document> _emprunts =
      []; // privée : personne ne la modifie à la main

  Adherent(this.id, this.nom);

  int get nbEmprunts => _emprunts.length;

  /// Vue en lecture seule : on peut regarder, pas modifier.
  List<Document> get emprunts => List.unmodifiable(_emprunts);

  /// Utilise la constante de config.dart (partie 2).
  bool peutEmprunter() => nbEmprunts < maxEmprunts && penaliteImpayee == 0;

  bool aEmprunte(String code) => _emprunts.any((d) => d.code == code);

  void enregistrerEmprunt(Document d) => _emprunts.add(d);

  void retirerEmprunt(String code) =>
      _emprunts.removeWhere((d) => d.code == code);
}
