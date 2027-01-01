/// Ajoute la capacité de recevoir des notifications.
mixin Notifiable {
  /// La classe qui utilise ce mixin DOIT fournir un nom
  /// (pour Adherent, le champ `nom` suffit).
  String get nom;

  final List<String> _notifications = [];

  List<String> get notifications => List.unmodifiable(_notifications);

  /// Simule l'envoi (dans un vrai logiciel : SMS, courriel...).
  void notifier(String message) {
    _notifications.add(message);
    print('[Notification pour $nom] $message');
  }
}
