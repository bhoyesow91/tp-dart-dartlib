import 'dart:math';

import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/genre.dart';
import 'package:gestion_mediatheque/modeles/livre.dart';
import 'package:gestion_mediatheque/modeles/resultat.dart';

import 'config.dart';

// ---------------------------------------------------------------------------
// Partie 3 : contrôles de flux
// ---------------------------------------------------------------------------

/// Renvoie le niveau d'un lecteur selon son nombre d'emprunts.
String niveauLecteur(int nbEmprunts) {
  if (nbEmprunts == 0) {
    return 'Nouveau lecteur';
  } else if (nbEmprunts <= 10) {
    return 'Lecteur occasionnel';
  } else if (nbEmprunts <= 50) {
    return 'Lecteur régulier';
  } else {
    return 'Grand lecteur';
  }
}

/// Affiche les jours 1 à 20 d'un emprunt.
/// Saute les dimanches (`continue`) et s'arrête au-delà de la durée max (`break`).
void simulerJours() {
  for (int jour = 1; jour <= 20; jour++) {
    if (jour > dureeMaxEmprunt) {
      print('Durée maximale dépassée : arrêt.');
      break;
    }
    if (jour % 7 == 0) {
      continue;
    }
    print('Jour $jour');
  }
}

/// Simule le remboursement d'une pénalité de 8500 GNF par versements de 2000 GNF.
void simulerRemboursement() {
  double reste = 8500;
  const double versement = 2000;

  while (reste > 0) {
    reste -= versement;
    if (reste < 0) reste = 0;
    print('Reste dû : $reste GNF');
  }
}

// ---------------------------------------------------------------------------
// Partie 4 : fonctions
// ---------------------------------------------------------------------------

/// Paramètres positionnels : l'ordre des arguments est imposé.
double calculerPenalite(int joursRetard, double tarifJour) {
  if (joursRetard <= 0) return 0;
  return joursRetard * tarifJour;
}

/// Paramètres nommés avec valeurs par défaut : tout est optionnel.
String formaterTitre({String titre = 'Sans titre', bool majuscules = false}) {
  return majuscules ? titre.toUpperCase() : titre;
}

/// Paramètres nommés obligatoires. `annee` est facultatif et peut être null.
void afficherFiche({required String code, required String titre, int? annee}) {
  final String anneeTexte = annee?.toString() ?? 'année inconnue';
  print('[$code] $titre ($anneeTexte)');
}

/// Reçoit une liste et renvoie le total des pages.
int totalPages(List<int> pagesParLivre) {
  int total = 0;
  for (final int pages in pagesParLivre) {
    total += pages;
  }
  return total;
}

/// Fonction fléchée : une seule expression.
bool estEnRetard(int joursEmprunt) => joursEmprunt > dureeMaxEmprunt;

/// Fonction d'ordre supérieur : reçoit une autre fonction en paramètre.
void appliquerATous(List<double> montants, double Function(double) operation) {
  for (final double m in montants) {
    print('${m.toStringAsFixed(2)} -> ${operation(m).toStringAsFixed(2)}');
  }
}

String libelleGenre(Genre g) {
  return switch (g) {
    Genre.roman => 'Roman',
    Genre.scienceFiction => 'Science-fiction',
    Genre.histoire => 'Histoire',
    Genre.informatique => 'Informatique',
    Genre.jeunesse => 'Jeunesse',
  };
}

void afficherLivresParGenre(List<Livre> livres) {
  for (final Genre g in Genre.values) {
    final int n = livres.where((l) => l.genre == g).length;
    print('${libelleGenre(g)} : $n');
  }
}

void afficherResultat(Resultat r) {
  switch (r) {
    case Succes(:final message):
      print('SUCCÈS : $message');
    case Echec(:final raison):
      print('ÉCHEC : $raison');
  }
}

T plusRecent<T extends Document>(List<T> docs) {
  if (docs.isEmpty) throw ArgumentError('La liste est vide.');
  return docs.reduce((a, b) => a.annee >= b.annee ? a : b);
}

/// Génère un code du type DOC-0427.
String genererCodeDocument() {
  final int n = Random().nextInt(10000); // 0 à 9999 (10000 exclu)
  return 'DOC-${n.toString().padLeft(4, '0')}';
}

/// Écart-type (population) : racine de la moyenne des carrés des écarts.
double ecartType(List<int> valeurs) {
  if (valeurs.isEmpty) return 0;
  final double moyenne = valeurs.fold(0, (s, v) => s + v) / valeurs.length;
  final double variance =
      valeurs.map((v) => pow(v - moyenne, 2)).fold<double>(0, (s, v) => s + v) /
      valeurs.length;
  return sqrt(variance);
}

/// Tri multicritère : genre, puis année, puis titre.
/// Renvoie une COPIE : la liste d'origine n'est pas modifiée.
List<Livre> trierLivres(List<Livre> livres) {
  final List<Livre> copie = List<Livre>.of(livres);
  copie.sort((a, b) {
    int resultat = libelleGenre(a.genre).compareTo(libelleGenre(b.genre));
    if (resultat != 0) return resultat;

    resultat = a.annee.compareTo(b.annee);
    if (resultat != 0) return resultat;

    return a.titre.toLowerCase().compareTo(b.titre.toLowerCase());
  });
  return copie;
}
