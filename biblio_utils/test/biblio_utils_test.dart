import 'package:biblio_utils/biblio_utils.dart';
import 'package:test/test.dart';

void main() {
  group('calculerPenalite', () {
    test('3 jours à 500 GNF = 1500', () {
      expect(calculerPenalite(3), 1500.0);
    });
    test('aucun retard = aucune pénalité', () {
      expect(calculerPenalite(0), 0.0);
    });
    test('tarif personnalisé', () {
      expect(calculerPenalite(2, tarif: 1000), 2000.0);
    });
    test('un tarif négatif est refusé', () {
      expect(() => calculerPenalite(2, tarif: -1), throwsArgumentError);
    });
  });

  group('isbnValide', () {
    test('ISBN-13 correct', () {
      expect(isbnValide('9780306406157'), isTrue);
    });
    test('tirets ignorés', () {
      expect(isbnValide('978-0-306-40615-7'), isTrue);
    });
    test('somme de contrôle fausse', () {
      expect(isbnValide('9780306406158'), isFalse);
    });
    test('mauvaise longueur', () {
      expect(isbnValide('12345'), isFalse);
    });
    test('lettres refusées', () {
      expect(isbnValide('97803064061AB'), isFalse);
    });
  });

  group('genererCode', () {
    test('format PREFIXE-NNNN', () {
      expect(genererCode('DOC'), matches(RegExp(r'^DOC-\d{4}$')));
    });
    test('un préfixe vide est refusé', () {
      expect(() => genererCode(''), throwsArgumentError);
    });
  });
}
