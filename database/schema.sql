-- ========================================
-- Schéma de Base de Données - QCM Sécurisé
-- ========================================

-- Table des utilisateurs
CREATE TABLE utilisateurs (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(100) NOT NULL,
    prenom VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    mot_de_passe_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) DEFAULT 'etudiant' CHECK(role IN ('etudiant', 'administrateur')),
    date_inscription TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    derniere_connexion TIMESTAMP,
    actif BOOLEAN DEFAULT 1
);

-- Table des catégories de questions
CREATE TABLE categories (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
);

-- Table des questions
CREATE TABLE questions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_categorie INTEGER,
    texte_question TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    reponse_correcte CHAR(1) NOT NULL CHECK(reponse_correcte IN ('A', 'B', 'C', 'D')),
    difficulte VARCHAR(20) DEFAULT 'moyenne' CHECK(difficulte IN ('facile', 'moyenne', 'difficile')),
    date_creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT 1,
    FOREIGN KEY (id_categorie) REFERENCES categories(id)
);

-- Table des sessions de QCM
CREATE TABLE sessions_qcm (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_utilisateur INTEGER NOT NULL,
    date_debut TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    date_fin TIMESTAMP,
    statut VARCHAR(20) DEFAULT 'en_cours' CHECK(statut IN ('en_cours', 'termine', 'abandonne')),
    note DECIMAL(5,2),
    nombre_questions INTEGER DEFAULT 10,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateurs(id)
);

-- Table des réponses données par les utilisateurs
CREATE TABLE reponses_utilisateur (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_session INTEGER NOT NULL,
    id_question INTEGER NOT NULL,
    reponse_donnee CHAR(1) CHECK(reponse_donnee IN ('A', 'B', 'C', 'D')),
    est_correcte BOOLEAN,
    temps_reponse INTEGER, -- en secondes
    date_reponse TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_session) REFERENCES sessions_qcm(id),
    FOREIGN KEY (id_question) REFERENCES questions(id)
);

-- Table pour logger les événements suspects (anti-triche)
CREATE TABLE logs_triche (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_session INTEGER NOT NULL,
    type_evenement VARCHAR(50) NOT NULL, -- 'changement_onglet', 'sortie_plein_ecran', 'copier_coller', etc.
    description TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_session) REFERENCES sessions_qcm(id)
);

-- Table des statistiques globales (optionnel, pour le dashboard admin)
CREATE TABLE statistiques_questions (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    id_question INTEGER NOT NULL,
    nombre_fois_posee INTEGER DEFAULT 0,
    nombre_bonnes_reponses INTEGER DEFAULT 0,
    taux_reussite DECIMAL(5,2),
    derniere_mise_a_jour TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (id_question) REFERENCES questions(id)
);

-- ========================================
-- Index pour optimiser les performances
-- ========================================

CREATE INDEX idx_utilisateurs_email ON utilisateurs(email);
CREATE INDEX idx_sessions_utilisateur ON sessions_qcm(id_utilisateur);
CREATE INDEX idx_reponses_session ON reponses_utilisateur(id_session);
CREATE INDEX idx_questions_categorie ON questions(id_categorie);
CREATE INDEX idx_logs_session ON logs_triche(id_session);
