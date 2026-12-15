# mijote

> Planifiez vos menus de la semaine, laissez mijoter le reste.

**mijote** est une application web full-stack JavaScript (Node.js / Express / MariaDB) pour organiser ses repas au quotidien.

Projet réalisé par le Groupe 3 (Laurine, Laureline, Christophe).

## Fonctionnalités

- **Menus** : planning hebdomadaire. On navigue de semaine en semaine et on ajoute des repas à chaque jour, avec un nombre de convives et une ou plusieurs recettes.
- **Recettes** : création et modification de recettes (nombre de personnes, étapes, ingrédients avec quantités et unités).
- **Ingrédients** : gestion du catalogue d’ingrédients.
- **Statistiques** : liste des ingrédients nécessaires sur le mois et répartition de leur utilisation (graphique).

## Stack technique

- **Back-end** : Node.js, Express, mysql2, dotenv, morgan
- **Front-end** : HTML, Bootstrap 5, Bootstrap Icons, jQuery, Chart.js
- **Base de données** : MariaDB (ou MySQL)

## Installation

1. Créer la base de données MariaDB ou MySQL avec l’interclassement `utf8mb4_general_ci`. Toutes les requêtes n’ont pas été testées sur MySQL, mais elles devraient fonctionner.

2. Mettre à jour le fichier `.env` avec les paramètres de connexion.

3. Installer les dépendances du projet : `npm ci`.

4. Sur une base de développement, exécuter `npm run migrate` pour recréer les tables et charger les données d’exemple. Cette commande efface les données existantes dans ces tables.

5. Démarrer le serveur avec `npm start` ou `npm run dev`. Le script `dev` nécessite nodemon installé en global : `npm install -g nodemon`.

6. L’application est accessible sur http://127.0.0.1:3000/. Le port correspond à la variable `PORT` du `.env`.

## Maintenance Mijote

Le workflow **Maintenance Mijote** lance Renovate chaque semaine pour mettre à jour les dépendances npm, les actions GitHub et les images Node.js et MariaDB dans Docker Compose. Il est aussi possible de lancer cette vérification depuis l’onglet **Actions**, en mode simulation par défaut.

Sur les pull requests vers `main` et les pushs sur `main`, le même workflow exécute la migration du schéma et le chargement des données d’exemple sur une base MariaDB jetable. Il vérifie ensuite les réponses de l’API et le chargement des ressources front servies par Express.

## Structure du projet

```
├── server.js          # Point d’entrée Express
├── api/
│   ├── db.js          # Pool de connexion MariaDB
│   ├── migration.js   # Création des tables
│   ├── seeder.js      # Données d’exemple
│   ├── routes/        # Routes de l’API REST (/api)
│   ├── controllers/   # Contrôleurs
│   └── models/        # Accès aux données
└── public/            # Front-end (pages HTML, CSS, JS, images)
```
