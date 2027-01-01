import 'package:gestion_mediatheque/modeles/document.dart';

/// Consultable sur place uniquement : il n'implémente PAS Empruntable.
class Magazine extends Document {
  final int numero;

  Magazine(super.code, super.titre, super.annee, this.numero);

  @override
  String description() => 'Magazine "$titre" n°$numero ($annee)';

  Magazine.fromMap(Map<String, dynamic> m)
    : numero = m['numero'] as int,
      super(m['code'] as String, m['titre'] as String, m['annee'] as int);

  @override
  Map<String, dynamic> toMap() => {
    'type': 'magazine',
    'code': code,
    'titre': titre,
    'annee': annee,
    'numero': numero,
  };
}
