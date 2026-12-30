# Atelier de réparation : fiabiliser les dépôts

Une association tient des ateliers de réparation à Amiens, Lille et Saint-Quentin, dans huit spécialités, du vélo à la couture. Un adhérent dépose un objet en panne ou abîmé, et un bénévole le répare lors d’une permanence consacrée à cette spécialité.

Le bureau de l’association prépare son bilan de 2026 et l’organisation de 2027. Il ne connaît pas SQL et te pose [trois questions](#3-répondre-au-bureau-en-sql). Les dépôts de 2026, déjà dans une base PostgreSQL, suffisent pour y répondre. Ceux des permanences du 9 janvier 2027 arrivent dans deux exports CSV, car un adhérent peut s’inscrire sur le site web ou à l’accueil. Tu les nettoies avant de les ajouter à la base, pour que leurs erreurs ne faussent pas les prochains chiffres.

| Fichier | Rôle |
| --- | --- |
| [`docs/installation.md`](docs/installation.md) | Installer Docker et ouvrir la base |
| [`docs/base.md`](docs/base.md) | Tables, colonnes et liens |
| [`requetes/`](requetes/) | Tes requêtes SQL, un fichier par étape |
| [`exports/`](exports/) | Les dépôts de janvier 2027 |

| Partie | Résultat |
| --- | --- |
| [1. Démarrer](#1-démarrer) | La base est ouverte dans Adminer |
| [2. S’exercer en SQL](#2-sexercer-en-sql) | Quatre fichiers de requêtes complétés |
| [3. Répondre au bureau en SQL](#3-répondre-au-bureau-en-sql) | Trois réponses lisibles sans connaître SQL |
| [4. Fiabiliser les dépôts de janvier 2027](#4-fiabiliser-les-dépôts-de-janvier-2027) | Les dépôts valides sont dans la base, les rejets sont expliqués |

## 1. Démarrer

### Construire tes premières requêtes

Une requête SQL suit toujours le même ordre. Joue à [QueryBlocks](https://queryblocks.app), sans créer de compte : les 12 niveaux « Explorer » avec des blocs, puis les 2 premiers niveaux « Builder », où tu écris la requête.

- Lis l’objectif avant de placer les blocs : certains ne servent pas.
- Si le jeu dit que `FROM` manque alors qu’il est présent, cherche une colonne en trop ou une virgule oubliée.

Écris ensuite de mémoire, sur une feuille, l’ordre de `SELECT`, `FROM`, `WHERE`, `ORDER BY` et `LIMIT`, avec le rôle de chacun. Pour continuer, joue à [SQL Island](https://sql-island.informatik.uni-kl.de/) en français.

### Ouvrir la base

Suis [Installer Docker et ouvrir la base](docs/installation.md), puis lis [La base des dépôts](docs/base.md). Dans Adminer, clique sur **Requête SQL** et exécute :

```sql
SELECT count(*) FROM depots;
```

Tu obtiens **176**.

### Ouvrir ta demande de fusion

Après ton premier push, ouvre sur GitHub une demande de fusion (Pull Request) de la branche `main` de ton fork vers ta branche `rendu/<prenom>` du dépôt d’origine. Le formateur y suit ton travail, et chaque push la met à jour.

## 2. S’exercer en SQL

Tu travailles ici les notions dont tu auras besoin pour répondre au bureau : filtrer, regrouper et relier les tables.

### Retrouver des informations

L’accueil cherche des permanences et des dépôts précis. Ouvre [`requetes/01-filtres.sql`](requetes/01-filtres.sql). Écris chaque requête sous sa question, exécute-la dans Adminer et compare avec le résultat attendu.

À lire : [Interroger une table](https://docs.postgresql.fr/17/tutorial-select.html), dans le tutoriel officiel de PostgreSQL, puis [LIKE](https://sql.sh/cours/where/like) et [LIMIT](https://sql.sh/cours/limit) sur SQL.sh.

<details>
<summary>Indice : ordre d’une requête</summary>

`SELECT` colonnes `FROM` table `WHERE` condition `ORDER BY` colonne `LIMIT` nombre. Un texte et une date s’écrivent entre apostrophes : `'Lille'`, `'2026-01-31'`.

</details>

### Compter et additionner

Un bilan demande des totaux : nombre de dépôts, montants, adhérents. Complète [`requetes/02-agregations.sql`](requetes/02-agregations.sql).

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

Un adhérent dépose son vélo pour la permanence `VEL-2027-01`. Complète [`requetes/04-modifications.sql`](requetes/04-modifications.sql). Lis en entier les deux messages d’erreur que tu provoques et note en commentaire la règle qui a bloqué chaque ajout : ces règles s’appliqueront aussi aux dépôts des exports.

À lire : [Remplir une table](https://docs.postgresql.fr/17/tutorial-populate.html), [Mises à jour](https://docs.postgresql.fr/17/tutorial-update.html), [Suppressions](https://docs.postgresql.fr/17/tutorial-delete.html) et [Clés étrangères](https://docs.postgresql.fr/17/tutorial-fk.html).

## 3. Répondre au bureau en SQL

| Question du bureau | Pourquoi il la pose |
| --- | --- |
| Dans quelles permanences de 2026 le nombre d’objets réparés est-il inférieur à 60 % des places ? | Revoir les permanences qui tournent au ralenti |
| Quelle spécialité a la plus forte part d’objets irréparables parmi les objets déposés ? | Savoir où manquent des pièces ou des compétences |
| Quel montant les objets réparés ont-ils rapporté dans chaque spécialité, y compris celles qui n’ont rien rapporté ? | Établir le bilan financier |

Complète [`requetes/05-questions-metier.sql`](requetes/05-questions-metier.sql). Sous chaque requête, écris en commentaire une phrase qui donne la réponse au bureau, chiffres à l’appui. Aucun résultat attendu n’est indiqué : vérifie tes chiffres, par exemple en recomptant une permanence ou une spécialité à la main.

## 4. Fiabiliser les dépôts de janvier 2027

Les deux fichiers de [`exports/`](exports/) doivent rejoindre la table `depots`, mais ils contiennent des erreurs.

### Repérer les anomalies

Compare chaque colonne des exports avec [les valeurs acceptées par la base](docs/base.md). Crée `docs/anomalies.md` et notes-y chaque problème, un exemple et ta décision :

- **corriger**, seulement si la bonne valeur est certaine ;
- **demander à l’association**, si elle peut connaître la bonne valeur : le formateur répond en son nom ;
- **rejeter** la ligne, si le doute reste.

À lire : [`csv.DictReader`](https://docs.python.org/fr/3/library/csv.html#csv.DictReader), dans la documentation de Python.

<details>
<summary>Indice : lire un export</summary>

Ouvre chaque fichier dans l’éditeur avant de coder et repère son séparateur. `csv.DictReader(fichier, delimiter=...)` donne un dictionnaire par ligne, dont toutes les valeurs sont du texte.

</details>

### Nettoyer et tester

Dans le terminal, à la racine du projet, installe pytest et psycopg. Dans un codespace, c’est déjà fait.

```bash
python3 -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
```

1. Écris le nettoyage dans `nettoyage.py`, avec une fonction par colonne : tu pourras la réutiliser sur les prochains exports.
2. Teste chaque fonction avec pytest, sur une valeur à corriger et sur une valeur déjà juste.
3. Écarte les doublons : un adhérent ne dépose qu’un objet par permanence, mais le même dépôt peut apparaître deux fois.
4. Enregistre les lignes rejetées et leur motif dans `rejets.csv`, pour que l’accueil puisse les reprendre.

À lire : [Écrire un premier test](https://docs.pytest.org/en/stable/getting-started.html#create-your-first-test) avec pytest (en anglais) et [Lever des exceptions](https://docs.python.org/fr/3/tutorial/errors.html#tut-raising) en Python.

### Charger et contrôler

Les exports et la table `depots` n’ont pas les mêmes colonnes. L’export donne le code de la permanence, par exemple `VEL-2027-01`, alors que `depots` attend son identifiant : retrouve-le dans la table `permanences`. La colonne `date` devient `date_depot`.

1. Écris un script Python qui charge les lignes valides dans la base, avec psycopg et des requêtes paramétrées. Les valeurs de connexion sont dans [le tableau d’installation](docs/installation.md#démarrer-la-base).
2. Avant de relancer un chargement complet, [reviens à la base de départ](docs/installation.md#arrêter-ou-remettre-à-zéro).
3. Contrôle le chargement en SQL. Le nombre de lignes reçues est égal à la somme des lignes chargées, des doublons écartés et des lignes rejetées.

À lire : [Utiliser psycopg](https://www.psycopg.org/psycopg3/docs/basic/usage.html) et [Passer des paramètres à une requête](https://www.psycopg.org/psycopg3/docs/basic/params.html), en anglais.

## Rendre ton travail

Commite et pousse à la fin de chaque étape : ta demande de fusion se met à jour. Avant l’échange individuel, vérifie qu’elle contient tes requêtes, `docs/anomalies.md`, tes scripts et leurs tests, `rejets.csv`, ainsi que la requête de contrôle et son résultat.

L’échange individuel dure 10 min :

1. Présente au formateur, dans le rôle du bureau, une de tes réponses et le bilan du chargement : lignes reçues, chargées, écartées et rejetées.
2. Réponds à ses questions : explique une de tes jointures et le rejet d’une ligne, puis modifie une requête pour répondre à une nouvelle question.
