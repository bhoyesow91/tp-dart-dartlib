import 'dart:math';

/// Génère un code du type `PREFIXE-0427`.
/// Lève une [ArgumentError] si [prefixe] est vide.
String genererCode(String prefixe) {
  if (prefixe.trim().isEmpty) {
    throw ArgumentError('Le préfixe ne doit pas être vide.');
  }
  final int n = Random().nextInt(10000);
  return '$prefixe-${n.toString().padLeft(4, '0')}';
}
