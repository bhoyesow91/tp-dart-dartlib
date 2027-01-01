/// Modèle commun à tous les documents. Abstraite : on ne peut pas écrire
/// `Document()`, on crée un Livre, un Magazine ou un Dvd.
abstract class Document {
  final String _code; // privé : invisible hors de ce fichier
  String titre;
  int _annee;

  Document(this._code, this.titre, int annee) : _annee = _verifierAnnee(annee);

  /// Getter : lecture seule du code (pas de setter, donc non modifiable).
  String get code => _code;

  int get annee => _annee;

  /// Setter : on peut écrire `doc.annee = 2005`, mais la valeur est contrôlée.
  set annee(int valeur) => _annee = _verifierAnnee(valeur);

  /// Getter calculé : n'est pas stocké, il est recalculé à chaque lecture.
  int get age => DateTime.now().year - _annee;

  /// Méthode abstraite : pas de corps. Chaque sous-classe DOIT la définir.
  String description();

  /// Refuse une année future ou antérieure à 1450.
  static int _verifierAnnee(int annee) {
    if (annee < 1450 || annee > DateTime.now().year) {
      throw ArgumentError('Année invalide : $annee');
    }
    return annee;
  }

  /// Chaque sous-classe sait se convertir en Map (pour le JSON).
  Map<String, dynamic> toMap();
}
