import 'package:gestion_mediatheque/modeles/bibliotheque.dart';
import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/dvd.dart';
import 'package:gestion_mediatheque/modeles/empruntable.dart';
import 'package:gestion_mediatheque/modeles/livre.dart';
import 'package:gestion_mediatheque/modeles/magazine.dart';

void afficherStatistiques(Bibliotheque bibliotheque) {
  final List<Document> docs = bibliotheque.documents;
  if (docs.isEmpty) {
    print('Aucun document dans la médiathèque.');
    return;
  }

  // 1. Documents par type : on compte avec une Map
  final Map<String, int> parType = {};
  for (final Document d in docs) {
    final String type = switch (d) {
      Livre() => 'Livres',
      Magazine() => 'Magazines',
      Dvd() => 'DVD',
      _ => 'Autres',
    };
    parType[type] = (parType[type] ?? 0) + 1;
  }
  print('--- Documents par type ---');
  for (final MapEntry<String, int> e in parType.entries) {
    print('${e.key} : ${e.value}');
  }

  // 2. Taux d'emprunt : parmi les documents empruntables seulement
  final List<Empruntable> empruntables = docs.whereType<Empruntable>().toList();
  final int empruntes = empruntables.where((e) => !e.estDisponible).length;
  print('--- Taux d\'emprunt ---');
  if (empruntables.isEmpty) {
    print('Aucun document empruntable.');
  } else {
    final double taux = empruntes / empruntables.length * 100;
    print(
      '${taux.toStringAsFixed(1)} % '
      '($empruntes emprunté(s) sur ${empruntables.length})',
    );
  }

  // 3. Top 3 des auteurs : Map + tri
  final Map<String, int> parAuteur = {};
  for (final Livre l in bibliotheque.livres) {
    parAuteur[l.auteur] = (parAuteur[l.auteur] ?? 0) + 1;
  }
  final List<MapEntry<String, int>> classement = parAuteur.entries.toList()
    ..sort((a, b) => b.value.compareTo(a.value));

  print('--- Top 3 des auteurs ---');
  for (final MapEntry<String, int> e in classement.take(3)) {
    print('${e.key} : ${e.value} livre(s)');
  }
}
