# Installer Docker et ouvrir la base

Docker lance PostgreSQL et Adminer, une page web pour écrire tes requêtes.

## Installer Docker Desktop sur Windows

1. Dans PowerShell, lance `wsl --version`. Si la version de WSL est inférieure à 2.1.5, ou si la commande est inconnue, lance `wsl --update`.
2. Télécharge [Docker Desktop pour Windows](https://docs.docker.com/desktop/setup/install/windows-install/). Lance l’installation, choisis l’installation par utilisateur et garde WSL 2.
3. Ouvre Docker Desktop et attends que le moteur soit démarré.
4. Dans **Settings → Resources → WSL integration**, active ta distribution Linux.
5. Dans ton terminal WSL, vérifie que ces deux commandes affichent une version :

   ```bash
   docker --version
   docker compose version
   ```

## Démarrer la base

Sur la page GitHub du dépôt, clique sur **Fork** pour créer ta copie. Clone ton fork dans ton dossier personnel WSL avec `git clone`. Depuis le dossier du projet, lance :

```bash
docker compose up -d --wait
```

Ouvre [Adminer](http://localhost:8080/?pgsql=base&username=atelier&db=atelier) et saisis le mot de passe `atelier`. Les tables `specialites`, `permanences` et `depots` s’affichent.

| Champ | Valeur |
| --- | --- |
| Système | PostgreSQL |
| Serveur | `base` dans Adminer, `localhost` depuis Python |
| Utilisateur, mot de passe et base | `atelier` |

## Arrêter ou remettre à zéro

| Besoin | Commande |
| --- | --- |
| Arrêter en gardant tes données | `docker compose down` |
| Revenir à la base de départ, en effaçant tes ajouts | `docker compose down -v`, puis `docker compose up -d --wait` |
| Lire les messages de PostgreSQL | `docker compose logs base` |

## Travailler dans le navigateur

Si Docker ne démarre pas sur ton poste, ouvre ton fork sur GitHub, puis **Code → Codespaces → Create codespace**. La base démarre avec l’environnement. Dans l’onglet **Ports**, ouvre l’adresse du port 8080 et connecte-toi avec les valeurs du tableau. Pousse ton travail avant de fermer.
