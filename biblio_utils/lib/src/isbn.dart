/// Vérifie un ISBN-13 : 13 chiffres dont la somme pondérée 1-3-1-3...
/// est un multiple de 10. Les tirets et espaces sont ignorés.
bool isbnValide(String isbn) {
  final String propre = isbn.replaceAll(RegExp(r'[\s-]'), '');
  if (!RegExp(r'^\d{13}$').hasMatch(propre)) return false;

  int somme = 0;
  for (int i = 0; i < 13; i++) {
    final int chiffre = int.parse(propre[i]);
    somme += chiffre * (i.isEven ? 1 : 3);
  }
  return somme % 10 == 0;
}
