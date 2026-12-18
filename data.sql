USE floradesk_db;

INSERT INTO Category (nom) VALUES
    ('Plantes d''intérieur'),
    ('Succulentes & Cactus'),
    ('Plantes d''extérieur'),
    ('Plantes aromatiques');

INSERT INTO Fournisseur (nom, ville, telephone) VALUES
    ('Atlas Vert Pépinière', 'Marrakech', '+212 524-401200'),
    ('Serres du Gharb', 'Kenitra', '+212 537-378810'),
    ('Botanica Sud', 'Agadir', '+212 528-842190');

INSERT INTO Plante (nom, prix, quantite, seuil_alerte, category_id) VALUES
    ('Monstera deliciosa', 240.00, 18, 5, 1),
    ('Ficus lyrata', 320.00, 3, 5, 1),
    ('Sansevieria trifasciata', 95.00, 25, 8, 1),
    ('Echeveria elegans', 45.00, 40, 10, 2),
    ('Cactus Cierge', 65.00, 4, 6, 2),      
    ('Bougainvillier', 130.00, 14, 5, 3),
    ('Olivier en pot', 280.00, 2, 4, 3),     
    ('Menthe poivrée', 25.00, 30, 10, 4),
    ('Basilic grand vert', 22.00, 0, 8, 4);

INSERT INTO Client (nom, ville, telephone, email) VALUES
    ('Salma Benali', 'Casablanca', '+212 661-234567', 'salma.benali@example.com'),
    ('Youssef El Amrani', 'Rabat', '+212 662-345678', 'y.elamrani@example.com'),
    ('Nadia Tazi', 'Marrakech', '+212 663-456789', 'nadia.tazi@example.com'),
    ('Karim Mansouri', 'Tanger', '+212 664-567890', 'karim.mansouri@example.com');

INSERT INTO Fournisseur_Plante (plante_id, fournisseur_id, prix_achat) VALUES
    (1, 2, 135.00),
    (2, 2, 180.00),
    (3, 1, 50.00),
    (4, 3, 20.00),
    (5, 3, 32.00),
    (6, 1, 70.00),
    (7, 1, 160.00),
    (8, 2, 10.00),
    (9, 2, 9.00),
    (1, 1, 140.00); 

INSERT INTO Commande (date_commande, status, client_id) VALUES
    ('2026-12-10 10:15:00', 'livrée', 1),
    ('2026-12-14 15:40:00', 'en attente', 2),
    ('2026-12-15 09:20:00', 'annulée', 3),
    ('2026-12-17 14:05:00', 'en attente', 4);

INSERT INTO Commande_Plante (plante_id, commande_id, quantite, prix_unitaire) VALUES
    (1, 1, 1, 240.00),
    (4, 1, 3, 45.00),
    (2, 2, 1, 320.00),
    (8, 2, 2, 25.00),
    (6, 3, 2, 130.00),
    (3, 4, 2, 95.00),
    (7, 4, 1, 280.00);