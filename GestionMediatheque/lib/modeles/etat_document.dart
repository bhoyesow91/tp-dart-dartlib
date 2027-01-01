enum EtatDocument {
  neuf(0),
  bon(0),
  abime(20000),
  perdu(50000);

  final int fraisRemplacement; // en GNF
  const EtatDocument(this.fraisRemplacement);
}
