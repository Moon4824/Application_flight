-- =====================================================
-- Base de données : slofa_app (SQLite)
-- =====================================================

PRAGMA foreign_keys = ON;

-- =====================================================
-- Table : role
-- =====================================================
CREATE TABLE role (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    nom  TEXT NOT NULL UNIQUE
);

-- =====================================================
-- Table : user
-- =====================================================
CREATE TABLE user (
    id            INTEGER PRIMARY KEY AUTOINCREMENT,
    nom           TEXT NOT NULL,
    prenom        TEXT NOT NULL,
    email         TEXT NOT NULL UNIQUE,
    mot_de_passe  TEXT NOT NULL,
    date_ajout    DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    role_id       INTEGER NOT NULL,
    FOREIGN KEY (role_id) REFERENCES role(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =====================================================
-- Table : compositeur
-- =====================================================
CREATE TABLE compositeur (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    nom  TEXT NOT NULL UNIQUE
);

-- =====================================================
-- Table : categorie
-- =====================================================
CREATE TABLE categorie (
    id   INTEGER PRIMARY KEY AUTOINCREMENT,
    nom  TEXT NOT NULL UNIQUE
);

-- =====================================================
-- Table : solfa
-- =====================================================
CREATE TABLE solfa (
    id              INTEGER PRIMARY KEY AUTOINCREMENT,
    titre           TEXT NOT NULL,
    compositeur_id  INTEGER NOT NULL,
    tonalite        TEXT,
    parole          TEXT,
    lien_image      TEXT,
    categorie_id    INTEGER NOT NULL,
    FOREIGN KEY (compositeur_id) REFERENCES compositeur(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (categorie_id) REFERENCES categorie(id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- =====================================================
-- Table : corbeille
-- =====================================================
CREATE TABLE corbeille (
    id               INTEGER PRIMARY KEY AUTOINCREMENT,
    solfa_id         INTEGER NOT NULL,
    date_suppression DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (solfa_id) REFERENCES solfa(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =====================================================
-- Table : vue_solfa
-- =====================================================
CREATE TABLE vue_solfa (
    id       INTEGER PRIMARY KEY AUTOINCREMENT,
    solfa_id INTEGER NOT NULL,
    user_id  INTEGER NOT NULL,
    date_vue DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (solfa_id) REFERENCES solfa(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES user(id)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);

-- =====================================================
-- Index utiles (performance sur les jointures / filtres)
-- =====================================================
CREATE INDEX idx_user_role        ON user(role_id);
CREATE INDEX idx_solfa_compositeur ON solfa(compositeur_id);
CREATE INDEX idx_solfa_categorie   ON solfa(categorie_id);
CREATE INDEX idx_corbeille_solfa   ON corbeille(solfa_id);
CREATE INDEX idx_vue_solfa_solfa   ON vue_solfa(solfa_id);
CREATE INDEX idx_vue_solfa_user    ON vue_solfa(user_id);

-- =====================================================
-- Données de base (facultatif)
-- =====================================================
INSERT INTO role (nom) VALUES ('admin'), ('utilisateur');