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

## Règles de la table `depots`

| Colonne | Valeurs acceptées |
| --- | --- |
| `id` | Attribué par PostgreSQL |
| `permanence_id` | Identifiant d’une permanence existante |
| `reference_adherent` | Cinq chiffres enregistrés comme du texte, par exemple `00179` |
| `date_depot` | Date, au format `AAAA-MM-JJ`. L’objet est déposé avant la permanence |
| `paiement` | `carte`, `espèces`, `chèque` ou `virement` |
| `statut` | `réparé`, `en attente` ou `irréparable` |
| `montant` | Nombre positif ou nul, en euros : la participation de la spécialité, plus les pièces. L’association l’encaisse seulement si l’objet est réparé. Les jouets sont réparés gratuitement |

Un adhérent peut venir à plusieurs permanences, mais ne dépose qu’un objet à chacune.
