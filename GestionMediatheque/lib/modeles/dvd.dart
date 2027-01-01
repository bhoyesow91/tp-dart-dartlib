import 'package:gestion_mediatheque/modeles/document.dart';
import 'package:gestion_mediatheque/modeles/empruntable.dart';

class Dvd extends Document implements Empruntable {
  final int duree; // en minutes
  bool _disponible = true;

  Dvd(super.code, super.titre, super.annee, this.duree);

  @override
  bool get estDisponible => _disponible;

  @override
  void emprunter() => _disponible = false;

  @override
  void rendre() => _disponible = true;

  @override
  String description() => 'DVD "$titre", $duree min ($annee)';

  Dvd.fromMap(Map<String, dynamic> m)
    : duree = m['duree'] as int,
      super(m['code'] as String, m['titre'] as String, m['annee'] as int);

  @override
  Map<String, dynamic> toMap() => {
    'type': 'dvd',
    'code': code,
    'titre': titre,
    'annee': annee,
    'duree': duree,
  };
}
