import 'package:gestion_mediatheque/modeles/adherent.dart';
import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/empruntable.dart';
import 'package:gestion_mediatheque/config.dart';
import 'package:gestion_mediatheque/exceptions.dart';
import 'package:gestion_mediatheque/modeles/genre.dart';
import 'package:gestion_mediatheque/modeles/livre.dart';

class Bibliotheque {
  final Map<String, Document> _documents = {}; // code -> document
  final Map<String, Adherent> _adherents = {}; // id -> adhérent

  void ajouter(Document d) => _documents[d.code] = d;

  void ajouterAdherent(Adherent a) => _adherents[a.id] = a;

  List<Document> get documents => _documents.values.toList();

  List<Document> rechercherParTitre(String texte) {
    final String recherche = texte.toLowerCase();
    return _documents.values
        .where((d) => d.titre.toLowerCase().contains(recherche))
        .toList();
  }

  /// Lève une exception si l'emprunt est impossible. Ne renvoie rien :
  /// si on arrive à la fin sans erreur, c'est que ça a marché.
  void emprunter(String idAdherent, String codeDocument) {
    final Adherent? adherent = _adherents[idAdherent];
    if (adherent == null) {
      throw EmpruntException('Adhérent inconnu : "$idAdherent".');
    }

    final Document? doc = _documents[codeDocument];
    if (doc == null) {
      throw DocumentIntrouvableException(codeDocument);
    }

    if (doc case final Empruntable e) {
      if (!e.estDisponible) {
        throw EmpruntException('"${doc.titre}" est déjà emprunté.');
      }
      if (adherent.nbEmprunts >= maxEmprunts) {
        throw LimiteEmpruntsException(adherent.nom, maxEmprunts);
      }
      if (!adherent.peutEmprunter()) {
        throw EmpruntException('${adherent.nom} a une pénalité impayée.');
      }
      e.emprunter();
      adherent.enregistrerEmprunt(doc);
      adherent.notifier('Vous avez emprunté "${doc.titre}".');
      return;
    }

    // Arrivé ici : le document n'est pas Empruntable (un magazine).
    throw EmpruntException('"${doc.titre}" n\'est pas empruntable.');
  }

  void rendre(String idAdherent, String codeDocument) {
    final Adherent? adherent = _adherents[idAdherent];
    if (adherent == null) {
      throw EmpruntException('Adhérent inconnu : "$idAdherent".');
    }

    final Document? doc = _documents[codeDocument];
    if (doc == null) {
      throw DocumentIntrouvableException(codeDocument);
    }

    if (!adherent.aEmprunte(codeDocument)) {
      throw EmpruntException(
        '${adherent.nom} n\'a pas emprunté "${doc.titre}".',
      );
    }

    if (doc case final Empruntable e) {
      e.rendre();
      adherent.retirerEmprunt(codeDocument);
      adherent.notifier('Vous avez rendu "${doc.titre}".');
    }
  }

  List<Livre> get livres => _documents.values.whereType<Livre>().toList();

  String rechercher(dynamic critere) {
    if (critere is int) {
      final r = _documents.values.where((d) => d.annee == critere).toList();
      return _formater('l\'année $critere', r);
    } else if (critere is String) {
      return _formater('"$critere"', rechercherParTitre(critere));
    } else if (critere is Genre) {
      final r = livres.where((l) => l.genre == critere).toList();
      return _formater('le genre ${critere.name}', r);
    }
    return 'Critère non supporté';
  }

  String _formater(String libelle, List<Document> r) {
    if (r.isEmpty) return 'Aucun résultat pour $libelle.';
    final String titres = r.map((d) => d.titre).join(', ');
    return '${r.length} résultat(s) pour $libelle : $titres';
  }
}
