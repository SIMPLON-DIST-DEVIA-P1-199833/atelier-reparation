CREATE TABLE specialites (
    id            integer PRIMARY KEY,
    code          text NOT NULL UNIQUE,
    intitule      text NOT NULL,
    duree_minutes integer NOT NULL CHECK (duree_minutes > 0),
    participation numeric(8, 2) NOT NULL CHECK (participation >= 0)
);

CREATE TABLE permanences (
    id              integer PRIMARY KEY,
    code            text NOT NULL UNIQUE,
    specialite_id   integer NOT NULL REFERENCES specialites (id),
    ville           text NOT NULL,
    date_permanence date NOT NULL,
    places          integer NOT NULL CHECK (places > 0)
);

CREATE TABLE depots (
    id                 integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    permanence_id      integer NOT NULL REFERENCES permanences (id),
    reference_adherent text NOT NULL,
    date_depot         date NOT NULL,
    paiement           text NOT NULL CHECK (paiement IN ('carte', 'espèces', 'chèque', 'virement')),
    statut             text NOT NULL CHECK (statut IN ('réparé', 'en attente', 'irréparable')),
    montant            numeric(8, 2) NOT NULL CHECK (montant >= 0),
    UNIQUE (permanence_id, reference_adherent)
);
