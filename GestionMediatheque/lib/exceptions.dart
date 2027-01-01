/// Exception de base pour tout ce qui concerne un emprunt.
/// `implements Exception` : c'est le contrat des exceptions en Dart.
class EmpruntException implements Exception {
  final String message;

  EmpruntException(this.message);

  @override
  String toString() => 'EmpruntException: $message';
}

/// Le code demandé n'existe pas dans la médiathèque.
class DocumentIntrouvableException extends EmpruntException {
  DocumentIntrouvableException(String code)
    : super('Aucun document avec le code "$code".');
}

/// L'adhérent a atteint le nombre maximal d'emprunts.
class LimiteEmpruntsException extends EmpruntException {
  LimiteEmpruntsException(String nom, int limite)
    : super('$nom a déjà atteint la limite de $limite emprunts.');
}
