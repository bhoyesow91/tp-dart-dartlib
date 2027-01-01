/// `sealed` : toutes les sous-classes doivent être dans CE fichier.
/// Le compilateur connaît donc la liste complète des cas possibles.
sealed class Resultat {}

class Succes extends Resultat {
  final String message;
  Succes(this.message);
}

class Echec extends Resultat {
  final String raison;
  Echec(this.raison);
}
