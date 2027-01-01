/// Contrat : tout ce qui peut être emprunté doit offrir ces trois membres.
/// Une interface ne contient AUCUN code, seulement des promesses.
abstract interface class Empruntable {
  bool get estDisponible;
  void emprunter();
  void rendre();
}
