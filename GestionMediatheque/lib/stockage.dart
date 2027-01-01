import 'dart:convert';
import 'dart:io';

import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/dvd.dart';
import 'package:gestion_mediatheque/modeles/livre.dart';
import 'package:gestion_mediatheque/modeles/magazine.dart';

/// Chemin relatif au dossier d'où l'on lance `dart run` (la racine du projet).
const String cheminCatalogue = 'data/catalogue.json';

/// Liste de documents -> texte JSON.
String exporterEnJson(List<Document> docs) =>
    jsonEncode(docs.map((d) => d.toMap()).toList());

/// Reconstruit le bon objet selon le champ 'type'.
Document documentDepuisMap(Map<String, dynamic> m) {
  return switch (m['type']) {
    'livre' => Livre.fromMap(m),
    'magazine' => Magazine.fromMap(m),
    'dvd' => Dvd.fromMap(m),
    _ => throw FormatException('Type de document inconnu : ${m['type']}'),
  };
}

/// Texte JSON -> liste de documents. Lève FormatException si le texte est invalide.
List<Document> importerDepuisJson(String json) {
  final dynamic decode = jsonDecode(json);
  if (decode is! List) {
    throw const FormatException('Le JSON doit contenir une liste.');
  }
  return decode
      .map<Document>((e) => documentDepuisMap(e as Map<String, dynamic>))
      .toList();
}

/// Écrit le catalogue dans le fichier (crée le dossier data/ si besoin).
Future<void> sauvegarderCatalogue(
  List<Document> docs, {
  String chemin = cheminCatalogue,
}) async {
  final File fichier = File(chemin);
  await fichier.parent.create(recursive: true);
  await fichier.writeAsString(exporterEnJson(docs));
}

/// Recharge le catalogue. Renvoie une liste vide si le fichier n'existe pas
/// ou s'il est corrompu.
Future<List<Document>> chargerCatalogue({
  String chemin = cheminCatalogue,
}) async {
  final File fichier = File(chemin);
  if (!await fichier.exists()) {
    return [];
  }
  try {
    return importerDepuisJson(await fichier.readAsString());
  } on FormatException catch (e) {
    print(
      'Fichier corrompu (${e.message}) : démarrage avec un catalogue vide.',
    );
    return [];
  } catch (e) {
    print('Données invalides dans le fichier ($e) : catalogue vide.');
    return [];
  }
}
