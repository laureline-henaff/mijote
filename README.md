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
- **Front-end** : HTML, Bootstrap 5, jQuery, Chart.js
- **Base de données** : MariaDB (ou MySQL)

## Installation

1. Créer la base de données MariaDB ou MySQL avec l’interclassement `utf8mb4_general_ci`. Toutes les requêtes n’ont pas été testées sur MySQL, mais elles devraient fonctionner.

2. Mettre à jour le fichier `.env` avec les paramètres de connexion.

3. Installer les dépendances du projet : `npm install`.

4. Exécuter `npm run migrate` pour créer les tables et remplir la base avec des données d’exemple.

5. Démarrer le serveur avec `npm start` ou `npm run dev`. Le script `dev` nécessite nodemon installé en global : `npm install -g nodemon`.

6. L’application est accessible sur http://127.0.0.1:3000/. Le port correspond à la variable `PORT` du `.env`.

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
