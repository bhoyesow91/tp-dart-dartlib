import 'package:gestion_mediatheque/exceptions.dart';
import 'package:gestion_mediatheque/modeles/adherent.dart';
import 'package:gestion_mediatheque/modeles/livre.dart';

/// 1. Simule un serveur : attend 2 secondes puis renvoie 3 livres.
/// `async` : la fonction renvoie un Future ; `return x` est enveloppé
/// automatiquement dans un Future.
Future<List<Livre>> chargerCatalogueDistant() async {
  print('  [serveur] requête envoyée');
  await Future.delayed(const Duration(seconds: 2));
  return [
    Livre('DOC-0101', 'Livre Distant Un', 2018, 'Auteur X', 200),
    Livre('DOC-0102', 'Livre Distant Deux', 2020, 'Auteur Y', 310),
    Livre('DOC-0103', 'Livre Distant Trois', 2022, 'Auteur Z', 150),
  ];
}

/// 3. Lève une exception si l'id est inconnu.
Future<Adherent> verifierAdherent(String id) async {
  await Future.delayed(const Duration(seconds: 1));
  if (id != 'A001') {
    throw EmpruntException('Adhérent inconnu : "$id".');
  }
  return Adherent('A001', 'Jean Exemple');
}

/// 4. Compte les exemplaires d'un site distant (valeurs fictives).
Future<int> compterExemplaires(String site, int delai) async {
  await Future.delayed(Duration(seconds: delai));
  print('  $site a répondu après $delai s');
  return delai * 10;
}

/// Données simulées : titre -> jours de retard.
const Map<String, int> _retardsSimules = {
  'Livre Exemple': 9,
  'DVD Exemple': 3,
  'Livre Test': 12,
};

/// Flux brut : un enregistrement `(titre, jours)` chaque seconde.
/// `(String, int)` est un « record » : un petit groupe de valeurs,
/// lues avec `.$1` et `.$2`.
Stream<(String, int)> retardsEnCours() async* {
  for (final entree in _retardsSimules.entries) {
    await Future.delayed(const Duration(seconds: 1));
    yield (entree.key, entree.value);
  }
}

/// 5. `async*` : la fonction renvoie un Stream. Chaque `yield` émet une valeur
/// sans terminer la fonction.
Stream<String> notificationsRetard() async* {
  await for (final r in retardsEnCours()) {
    yield 'Retard : "${r.$1}" depuis ${r.$2} jours';
  }
}

/// 6. `yield*` délègue : il émet toutes les valeurs d'un autre flux.
Stream<String> toutesNotifications() async* {
  yield 'Début';
  yield* notificationsRetard();
  yield 'Fin';
}
