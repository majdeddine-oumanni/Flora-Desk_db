SELECT p.id, p.nom, c.nom AS categorie, p.prix, p.quantite, p.seuil_alerte
FROM Plante p
JOIN Category c ON p.category_id = c.id
ORDER BY p.nom ASC;

SELECT id, nom, quantite, seuil_alerte
FROM Plante
WHERE quantite <= seuil_alerte
ORDER BY quantite ASC;

SELECT c.id, c.nom AS categorie, COUNT(p.id) AS nb_plantes
FROM Category c
LEFT JOIN Plante p ON c.id = p.category_id
GROUP BY c.id, c.nom
ORDER BY nb_plantes DESC, c.nom ASC;

SELECT c.nom AS categorie, COALESCE(SUM(p.prix * p.quantite), 0.00) AS valeur_stock
FROM Category c
LEFT JOIN Plante p ON c.id = p.category_id
GROUP BY c.id, c.nom
ORDER BY valeur_stock DESC;

SELECT p.id, p.nom
FROM Plante p
LEFT JOIN Commande_Plante cp ON p.id = cp.plante_id
WHERE cp.plante_id IS NULL;

SELECT cl.id, cl.nom, cl.email
FROM Client cl
LEFT JOIN Commande co ON cl.id = co.client_id
WHERE co.id IS NULL;

SELECT
    co.id AS commande_id,
    p.nom AS plante,
    cp.quantite,
    cp.prix_unitaire,
    (cp.quantite * cp.prix_unitaire) AS sous_total
FROM Commande_Plante cp
JOIN Commande co ON cp.commande_id = co.id
JOIN Plante p ON cp.plante_id = p.id
WHERE co.id = 1;

SELECT
    co.id AS commande_id,
    co.date_commande,
    co.status,
    cl.nom AS client,
    COALESCE(SUM(cp.quantite * cp.prix_unitaire), 0.00) AS total_commande
FROM Commande co
JOIN Client cl ON co.client_id = cl.id
LEFT JOIN Commande_Plante cp ON co.id = cp.commande_id
GROUP BY co.id, co.date_commande, co.status, cl.nom
ORDER BY co.id;

SELECT
    cl.ville,
    COALESCE(SUM(cp.quantite * cp.prix_unitaire), 0.00) AS chiffre_affaires
FROM Client cl
JOIN Commande co ON cl.id = co.client_id
JOIN Commande_Plante cp ON co.id = cp.commande_id
WHERE co.status = 'livrée'
GROUP BY cl.ville
ORDER BY chiffre_affaires DESC;

SELECT
    p.id,
    p.nom,
    SUM(cp.quantite) AS total_vendu
FROM Plante p
JOIN Commande_Plante cp ON p.id = cp.plante_id
GROUP BY p.id, p.nom
ORDER BY total_vendu DESC
LIMIT 3;

SELECT
    p.id AS plante_id,
    p.nom AS plante,
    f.id AS fournisseur_id,
    f.nom AS fournisseur,
    fp.prix_achat
FROM Fournisseur_Plante fp
JOIN Plante p ON fp.plante_id = p.id
JOIN Fournisseur f ON fp.fournisseur_id = f.id
WHERE fp.prix_achat = (
    SELECT MIN(fp2.prix_achat)
    FROM Fournisseur_Plante fp2
    WHERE fp2.plante_id = fp.plante_id
)
ORDER BY p.nom;

SELECT
    p.id,
    p.nom,
    p.prix AS prix_vente,
    MIN(fp.prix_achat) AS min_prix_achat,
    (p.prix - MIN(fp.prix_achat)) AS marge
FROM Plante p
JOIN Fournisseur_Plante fp ON p.id = fp.plante_id
GROUP BY p.id, p.nom, p.prix
ORDER BY marge DESC;

SELECT
    cl.id,
    cl.nom,
    cl.email,
    SUM(cp.quantite * cp.prix_unitaire) AS total_depense
FROM Client cl
JOIN Commande co ON cl.id = co.client_id
JOIN Commande_Plante cp ON co.id = cp.commande_id
WHERE co.status <> 'annulée'
GROUP BY cl.id, cl.nom, cl.email
ORDER BY total_depense DESC
LIMIT 1;

CREATE OR REPLACE VIEW vstockcritique AS
SELECT
    p.id,
    p.nom,
    c.nom AS categorie,
    p.quantite,
    p.seuil_alerte,
    (p.seuil_alerte - p.quantite) AS manque
FROM Plante p
JOIN Category c ON p.category_id = c.id
WHERE p.quantite <= p.seuil_alerte;

INSERT INTO Client (nom, ville, telephone, email)
VALUES ('Imane Alaoui', 'Fès', '+212 665-112233', 'imane.alaoui@example.com');

UPDATE Plante
SET quantite = quantite + 10
WHERE nom = 'Basilic grand vert';

DELETE FROM Commande
WHERE status = 'annulée' AND id = 3;