import 'package:gestion_mediatheque/modeles/document.dart';

/// `T extends Document` : T peut être n'importe quel type, à condition
/// que ce soit un Document (ou une sous-classe).
class Catalogue<T extends Document> {
  final List<T> _elements = [];

  int get taille => _elements.length;

  void ajouter(T e) => _elements.add(e);

  List<T> filtrer(bool Function(T) critere) =>
      _elements.where(critere).toList();

  /// Premier élément, ou null si le catalogue est vide.
  T? premier() => _elements.firstOrNull;
}
