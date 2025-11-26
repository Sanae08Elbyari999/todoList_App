Réponses aux questions - TP3 Todo List
Section 2 - main.dart
1. Rôle de la fonction main()
La fonction main() est le point d'entrée de toute application Dart/Flutter. Elle est exécutée en premier lors du lancement de l'app. C'est le point de départ de l'exécution du programme.

2. Rôle de runApp()
runApp() initialise l'application Flutter et attache le widget racine à l'écran. Elle configure le moteur de rendu Flutter et démarre le cycle de vie de l'application.

3. Que représente MaterialApp?
MaterialApp est un widget qui encapsule toute l'application et fournit les fonctionnalités Material Design (thèmes, navigation, routes, etc.). Il sert de conteneur principal pour l'application.

4. Que représente home?
home est la propriété de MaterialApp qui définit l'écran principal affiché au lancement de l'application. C'est le premier widget visible pour l'utilisateur.

Section 3 - Tasks Widget
1. Pourquoi Tasks hérite de StatefulWidget?
Tasks hérite de StatefulWidget car la liste des tâches peut changer (ajout, suppression, modification), donc l'état du widget doit pouvoir être mis à jour dynamiquement.

2. Rôle de createState()
createState() crée l'objet State associé au StatefulWidget. Elle retourne une instance de la classe _TasksState qui gérera l'état mutable du widget.

3. Pourquoi créer _TasksState?
_TasksState est une classe séparée qui gère l'état mutable du widget, suivant le principe de séparation entre configuration (widget immuable) et état (state mutable). Cela permet une meilleure organisation et gestion du cycle de vie.

4. Rôle de build()
build() décrit comment afficher le widget en fonction de son état actuel. Elle retourne un arbre de widgets qui sera rendu à l'écran. Cette méthode est appelée à chaque fois que l'état change.

Section 4 - Modèle Task
1. Signification de id = uuid.v4()
Cette instruction génère un identifiant unique (UUID version 4) lors de la création de chaque instance de Task. Cela garantit que chaque tâche a un ID unique sans avoir besoin d'une base de données.

2. Pourquoi les propriétés sont final?
Les propriétés sont déclarées final pour rendre les instances de Task immuables. Cela signifie qu'une fois créée, une tâche ne peut pas être modifiée. On doit créer une nouvelle instance si on veut "modifier" une tâche.

Avantages :

Sécurité : pas de modification accidentelle

Performance : meilleure optimisation par Flutter

Prévisibilité : comportement constant dans l'application

Section 5 - TasksList
1. Pourquoi StatelessWidget?
TasksList est StatelessWidget car il ne gère pas d'état interne - il se contente d'afficher la liste des tâches qu'il reçoit en paramètre. C'est un widget de présentation pur.

2. Rôle de la flèche =>
La flèche => est utilisée pour les fonctions fléchées (arrow functions), une syntaxe concise pour les fonctions qui retournent une seule expression.

3. Réécriture sans =>
dart
itemBuilder: (ctx, index) {
  return Text(tasks[index].title);
}
Section 7 - TaskItem
1. Rôle de la widget Card
La widget Card fournit un conteneur avec un effet d'élévation visuel (ombre) qui donne une apparence Material Design. Elle est idéale pour afficher des éléments de liste avec un style cohérent.

Section 8 - Thème et AppBar
1. Rôle de ThemeData et AppBarTheme
ThemeData : Définit le thème visuel global de l'application (couleurs, typographie, etc.)

AppBarTheme : Personnalise spécifiquement l'apparence des AppBars dans l'application

2. Rôle de onPressed()
La méthode onPressed() définit l'action à exécuter quand l'utilisateur appuie sur le bouton. C'est un callback qui se déclenche au clic.

3. Pourquoi avons-nous ajouté {} initialement ?
Les {} représentent une fonction vide. Cela nous permet de tester l'interface graphique sans implémenter immédiatement la fonctionnalité.

4. Rôle de showModalBottomSheet
showModalBottomSheet affiche une fenêtre modale qui glisse depuis le bas de l'écran. Elle est idéale pour :

Les formulaires de saisie

Les actions contextuelles

Les menus d'options

Section 9 - Création du Widget NewTask
1. Pourquoi NewTask est un StatefulWidget ?
NewTask est un StatefulWidget car il doit gérer un état interne : la valeur saisie dans le champ de texte. Chaque fois que l'utilisateur tape du texte, l'état change et l'interface doit se mettre à jour.

Section 10 - Récupération de saisie
1. Rôle d'un contrôleur
TextEditingController est un objet qui permet de contrôler programmatiquement un TextField. Il offre plus de flexibilité que la méthode onChanged en permettant de lire, modifier et écouter les changements du texte.

2. Rôle de dispose()
La méthode dispose() libère les ressources utilisées par le contrôleur quand le widget est supprimé, évitant ainsi les fuites mémoire.

3. Meilleure méthode pour récupérer la saisie
La méthode avec TextEditingController est généralement préférée car :

Plus de contrôle sur le TextField

Possibilité de modifier le texte programmatiquement

Standard dans l'écosystème Flutter

Facilite les tests unitaires

Meilleure pour les cas complexes (validation, formatting)

Section 11 - Contrôle de saisie
1. Validation implémentée
J'ai créé la méthode _submitTaskData() qui vérifie si le champ titre n'est pas vide après suppression des espaces (trim()).

2. Gestion des erreurs
Si le champ est vide, une AlertDialog s'affiche avec un message d'erreur. L'utilisateur peut la fermer avec le bouton "Okay" grâce à Navigator.pop(ctx).

3. Avantages de la validation
Empêche l'ajout de tâches vides

Guide l'utilisateur avec des messages clairs

Améliore l'expérience utilisateur

Préserve l'intégrité des données

Concepts Généraux Flutter
1. Différence StatefulWidget vs StatelessWidget
StatelessWidget : Widget immuable, données fixes, pas d'état interne

StatefulWidget : Widget mutable, état qui peut changer, reconstruction possible

2. Rôle de setState()
setState() notifie Flutter que l'état a changé et déclenche une reconstruction du widget. C'est essentiel pour mettre à jour l'interface utilisateur.

3. Gestion du cycle de vie
createState() : Création de l'état

initState() : Initialisation (une fois)

build() : Construction de l'UI (plusieurs fois)

dispose() : Nettoyage des ressources

Difficultés Rencontrées et Solutions
1. Problème Git
Problème : git non reconnu comme commande
Solution : Installation de Git for Windows et redémarrage du terminal

2. Import manquant
Problème : Erreur de compilation avec les imports
Solution : Vérification des chemins et ajout des extensions .dart

3. Gestion d'état
Problème : Interface ne se met pas à jour
Solution : Utilisation correcte de setState() autour des modifications d'état