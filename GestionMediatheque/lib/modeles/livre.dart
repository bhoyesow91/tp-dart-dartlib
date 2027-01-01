import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/empruntable.dart';
import 'package:gestion_mediatheque/modeles/genre.dart';

class Livre extends Document implements Empruntable {
  final String auteur;
  final int nbPages;
  final Genre genre;
  bool _disponible = true;

  Livre(
    super.code,
    super.titre,
    super.annee,
    this.auteur,
    this.nbPages, {
    this.genre = Genre.roman,
  });

  Livre.poche(
    String code,
    String titre,
    this.auteur, {
    this.genre = Genre.roman,
  }) : nbPages = 150,
       super(code, titre, DateTime.now().year);

  Livre.fromMap(Map<String, dynamic> m)
    : auteur = m['auteur'] as String,
      nbPages = m['nbPages'] as int,
      genre = Genre.values.byName(m['genre'] as String? ?? 'roman'),
      super(m['code'] as String, m['titre'] as String, m['annee'] as int);

  @override
  bool get estDisponible => _disponible;

  @override
  void emprunter() => _disponible = false;

  @override
  void rendre() => _disponible = true;

  @override
  String description() => 'Livre "$titre" de $auteur, $nbPages pages ($annee)';

  @override
  Map<String, dynamic> toMap() => {
    'type': 'livre',
    'code': code,
    'titre': titre,
    'annee': annee,
    'auteur': auteur,
    'nbPages': nbPages,
    'genre': genre.name,
  };
}
