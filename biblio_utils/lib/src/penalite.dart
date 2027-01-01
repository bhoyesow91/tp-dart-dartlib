/// Calcule la pénalité de retard : [joursRetard] x [tarif].
///
/// Renvoie 0 s'il n'y a pas de retard. Lève une [ArgumentError]
/// si [tarif] est négatif.
double calculerPenalite(int joursRetard, {double tarif = 500}) {
  if (tarif < 0) {
    throw ArgumentError('Le tarif ne peut pas être négatif : $tarif');
  }
  if (joursRetard <= 0) return 0;
  return joursRetard * tarif;
}
