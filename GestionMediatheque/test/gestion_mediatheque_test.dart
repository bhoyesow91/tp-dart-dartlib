import 'package:gestion_mediatheque/outils.dart';
import 'package:test/test.dart';

void main() {
  test('pénalité pour 3 jours de retard', () {
    expect(calculerPenalite(3, 500), 1500.0);
  });

  test('aucune pénalité sans retard', () {
    expect(calculerPenalite(0, 500), 0.0);
  });

  test('niveau du lecteur', () {
    expect(niveauLecteur(0), 'Nouveau lecteur');
    expect(niveauLecteur(51), 'Grand lecteur');
  });
}
