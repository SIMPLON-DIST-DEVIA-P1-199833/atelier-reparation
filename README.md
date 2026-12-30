# Atelier de réparation : fiabiliser les dépôts

Une association tient des ateliers de réparation à Amiens, Lille et Saint-Quentin, dans huit spécialités, du vélo à la couture. Un adhérent dépose un objet en panne ou abîmé, et un bénévole le répare lors d’une permanence consacrée à cette spécialité. Les dépôts de 2026 sont dans une base PostgreSQL. Ceux des permanences du 9 janvier 2027 arrivent dans deux exports CSV, l’un du site web, l’autre de l’accueil. Le bureau de l’association veut des chiffres fiables par spécialité et par permanence. Tu interroges la base, puis tu y intègres les nouveaux dépôts.

| Fichier | Rôle |
| --- | --- |
| [`docs/installation.md`](docs/installation.md) | Installer Docker et ouvrir la base |
| [`docs/base.md`](docs/base.md) | Tables, colonnes et liens |
| [`requetes/`](requetes/) | Tes requêtes SQL, un fichier par étape |
| [`exports/`](exports/) | Les dépôts de janvier 2027 |

| Partie | Résultat |
| --- | --- |
| [1. Démarrer](#1-démarrer) | La base est ouverte dans Adminer |
| [2. Interroger la base en SQL](#2-interroger-la-base-en-sql) | Quatre fichiers de requêtes complétés |
| [3. Répondre au bureau](#3-répondre-au-bureau) | Trois réponses lisibles sans connaître SQL |
| [4. Fiabiliser les dépôts de janvier 2027](#4-fiabiliser-les-dépôts-de-janvier-2027) | Les dépôts valides sont dans la base, les rejets sont expliqués |

## 1. Démarrer

### Construire tes premières requêtes

Une requête SQL suit toujours le même ordre. Joue à [QueryBlocks](https://queryblocks.app), sans créer de compte : les 12 niveaux « Explorer » avec des blocs, puis les 2 premiers niveaux « Builder », où tu écris la requête.

- Lis l’objectif avant de placer les blocs : certains ne servent pas.
- Si le jeu dit que `FROM` manque alors qu’il est présent, cherche une colonne en trop ou une virgule oubliée.

Écris ensuite de mémoire l’ordre de `SELECT`, `FROM`, `WHERE`, `ORDER BY` et `LIMIT`, avec le rôle de chacun. Pour continuer, joue à [SQL Island](https://sql-island.informatik.uni-kl.de/) en français.

### Ouvrir la base

Suis [Installer Docker et ouvrir la base](docs/installation.md), puis lis [La base des dépôts](docs/base.md). Dans Adminer, clique sur **Requête SQL** et exécute :

```sql
SELECT count(*) FROM depots;
```

Tu obtiens **176**.

## 2. Interroger la base en SQL

### Retrouver des informations

L’accueil cherche des permanences et des dépôts précis. Ouvre [`requetes/01-filtres.sql`](requetes/01-filtres.sql). Écris chaque requête sous sa question, exécute-la dans Adminer et compare avec le résultat attendu.

À lire : [Interroger une table](https://docs.postgresql.fr/17/tutorial-select.html), dans le tutoriel officiel de PostgreSQL, puis [LIKE](https://sql.sh/cours/where/like) et [LIMIT](https://sql.sh/cours/limit) sur SQL.sh.

<details>
<summary>Indice : ordre d’une requête</summary>

`SELECT` colonnes `FROM` table `WHERE` condition `ORDER BY` colonne `LIMIT` nombre. Un texte et une date s’écrivent entre apostrophes : `'Lille'`, `'2026-01-31'`.

</details>

### Compter et additionner

Le bureau prépare son bilan de 2026. Complète [`requetes/02-agregations.sql`](requetes/02-agregations.sql).

À lire : [Fonctions d’agrégat](https://docs.postgresql.fr/17/tutorial-agg.html), puis [GROUP BY](https://sql.sh/cours/group-by) et [HAVING](https://sql.sh/cours/having) avec d’autres exemples.

<details>
<summary>Indice : <code>WHERE</code> ou <code>HAVING</code></summary>

`WHERE` choisit les lignes avant le regroupement. `HAVING` choisit les groupes, après le calcul de `count` ou de `sum`.

</details>

### Relier les tables

Le bilan doit afficher les intitulés des spécialités, qui se trouvent dans une autre table que les dépôts. Complète [`requetes/03-jointures.sql`](requetes/03-jointures.sql).

À lire : [Jointures entre les tables](https://docs.postgresql.fr/17/tutorial-join.html), puis [les types de jointures](https://sql.sh/cours/jointures) en schémas.

<details>
<summary>Indice : garder les lignes sans correspondance</summary>

`JOIN` garde les lignes présentes des deux côtés. `LEFT JOIN` garde toutes celles de la table de gauche. Les colonnes de droite valent `NULL` quand rien ne correspond. `count(*)` compte aussi ces lignes, `count(d.id)` ne les compte pas.

</details>

### Ajouter et corriger un dépôt

Un adhérent dépose son vélo pour la permanence `VEL-2027-01`. Complète [`requetes/04-modifications.sql`](requetes/04-modifications.sql). Lis en entier les deux messages d’erreur que tu provoques et note la règle qui a bloqué chaque ajout.

À lire : [Remplir une table](https://docs.postgresql.fr/17/tutorial-populate.html), [Mises à jour](https://docs.postgresql.fr/17/tutorial-update.html), [Suppressions](https://docs.postgresql.fr/17/tutorial-delete.html) et [Clés étrangères](https://docs.postgresql.fr/17/tutorial-fk.html).

## 3. Répondre au bureau

Complète [`requetes/05-questions-metier.sql`](requetes/05-questions-metier.sql). Sous chaque requête, écris en commentaire une phrase que le bureau peut lire sans connaître SQL.

## 4. Fiabiliser les dépôts de janvier 2027

Les deux fichiers de [`exports/`](exports/) doivent rejoindre la table `depots`, mais ils contiennent des erreurs.

### Repérer les anomalies

Compare chaque colonne des exports avec [les valeurs acceptées par la base](docs/base.md). Note dans `docs/anomalies.md` chaque problème, un exemple et ta décision : corriger, rejeter ou demander à l’association.

À lire : [`csv.DictReader`](https://docs.python.org/fr/3/library/csv.html#csv.DictReader), dans la documentation de Python.

<details>
<summary>Indice : lire un export</summary>

Ouvre chaque fichier dans l’éditeur avant de coder et repère son séparateur. `csv.DictReader(fichier, delimiter=...)` donne un dictionnaire par ligne, dont toutes les valeurs sont du texte.

</details>

### Nettoyer et tester

1. Écris le nettoyage dans `nettoyage.py`, avec une fonction par colonne.
2. Teste chaque fonction avec pytest, sur une valeur à corriger et sur une valeur déjà juste.
3. Enregistre les lignes rejetées et leur motif dans `rejets.csv`.

À lire : [Écrire un premier test](https://docs.pytest.org/en/stable/getting-started.html#create-your-first-test) avec pytest (en anglais) et [Lever des exceptions](https://docs.python.org/fr/3/tutorial/errors.html#tut-raising) en Python.

### Charger et contrôler

1. Charge les lignes valides dans la base avec psycopg et des requêtes paramétrées.
2. Contrôle le chargement en SQL. Le nombre de lignes reçues est égal à la somme des lignes chargées, des doublons écartés et des lignes rejetées.

À lire : [Utiliser psycopg](https://www.psycopg.org/psycopg3/docs/basic/usage.html) et [Passer des paramètres à une requête](https://www.psycopg.org/psycopg3/docs/basic/params.html), en anglais.

## Rendre ton travail

Commite à la fin de chaque sous-partie et pousse ton travail. Ouvre une demande de fusion (Pull Request) vers ta branche `rendu/<prenom>`.
