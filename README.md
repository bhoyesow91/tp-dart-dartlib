A sample command-line application with an entrypoint in `bin/`, library code
in `lib/`, and example unit test in `test/`.

# TP Dart : DartLib

## Partie 1 : Mise en place
## Partie 2 : Variables, types, opérateurs
## Partie 3 : Le menu
## Partie 4 : Les fonctions
## Partie 5 : Les collections
## Partie 6 : Le modèle objet
## Partie 7 : Les erreurs
## Partie 8 : Types avancés
## Partie 9 : L'asynchrone
## Partie 10 : Bibliothèques et packages

```

Q1.1. main() est le point d'entrée : c'est la première fonction que Dart exécute.

Q1.2. Dart s'exécute sur :

mobile, desktop et serveur, par compilation native (AOT) en code machine ;
le web, par transpilation : dart compile js traduit le Dart en JavaScript pour le navigateur (WebAssembly est aussi possible).

--- Partie 2 : variables, types, opérateurs ---
Dune (1965) : 120 docs, dispo=true, prix=9.5, x=42
Retard : 3 j, pénalité : 1500.0 GNF
0 semaine(s) et 3 jour(s)
Peut emprunter : true
Démarrage du programme : 2026-12-28 21:45:57.440049

Q2.1. const exige une valeur connue à la compilation. DateTime.now() dépend du moment de l'exécution, donc seul final convient.

Q2.2. var fixe le type à la première affectation. dynamic accepte n'importe quel type à tout moment.

var a = 5; a = 'texte'; → erreur.
dynamic b = 5; b = 'texte'; → compile.
Avec dynamic, le compilateur ne te protège plus, donc il faut l'éviter.

--- Partie 3 : contrôles de flux ---
Nouveau lecteur
Lecteur occasionnel
Lecteur régulier
Grand lecteur
Jour 1
Jour 2
Jour 3
Jour 4
Jour 5
Jour 6
Jour 8
Jour 9
Jour 10
Jour 11
Jour 12
Jour 13
Durée maximale dépassée : arrêt.
Reste dû : 6500.0 GNF
Reste dû : 4500.0 GNF
Reste dû : 2500.0 GNF
Reste dû : 500.0 GNF
Reste dû : 0.0 GNF

--- Partie 4 : fonctions ---
1500.0
Sans titre
DUNE
[DOC-0001] Livre Exemple (2001)
[DOC-0002] Magazine Exemple (année inconnue)
559
true
9000.0
100.00 -> 110.00
200.00 -> 220.00
300.00 -> 330.00

Q4. L'appel est lisible : afficherFiche(code: 'A1', titre: 'X') se comprend sans ouvrir la fonction, alors que f('A1', 'X', 2001, true) est cryptique.
L'ordre est libre.
Les paramètres optionnels ont des valeurs par défaut.
Avec required, le compilateur oblige à fournir les valeurs indispensables. On peut aussi ajouter de nouveaux paramètres sans casser les anciens appels.


---- Partie 5 : collections -----
Après suppressions : [Nuit imaginaire, Histoire Inventée, Cuisine modèle, Mathématiques faciles, Dart Flutter, Django/Docker]
Alphabétiques : [Cuisine modèle, Dart Flutter, Django/Docker, Histoire Inventée, Mathématiques faciles, Nuit imaginaire]
Par longueur decroissante : [Mathématiques faciles, Histoire Inventée, Nuit imaginaire, Cuisine modèle, Django/Docker, Dart Flutter]
Genres : [Histoire, Anglais, Informatique]
Avant : 5, après : 3
Auteur A ajouté ? false, taille = 3
Clés : (DOC-0001, DOC-0003)
Valeurs : (2, 5)
DOC-0001 -> 2 exemplaire(s)
DOC-0003 -> 5 exemplaire(s)
Clé inconnue : null
Livre 0 : 120 pages
Livre 1 : 350 pages
Livre 2 : 89 pages
Livre 3 : 410 pages
Livre 4 : 230 pages
Livre 5 : 75 pages
for-in : 120
for-in : 350
for-in : 89
for-in : 410
for-in : 230
for-in : 75
forEach : 120
forEach : 350
forEach : 89
forEach : 410
forEach : 230
forEach : 75
Plus de 200 pages : [350, 410, 230]
Temps de lecture (min) : [240, 700, 178, 820, 460, 150]
Total : 1274 / 1274

--- Partie 6 : modèle objet ---
Livre "Livre Exemple" de Auteur A, 320 pages (2001)
Magazine "Magazine Exemple" n°45 (2020)
DVD "Film Exemple", 110 min (2015)
Livre "Poche Exemple" de Auteur B, 150 pages (2026)
Âge du premier : 25 ans

Q6.1. Document est abstraite : elle contient description() sans corps, donc elle est incomplète. Dart refuse de créer un objet à moitié défini. Elle sert de modèle commun à ses sous-classes.

Q6.2. extends hérite du code du parent, et on n'a droit qu'à un seul parent. implements signe un contrat : on promet de redéfinir tous les membres de l'interface, sans rien hériter, et on peut en implémenter plusieurs.

Q6.3. Le _ rend un membre privé au niveau du fichier (la bibliothèque), pas de la classe.



--- Partie 7 : const et mémoire ---
true
false

Q7.1. Un catch (e) {} vide avale l'erreur : le programme continue comme si de rien n'était, avec des données peut-être fausses, et personne ne saura jamais ce qui s'est passé. Le bug devient invisible et très difficile à retrouver. Il faut au minimum afficher ou journaliser l'erreur, ou la relancer avec rethrow. Et on n'attrape que ce qu'on sait traiter.

Q7.2.

Une Exception signale une situation prévisible au runtime, dont le programme peut se remettre (fichier absent, saisie invalide, FormatException). On l'attrape et on la traite.
Une Error signale un bug du programmeur (RangeError, StateError, TypeError, ArgumentError…) ou un problème grave (mémoire épuisée). Normalement on ne l'attrape pas : on corrige le code.

Dans ce projet, ArgumentError est une Error et on la capte tout de même, parce qu'elle vient d'une saisie. Une conception plus pure lèverait une exception personnalisée (AnneeInvalideException) pour une donnée utilisateur invalide. Tu peux le proposer en commentaire dans ton README.

Q7.3.

Le garbage collector est un mécanisme automatique qui récupère la mémoire des objets devenus inaccessibles (plus aucune variable ne les référence). Tu n'as pas à libérer la mémoire toi-même.
const crée l'objet une seule fois à la compilation, et toutes les occurrences identiques partagent la même instance. Il y a moins d'objets à créer, à stocker et à nettoyer.


--- Partie 8 : enums, unions, génériques ---
Roman : 0
Science-fiction : 1
Histoire : 1
Informatique : 1
Jeunesse : 1
50000
1 résultat(s) pour l'année 2010 : Code Propre Exemple
1 résultat(s) pour "voyage" : Voyage Stellaire
1 résultat(s) pour le genre histoire : Histoire Imaginaire
Critère non supporté
SUCCÈS : Opération réussie
ÉCHEC : Document introuvable
Livres de plus de 200 pages : 3
Premier : Code Propre Exemple
DVD : 1
Le plus récent : Voyage Stellaire par Auteur C

--- Partie 9 : asynchrone ---
Chargement...
  [serveur] requête envoyée
Livre "Livre Distant Un" de Auteur X, 200 pages (2018)
Livre "Livre Distant Deux" de Auteur Y, 310 pages (2020)
Livre "Livre Distant Trois" de Auteur Z, 150 pages (2022)
Début
  [serveur] requête envoyée
Programme continue.
3 livres reçus
Erreur : Adhérent inconnu : "A999".
  Site A a répondu après 1 s
  Site B a répondu après 2 s
  Site C a répondu après 3 s
Séquentiel : 60 exemplaires en 6028 ms
  Site A a répondu après 1 s
  Site B a répondu après 2 s
  Site C a répondu après 3 s
Parallèle : 60 exemplaires en 3013 ms
Début
Retard : "Livre Exemple" depuis 9 jours
Retard : "DVD Exemple" depuis 3 jours
Retard : "Livre Test" depuis 12 jours
Fin
ALERTE : Livre Exemple (9 jours)
ALERTE : Livre Test (12 jours)

Q9.1. Ordre des affichages de la question 2.

Début s'affiche tout de suite.
L'appel chargerCatalogueDistant() démarre. Le code d'une fonction async s'exécute normalement jusqu'au premier await. C'est pourquoi [serveur] requête envoyée s'affiche immédiatement.
Au await Future.delayed(...), la fonction se met en pause et rend la main à l'appelant, qui n'attend pas, puisqu'on n'a pas écrit await devant l'appel.
Programme continue. s'affiche.
Deux secondes plus tard, le Future se termine avec ses résultats.

Le point clé : sans await, l'appelant continue sans attendre, et ce qui est lent finit plus tard.

Q9.2. Durées.

Séquentielle : environ 6 s. Chaque await attend la fin de l'appel avant de lancer le suivant, donc 1 + 2 + 3.
Future.wait : environ 3 s. Les trois appels sont lancés ensemble, et Future.wait attend le plus lent. La durée vaut le maximum des délais, pas leur somme.

Q9.3a. Future ou Stream ? Un Future fournit une seule valeur future (ou une erreur). Un Stream fournit zéro, une ou plusieurs valeurs réparties dans le temps. Exemple : le résultat d'un téléchargement (Future), ou les messages d'un chat en direct (Stream).

Q9.3b. async ou async* ?

async : la fonction renvoie un Future<T> et produit une valeur avec return.
async* : la fonction renvoie un Stream<T> et produit plusieurs valeurs avec yield, sans se terminer à chaque fois.


--- Partie 10 : bibliothèques ---
Code aléatoire : DOC-8795
Écart-type : 129.7
Maximum : 410
{"type":"livre","code":"DOC-0001","titre":"Livre Exemple","annee":2001,"auteur":"Auteur A","nbPages":320,"genre":"informatique"}
Reconstruit : Livre "Livre Exemple" de Auteur A, 320 pages (2001)
3 document(s) rechargé(s) depuis data/catalogue.json.

### Avertissements de `dart pub publish --dry-run`

1. **LICENSE manquant** : corrigé en ajoutant un fichier `LICENSE` (licence MIT).
2. **Modifications non enregistrées dans Git** : corrigé en faisant un `git commit`.

Résultat après corrections : ...

--- Bonus facultatifs ---
Dune exemple
École fictive
Histoire | 2005 | Atlas Fictif
Informatique | 2020 | Code Exemple
Roman | 2010 | Beta Exemple
Roman | 2015 | Alpha Exemple
Roman | 2015 | Zèbre Fictif
[Notification pour Marie Exemple] Bienvenue à la médiathèque.
Notifications reçues : 1

```

## Lancer le projet

```
cd GestionMediatheque
dart pub get
dart run
```

Tests du package :

```
cd biblio_utils
dart test
```