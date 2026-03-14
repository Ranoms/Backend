DROP DATABASE IF EXISTS noty;
CREATE DATABASE noty;

\c noty;

CREATE TABLE t_candidats (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL
);

CREATE TABLE t_matieres (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL
);

CREATE TABLE t_correcteurs (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL
);

CREATE TABLE t_operateurs (
    id BIGSERIAL PRIMARY KEY,
    operateur VARCHAR(10) NOT NULL
);

CREATE TABLE t_resolutions (
    id BIGSERIAL PRIMARY KEY,
    nom VARCHAR(255) NOT NULL
);

CREATE TABLE t_notes (
    id BIGSERIAL PRIMARY KEY,
    note DOUBLE PRECISION NOT NULL,
    candidat_id BIGINT NOT NULL,
    matiere_id BIGINT NOT NULL,
    correcteur_id BIGINT NOT NULL,

    FOREIGN KEY (candidat_id) REFERENCES t_candidats(id),
    FOREIGN KEY (matiere_id) REFERENCES t_matieres(id),
    FOREIGN KEY (correcteur_id) REFERENCES t_correcteurs(id),

    UNIQUE(candidat_id, matiere_id, correcteur_id)
);

CREATE TABLE t_param (
    id BIGSERIAL PRIMARY KEY,
    matiere_id BIGINT NOT NULL,
    operateur_id BIGINT NOT NULL,
    resolution_id BIGINT NOT NULL,
    seuil INT NOT NULL,

    FOREIGN KEY (matiere_id) REFERENCES t_matieres(id),
    FOREIGN KEY (operateur_id) REFERENCES t_operateurs(id),
    FOREIGN KEY (resolution_id) REFERENCES t_resolutions(id)
);

CREATE TABLE t_resultats (
    id BIGSERIAL PRIMARY KEY,
    candidat_id BIGINT NOT NULL,
    matiere_id BIGINT NOT NULL,
    note_finale DOUBLE PRECISION NOT NULL,
    resolution_id BIGINT NOT NULL,

    FOREIGN KEY (candidat_id) REFERENCES t_candidats(id),
    FOREIGN KEY (matiere_id) REFERENCES t_matieres(id),
    FOREIGN KEY (resolution_id) REFERENCES t_resolutions(id)
);