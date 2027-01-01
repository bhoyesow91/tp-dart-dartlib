import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:biblio_utils/biblio_utils.dart' as utils;
import 'package:gestion_mediatheque/catalogue.dart';
import 'package:gestion_mediatheque/config.dart';
import 'package:gestion_mediatheque/exceptions.dart';
import 'package:gestion_mediatheque/extensions.dart';
import 'package:gestion_mediatheque/modeles/etat_document.dart';
import 'package:gestion_mediatheque/modeles/genre.dart';
import 'package:gestion_mediatheque/modeles/resultat.dart';
import 'package:gestion_mediatheque/outils.dart';
import 'package:gestion_mediatheque/modeles/adherent.dart';
import 'package:gestion_mediatheque/modeles/bibliotheque.dart';
import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/dvd.dart';
import 'package:gestion_mediatheque/modeles/livre.dart';
import 'package:gestion_mediatheque/modeles/magazine.dart';
import 'package:gestion_mediatheque/modeles/empruntable.dart';
import 'package:gestion_mediatheque/services.dart';
import 'package:gestion_mediatheque/statistiques.dart';
import 'package:gestion_mediatheque/stockage.dart';
import 'package:intl/intl.dart';

// ---------------------------------------------------------------------------
// Démos des parties 2, 3 et 4 (on les garde pour montrer le travail)
// ---------------------------------------------------------------------------

/// Crée une médiathèque avec des données FICTIVES.
// Bibliotheque creerBibliothequeDemo() {
//   final Bibliotheque b = Bibliotheque();
//   b.ajouter(Livre('DOC-0001', 'Livre Exemple', 2001, 'Auteur A', 320));
//   b.ajouter(Magazine('DOC-0002', 'Magazine Exemple', 2020, 45));
//   b.ajouter(Dvd('DOC-0003', 'Film Exemple', 2015, 110));
//   b.ajouterAdherent(Adherent('A001', 'Jean Exemple'));
//   return b;
// }

/// Documents fictifs de démonstration.
List<Document> creerDocumentsDemo() => [
  Livre(
    'DOC-0001',
    'Livre Exemple',
    2001,
    'Auteur A',
    320,
    genre: Genre.informatique,
  ),
  Magazine('DOC-0002', 'Magazine Exemple', 2020, 45),
  Dvd('DOC-0003', 'Film Exemple', 2015, 110),
];

Resultat tenterEmprunt(Bibliotheque b, String idAdherent, String code) {
  try {
    b.emprunter(idAdherent, code);
    return Succes('Emprunt enregistré.');
  } on EmpruntException catch (e) {
    return Echec(e.message);
  }
}

/// Pose une question et renvoie le texte saisi (vide si rien).
String lireTexte(String question) {
  stdout.write('$question : ');
  return (stdin.readLineSync() ?? '').trim();
}

/// Lit un entier. Renvoie null (sans planter) si la saisie n'est pas un nombre.
int? lireEntier(String question) {
  final String saisie = lireTexte(question);
  try {
    return int.parse(saisie); // lève FormatException si ce n'est pas un nombre
  } on FormatException {
    print('"$saisie" n\'est pas un nombre valide.');
    return null;
  }
}

void demoPartie2() {
  print('\n--- Partie 2 : variables, types, opérateurs ---');

  int nbDocs = 120;
  double prix = 9.5;
  String titre = 'Dune';
  bool dispo = true;
  var annee = 1965; // type deviné : int
  dynamic x = 'texte'; // peut changer de type
  x = 42;
  print('$titre ($annee) : $nbDocs docs, dispo=$dispo, prix=$prix, x=$x');

  // Emprunt de 17 jours
  int joursEmprunt = 17;
  int retard = joursEmprunt - dureeMaxEmprunt;
  double penalite = retard * penaliteParJour;
  int semaines = retard ~/ 7;
  int reste = retard % 7;
  print('Retard : $retard j, pénalité : $penalite GNF');
  print('$semaines semaine(s) et $reste jour(s)');

  // Peut-il emprunter ?
  int nbEmprunts = 2;
  bool penaliteImpayee = false;
  bool peutEmprunter = nbEmprunts < maxEmprunts && !penaliteImpayee;
  print('Peut emprunter : $peutEmprunter');
  print('Démarrage du programme : $heureDemarrage');
}

void demoPartie3() {
  print('\n--- Partie 3 : contrôles de flux ---');
  print(niveauLecteur(0));
  print(niveauLecteur(10));
  print(niveauLecteur(11));
  print(niveauLecteur(51));
  simulerJours();
  simulerRemboursement();
}

void demoPartie4() {
  print('\n--- Partie 4 : fonctions ---');
  print(calculerPenalite(3, 500));
  print(formaterTitre());
  print(formaterTitre(titre: 'dune', majuscules: true));
  afficherFiche(code: 'DOC-0001', titre: 'Livre Exemple', annee: 2001);
  afficherFiche(code: 'DOC-0002', titre: 'Magazine Exemple');
  print(totalPages([120, 350, 89]));
  print(estEnRetard(17));

  // Fonction anonyme stockée dans une variable
  // ignore: prefer_function_declarations_over_variables
  var appliquerRemise = (double montant, double taux) {
    return montant - montant * taux / 100;
  };
  print(appliquerRemise(10000, 10));

  // Lambda passée à une fonction d'ordre supérieur (+10 %)
  appliquerATous([100, 200, 300], (m) => m * 1.10);
}

void demoPartie5() {
  print("---- Partie 5 : collections -----");
  //================ Liste ================
  List<String> titres = [
    'Voyage fictif',
    'Algorithmes Simples',
    'Nuit imaginaire',
    'Histoire Inventée',
    'Cuisine modèle',
  ];

  titres.add('Mathématiques faciles');
  titres.addAll(['Dart Flutter', 'Django/Docker']);
  titres.remove('Voyage fictif');
  titres.removeAt(0);
  print("Après suppressions : $titres");

  titres.sort();
  print('Alphabétiques : $titres');
  titres.sort((a, b) => b.length.compareTo(a.length));
  print('Par longueur decroissante : $titres');

  const genres = ['Histoire', 'Anglais', 'Informatique'];
  //genres.add('Chimie'); ERREUR a l'execution : UnsupportedError(Cannot add to an unmodifiable list)
  print('Genres : $genres');

  //============================= SET =============================
  List<String> listeAuteurs = [
    'Auteur A',
    'Auteur B',
    'Auteur C',
    'Auteur B',
    'Auteur A',
  ];
  Set<String> auteurs = listeAuteurs.toSet(); // Les doublons disparaissent
  print("Avant : ${listeAuteurs.length}, après : ${auteurs.length}"); // 5 -> 3

  bool ajoute = auteurs.add('Auteur A'); //Déjà présent : ignoré
  print('Auteur A ajouté ? $ajoute, taille = ${auteurs.length}'); //False, 3

  //========================= MAP ============================
  Map<String, int> stock = {'DOC-0001': 3, 'DOC-0002': 1};

  stock['DOC-0003'] = 5;
  stock['DOC-0001'] = 2; //Mise a jour de la cle
  stock.remove('DOC-0002');

  print('Clés : ${stock.keys}');
  print('Valeurs : ${stock.values}');
  stock.forEach((cle, valeur) {
    print('$cle -> $valeur exemplaire(s)');
  });
  print('Clé inconnue : ${stock['DOC-0091']}'); //null (pas d'erreur)

  // ======================= ITÉRATIONS =======================
  List<int> pages = [120, 350, 89, 410, 230, 75];

  // 1) for classique : on a accès à l'indice
  for (int i = 0; i < pages.length; i++) {
    print('Livre $i : ${pages[i]} pages');
  }
  // 2) for-in : le plus lisible quand l'indice ne sert pas
  for (final int p in pages) {
    print('for-in : $p');
  }
  // 3) forEach : on passe une fonction
  //ignore: avoid_function_literals_in_foreach_calls
  pages.forEach((p) => print('forEach : $p'));

  // where : GARDE les éléments qui respectent la condition
  List<int> gros = pages.where((p) => p > 200).toList();
  print('Plus de 200 pages : $gros'); // [350, 410, 230]

  // map : TRANSFORME chaque élément (1 page = 2 minutes)
  List<int> minutes = pages.map((p) => p * 2).toList();
  print('Temps de lecture (min) : $minutes');

  // reduce / fold : combine tout en une seule valeur
  int total = pages.reduce((a, b) => a + b);
  int total2 = pages.fold(0, (somme, p) => somme + p);
  print('Total : $total / $total2'); // 1274 / 1274
}

void demoPartie6() {
  print('\n--- Partie 6 : modèle objet ---');

  // List<Document> accepte les trois types : ce sont tous des Documents.
  final List<Document> docs = [
    Livre('DOC-0001', 'Livre Exemple', 2001, 'Auteur A', 320),
    Magazine('DOC-0002', 'Magazine Exemple', 2020, 45),
    Dvd('DOC-0003', 'Film Exemple', 2015, 110),
    Livre.poche('DOC-0004', 'Poche Exemple', 'Auteur B'),
  ];

  for (final Document d in docs) {
    print(d.description()); // chaque objet répond à sa manière
  }
  print('Âge du premier : ${docs[0].age} ans');
}

void demoPartie7Memoire() {
  print('\n--- Partie 7 : const et mémoire ---');

  final a = const Duration(days: 14);
  final b = const Duration(days: 14);
  print(identical(a, b)); // true : un seul objet en mémoire

  // ignore: prefer_const_constructors
  final c = Duration(days: 14);
  // ignore: prefer_const_constructors
  final d = Duration(days: 14);
  print(identical(c, d)); // false : deux objets distincts
}

void demoPartie8() {
  print('\n--- Partie 8 : enums, unions, génériques ---');

  // Enum
  final Bibliotheque b = Bibliotheque();
  b.ajouter(
    Livre(
      'L1',
      'Code Propre Exemple',
      2010,
      'Auteur A',
      300,
      genre: Genre.informatique,
    ),
  );
  b.ajouter(
    Livre(
      'L2',
      'Histoire Imaginaire',
      1999,
      'Auteur B',
      220,
      genre: Genre.histoire,
    ),
  );
  b.ajouter(
    Livre(
      'L3',
      'Voyage Stellaire',
      2021,
      'Auteur C',
      410,
      genre: Genre.scienceFiction,
    ),
  );
  b.ajouter(
    Livre('L4', 'Conte Exemple', 2015, 'Auteur D', 80, genre: Genre.jeunesse),
  );
  afficherLivresParGenre(b.livres);

  print(EtatDocument.perdu.fraisRemplacement); // 25000

  // dynamic + is
  print(b.rechercher(2010));
  print(b.rechercher('voyage'));
  print(b.rechercher(Genre.histoire));
  print(b.rechercher(3.14)); // Critère non supporté

  // sealed
  afficherResultat(Succes('Opération réussie'));
  afficherResultat(Echec('Document introuvable'));

  // Génériques
  final Catalogue<Livre> catLivres = Catalogue<Livre>();
  for (final Livre l in b.livres) {
    catLivres.ajouter(l);
  }
  // catLivres.ajouter(Dvd('D1', 'Film Exemple', 2015, 110));
  // ^ ERREUR DE COMPILATION : 'Dvd' ne peut pas être affecté à 'Livre'

  final gros = catLivres.filtrer((l) => l.nbPages > 200); // l est un Livre
  print('Livres de plus de 200 pages : ${gros.length}');
  print('Premier : ${catLivres.premier()?.titre}');

  final Catalogue<Dvd> catDvd = Catalogue<Dvd>();
  catDvd.ajouter(Dvd('D1', 'Film Exemple', 2015, 110));
  print('DVD : ${catDvd.taille}');

  final Livre recent = plusRecent(b.livres);
  print('Le plus récent : ${recent.titre} par ${recent.auteur}');
}

Future<void> demoPartie9() async {
  print('\n--- Partie 9 : asynchrone ---');

  // 1. async / await
  print('Chargement...');
  final List<Livre> livres = await chargerCatalogueDistant();
  for (final Livre l in livres) {
    print(l.description());
  }

  // 2. Ordre d'exécution : on appelle SANS await
  print('Début');
  final Future<List<Livre>> futur = chargerCatalogueDistant();
  print('Programme continue.');
  final List<Livre> recus = await futur;
  print('${recus.length} livres reçus');

  // 3. Erreur asynchrone : le try/catch entoure le await
  try {
    final Adherent a = await verifierAdherent('A999');
    print('Adhérent trouvé : ${a.nom}');
  } on EmpruntException catch (e) {
    print('Erreur : ${e.message}');
  }

  // 4. Séquentiel puis parallèle, chronométrés
  final Stopwatch sw = Stopwatch()..start();
  final int a1 = await compterExemplaires('Site A', 1);
  final int b1 = await compterExemplaires('Site B', 2);
  final int c1 = await compterExemplaires('Site C', 3);
  sw.stop();
  print(
    'Séquentiel : ${a1 + b1 + c1} exemplaires en '
    '${sw.elapsedMilliseconds} ms',
  );

  sw.reset();
  sw.start();
  final List<int> resultats = await Future.wait([
    compterExemplaires('Site A', 1),
    compterExemplaires('Site B', 2),
    compterExemplaires('Site C', 3),
  ]);
  sw.stop();
  final int total = resultats.fold(0, (somme, n) => somme + n);
  print('Parallèle : $total exemplaires en ${sw.elapsedMilliseconds} ms');

  // 5 et 6. Stream consommé avec await for
  await for (final String msg in toutesNotifications()) {
    print(msg);
  }

  // 7. Bonus : where et map sur un flux
  final Stream<String> alertes = retardsEnCours()
      .where((r) => r.$2 > 7)
      .map((r) => 'ALERTE : ${r.$1} (${r.$2} jours)');
  await for (final String alerte in alertes) {
    print(alerte);
  }
}

void demoPartie10() {
  print('\n--- Partie 10 : bibliothèques ---');

  print('Code aléatoire : ${genererCodeDocument()}');
  final List<int> pages = [120, 350, 89, 410, 230, 75];
  print('Écart-type : ${ecartType(pages).toStringAsFixed(1)}');
  print('Maximum : ${pages.reduce(max)}');

  final Livre livre = Livre(
    'DOC-0001',
    'Livre Exemple',
    2001,
    'Auteur A',
    320,
    genre: Genre.informatique,
  );
  final String json = jsonEncode(livre.toMap());
  print(json);
  final Map<String, dynamic> relu = jsonDecode(json);
  final Livre copie = Livre.fromMap(relu);
  print('Reconstruit : ${copie.description()}');

  // 10.2 : package intl
  final DateFormat format = DateFormat('dd/MM/yyyy');
  final DateTime retour = DateTime.now().add(
    const Duration(days: dureeMaxEmprunt),
  );
  print('À rendre avant le ${format.format(retour)}');
}

void demoBonus() {
  print('\n--- Bonus facultatifs ---');

  // Extension
  print('dune exemple'.capitaliser()); // Dune exemple
  print('ÉCOLE FICTIVE'.capitaliser()); // École fictive

  // Tri multicritère
  final Bibliotheque b = Bibliotheque();
  b.ajouter(
    Livre('L1', 'Zèbre Fictif', 2015, 'Auteur A', 100, genre: Genre.roman),
  );
  b.ajouter(
    Livre('L2', 'Alpha Exemple', 2015, 'Auteur B', 120, genre: Genre.roman),
  );
  b.ajouter(
    Livre('L3', 'Beta Exemple', 2010, 'Auteur C', 90, genre: Genre.roman),
  );
  b.ajouter(
    Livre(
      'L4',
      'Code Exemple',
      2020,
      'Auteur D',
      300,
      genre: Genre.informatique,
    ),
  );
  b.ajouter(
    Livre('L5', 'Atlas Fictif', 2005, 'Auteur E', 250, genre: Genre.histoire),
  );

  for (final Livre l in trierLivres(b.livres)) {
    print('${libelleGenre(l.genre)} | ${l.annee} | ${l.titre}');
  }

  // Mixin
  final Adherent marie = Adherent('A002', 'Marie Exemple');
  marie.notifier('Bienvenue à la médiathèque.');
  print('Notifications reçues : ${marie.notifications.length}');
}

void demoBiblioUtils() {
  print('\n===== Package biblio_utils =====');
  print(utils.calculerPenalite(3));
  print(utils.isbnValide('9780306406157'));
  print(utils.genererCode('DOC'));
}
// ---------------------------------------------------------------------------
// Menu principal (partie 3)
// ---------------------------------------------------------------------------

void afficherMenu() {
  print('\n===== DartLib =====');
  print('1. Lister les documents');
  print('2. Ajouter un document');
  print('3. Emprunter un document');
  print('4. Rendre un document');
  print('5. Statistiques');
  print('6. Exporter en JSON');
  print('7. Quitter');
}

Future<void> main() async {
  print('=== Bienvenue dans $nomMediatheque ===');

  // Démos : commente un seul appel pour la désactiver.
  demoPartie2();
  demoPartie3();
  demoPartie4();
  demoPartie5();
  demoPartie6();
  demoPartie7Memoire();
  demoPartie8();

  ///await demoPartie9();
  demoPartie10();
  demoBiblioUtils();
  demoBonus();

  // final Bibliotheque bibliotheque = creerBibliothequeDemo();

  final Bibliotheque bibliotheque = Bibliotheque();
  bibliotheque.ajouterAdherent(Adherent('A001', 'Jean Exemple'));

  final List<Document> charges = await chargerCatalogue();
  if (charges.isEmpty) {
    creerDocumentsDemo().forEach(bibliotheque.ajouter);
    print('Catalogue de démonstration chargé.');
  } else {
    charges.forEach(bibliotheque.ajouter);
    print('${charges.length} document(s) rechargé(s) depuis $cheminCatalogue.');
  }

  int choix; // déclarée avant la boucle pour que le while puisse la lire

  do {
    afficherMenu();
    stdout.write('Votre choix : ');
    final String? saisie = stdin.readLineSync();
    choix = int.tryParse(saisie ?? '') ?? -1;

    try {
      switch (choix) {
        case 1:
          for (final Document d in bibliotheque.documents) {
            final String statut = switch (d) {
              Empruntable(estDisponible: true) => 'disponible',
              Empruntable() => 'emprunté',
              _ => 'consultation sur place',
            };
            print('[${d.code}] ${d.description()} - $statut');
          }
        case 2:
          final String code = lireTexte('Code');
          final String titre = lireTexte('Titre').capitaliser();
          final String auteur = lireTexte('Auteur');
          final int? annee = lireEntier('Année');
          final int? pages = lireEntier('Nombre de pages');
          if (annee == null || pages == null) {
            print('Ajout annulé.');
          } else {
            bibliotheque.ajouter(Livre(code, titre, annee, auteur, pages));
            print('Livre ajouté.');
          }
        case 3:
          bibliotheque.emprunter(
            lireTexte('ID adhérent'),
            lireTexte('Code document'),
          );
          final DateTime retour = DateTime.now().add(
            const Duration(days: dureeMaxEmprunt),
          );
          print(
            'Emprunt enregistré. À rendre avant le '
            '${DateFormat('dd/MM/yyyy').format(retour)}.',
          );
        case 4:
          bibliotheque.rendre(
            lireTexte('ID adhérent'),
            lireTexte('Code document'),
          );
          print('Retour enregistré.');
        case 5:
          afficherStatistiques(bibliotheque);
        case 6:
          await sauvegarderCatalogue(bibliotheque.documents);
          print('Catalogue exporté vers $cheminCatalogue.');
        case 0:
        case 7:
          print('Au revoir !');
        default:
          print('Choix invalide');
      }
    } on DocumentIntrouvableException catch (e) {
      print('Document introuvable : ${e.message}');
    } on LimiteEmpruntsException catch (e) {
      print('Limite atteinte : ${e.message}');
    } on EmpruntException catch (e) {
      print('Emprunt impossible : ${e.message}');
    } on ArgumentError catch (e) {
      print('Valeur refusée : ${e.message}');
    } on FileSystemException catch (e) {
      print('Erreur de fichier : ${e.message}');
    } catch (e) {
      print('Erreur inattendue : $e');
    } finally {
      print('--- opération terminée ---');
    }
  } while (choix != 0 && choix != 7);
}
