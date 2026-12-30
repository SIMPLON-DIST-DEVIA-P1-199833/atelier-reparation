# La base des dépôts

Une spécialité est proposée dans plusieurs permanences. Une permanence reçoit plusieurs dépôts.

```mermaid
erDiagram
    specialites ||--o{ permanences : "est proposée dans"
    permanences ||--o{ depots : "reçoit"
    specialites {
        integer id PK
        text code
        text intitule
        integer duree_minutes
        numeric participation
    }
    permanences {
        integer id PK
        text code
        integer specialite_id FK
        text ville
        date date_permanence
        integer places
    }
    depots {
        integer id PK
        integer permanence_id FK
        text reference_adherent
        date date_depot
        text paiement
        text statut
        numeric montant
    }
```

La clé primaire (PK) identifie une ligne. La clé étrangère (FK) contient l’identifiant d’une ligne d’une autre table : `depots.permanence_id` désigne une ligne de `permanences`.

## Tables `specialites` et `permanences`

| Colonne | Signification |
| --- | --- |
| `specialites.code` | Abréviation de la spécialité, par exemple `VEL` pour le vélo |
| `specialites.duree_minutes` | Durée prévue pour réparer un objet |
| `specialites.participation` | Prix d’une réparation en euros, sans les pièces |
| `permanences.code` | Spécialité, année et mois, par exemple `VEL-2026-02` |
| `permanences.places` | Nombre d’objets que la permanence peut recevoir |

Les permanences du 9 janvier 2027 sont déjà dans la base, sans aucun dépôt.

## Règles de la table `depots`

| Colonne | Valeurs acceptées |
| --- | --- |
| `id` | Attribué par PostgreSQL |
| `permanence_id` | Identifiant d’une permanence existante |
| `reference_adherent` | Cinq chiffres enregistrés comme du texte, par exemple `00179` |
| `date_depot` | Date, au format `AAAA-MM-JJ`. L’objet est déposé avant la permanence |
| `paiement` | `carte`, `espèces`, `chèque` ou `virement` |
| `statut` | `réparé`, `en attente` (réparation pas encore terminée) ou `irréparable` |
| `montant` | Nombre positif ou nul, en euros : la participation de la spécialité, plus les pièces. L’association l’encaisse seulement si l’objet est réparé. Les jouets sont réparés gratuitement |

Un adhérent peut venir à plusieurs permanences, mais ne dépose qu’un objet à chacune.
