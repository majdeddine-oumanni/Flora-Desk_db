
CREATE DATABASE IF NOT EXISTS floradesk_db;

USE floradesk_db;


CREATE TABLE Category (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL UNIQUE
);


CREATE TABLE Plante (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    prix DECIMAL(10,2) NOT NULL,
    quantite INT NOT NULL DEFAULT 0,
    seuil_alerte INT NOT NULL,
    category_id INT NOT NULL,

    CONSTRAINT chk_prix CHECK (prix > 0),
    CONSTRAINT chk_quantite CHECK (quantite >= 0),

    CONSTRAINT fk_plante_category
        FOREIGN KEY (category_id)
        REFERENCES Category(id)
        ON DELETE RESTRICT
);


CREATE TABLE Client (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(255) NOT NULL,
    ville VARCHAR(100),
    telephone VARCHAR(20),
    email VARCHAR(255) NOT NULL UNIQUE
);


CREATE TABLE Commande (
    id INT PRIMARY KEY AUTO_INCREMENT,
    date_commande TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status ENUM('en attente', 'livrée', 'annulée')
        NOT NULL DEFAULT 'en attente',
    client_id INT NOT NULL,

    CONSTRAINT fk_commande_client
        FOREIGN KEY (client_id)
        REFERENCES Client(id)
);


CREATE TABLE Commande_Plante (
    plante_id INT,
    commande_id INT,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (plante_id, commande_id),

    CONSTRAINT chk_commande_quantite
        CHECK (quantite >= 1),

    CONSTRAINT chk_prix_unitaire
        CHECK (prix_unitaire > 0),

    FOREIGN KEY (plante_id)
        REFERENCES Plante(id),

    FOREIGN KEY (commande_id)
        REFERENCES Commande(id)
        ON DELETE CASCADE
);


CREATE TABLE Fournisseur (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    ville VARCHAR(255),
    telephone VARCHAR(20)
);


CREATE TABLE Fournisseur_Plante (
    plante_id INT,
    fournisseur_id INT,
    prix_achat DECIMAL(10,2) NOT NULL,

    PRIMARY KEY (plante_id, fournisseur_id),

    CONSTRAINT chk_prix_achat
        CHECK (prix_achat > 0),

    FOREIGN KEY (plante_id)
        REFERENCES Plante(id),

    FOREIGN KEY (fournisseur_id)
        REFERENCES Fournisseur(id)
        ON DELETE CASCADE
);
