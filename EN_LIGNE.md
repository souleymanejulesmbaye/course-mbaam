# Course Mbaam : brancher le mode en ligne (Firebase)

Le mode « En ligne » utilise **Firebase Realtime Database**, un service gratuit de Google. Le jeu n'a besoin d'aucune bibliothèque : il parle à Firebase directement par le web.

La formule gratuite de Firebase (Spark) suffit : 100 joueurs connectés en même temps.

## Étapes (une seule fois, environ 5 minutes)

1. Ouvrir https://console.firebase.google.com avec ton compte Google et cliquer sur **Créer un projet**.
   - Nom : `course-mbaam`.
   - Google Analytics : tu peux le désactiver.
2. Activer la connexion anonyme :
   - Menu **Créer > Authentication**, puis **Commencer**.
   - Onglet **Méthode de connexion** : choisir **Anonyme**, l'activer et enregistrer.
3. Créer la base de données :
   - Menu **Créer > Realtime Database**, puis **Créer une base de données**.
   - Emplacement : **Belgique (europe-west1)**, le plus proche du Sénégal.
   - Mode : **verrouillé**.
4. Mettre les règles de sécurité :
   - Dans la base, onglet **Règles** : effacer tout le texte.
   - Coller le contenu du fichier [`firebase/database.rules.json`](firebase/database.rules.json), puis cliquer sur **Publier**.
5. Récupérer la configuration :
   - Cliquer sur la roue dentée, puis **Paramètres du projet > Général**.
   - En bas, dans **Vos applications**, cliquer sur l'icône Web `</>`.
   - Nom : `Course Mbaam`. Ne pas cocher Hosting. Cliquer sur **Enregistrer l'application**.
   - Le bloc `firebaseConfig` qui s'affiche contient les deux valeurs à recopier :
     - `apiKey` : commence par `AIza…`.
     - `databaseURL` : ressemble à `https://course-mbaam-default-rtdb.europe-west1.firebasedatabase.app`.

Ces deux valeurs sont dans `index.html`, dans la ligne `const FIREBASE = …` (projet course-mbaam, base en Belgique). Elles ne sont pas des mots de passe : Firebase prévoit qu'elles soient dans l'application, et ce sont les règles de l'étape 4 qui protègent la base.

## Comment une course se déroule

- Un joueur ouvre **En ligne**, choisit son pseudo et un circuit, puis touche **Créer le salon**. Il reçoit un code de 4 lettres.
- Ses amis touchent **En ligne**, tapent le code, puis **Rejoindre**. Un salon accepte jusqu'à 6 joueurs.
- L'hôte touche **Lancer la course**. Tout le monde part au même signal.
- Les places libres sont prises par des charrettes de l'ordinateur, si l'hôte a laissé l'option cochée. C'est le téléphone de l'hôte qui les pilote.
- Après l'arrivée, **Retour au salon** permet de relancer une course avec le même groupe.

## Où ça marche

- **L'application Android (APK)** et **le jeu publié sur un site web** : oui.
- **L'artifact Claude** : non, car ses pages ne peuvent joindre aucun serveur extérieur. Le jeu l'explique au joueur.
