extension StringOutils on String {
  /// 'dUNE exemple' -> 'Dune exemple'
  String capitaliser() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
}
