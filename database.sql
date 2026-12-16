-- 1. CREATION DATABASE

CREATE DATABASE IF NOT EXISTS delivery_service;

USE delivery_service;

-- 2. TABLE COURİERS
CREATE TABLE couriers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NOT NULL,
    vehicle_type ENUM('motorcycle', 'car') NOT NULL,
    description VARCHAR(120)
);

-- 3. TABLE DELIVERIES

CREATE TABLE deliveries (
    id INT PRIMARY KEY AUTO_INCREMENT,
    order_reference VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(200) NOT NULL,
    amount DECIMAL(10,2) NOT NULL CHECK (amount > 0),
    status ENUM('pending', 'delivered') NOT NULL DEFAULT 'pending',
    delivery_date DATE NOT NULL,
    courier_id INT NOT NULL,

    FOREIGN KEY (courier_id)
    REFERENCES couriers(id)
);

-- 4. INSERT COURİERS

INSERT INTO couriers (name, phone, vehicle_type, description)
VALUES
('Ahmed Benali', '0612345678', 'motorcycle', 'Livreur centre ville'),
('Youssef Amrani', '0623456789', 'car', 'Livreur longue distance'),
('Omar Idrissi', '0634567890', 'motorcycle', 'Livreur rapide'),
('Hamza Alaoui', '0645678901', 'car', 'Livreur professionnel'),
('Mehdi Karim', '0656789012', 'motorcycle', 'Livreur quartier nord'),
('Anas Berrada', '0667890123', 'car', 'Livreur quartier sud');

-- 5. INSERT 30 DELIVERIES

INSERT INTO deliveries
(order_reference, description, amount, status, delivery_date, courier_id)
VALUES
('ORD-001', 'Smartphone Samsung', 2500, 'delivered', '2026-08-02', 1),
('ORD-002', 'Laptop HP', 6500, 'delivered', '2026-08-05', 2),
('ORD-003', 'Casque Bluetooth', 350, 'pending', '2026-08-10', 3),
('ORD-004', 'Clavier mecanique', 450, 'delivered', '2026-08-15', 4),
('ORD-005', 'Ecran ordinateur', 1800, 'delivered', '2026-08-20', 5),
('ORD-006', 'Souris gaming', 250, 'pending', '2026-09-01', 6),
('ORD-007', 'Imprimante HP', 1200, 'delivered', '2026-09-04', 1),
('ORD-008', 'Tablette Samsung', 3200, 'delivered', '2026-09-08', 2),
('ORD-009', 'Chargeur rapide', 150, 'pending', '2026-09-12', 3),
('ORD-010', 'Disque dur externe', 800, 'delivered', '2026-09-18', 4),
('ORD-011', 'Television Samsung', 5500, 'delivered', '2026-10-02', 5),
('ORD-012', 'Ecouteurs Bluetooth', 300, 'pending', '2026-10-05', 6),
('ORD-013', 'Chaise bureau', 950, 'delivered', '2026-10-09', 1),
('ORD-014', 'Webcam HD', 400, 'delivered', '2026-10-14', 2),
('ORD-015', 'Console gaming', 4800, 'pending', '2026-10-20', 3),
('ORD-016', 'Smartphone Xiaomi', 2100, 'delivered', '2026-11-01', 4),
('ORD-017', 'Sac ordinateur', 280, 'pending', '2026-11-04', 5),
('ORD-018', 'Laptop Lenovo', 7200, 'delivered', '2026-11-08', 6),
('ORD-019', 'Microphone USB', 600, 'delivered', '2026-11-12', 1),
('ORD-020', 'Routeur WiFi', 700, 'pending', '2026-11-17', 2),
('ORD-021', 'Clavier sans fil', 320, 'delivered', '2026-12-01', 3),
('ORD-022', 'Smartwatch', 1100, 'pending', '2026-12-03', 4),
('ORD-023', 'Camera numerique', 4200, 'delivered', '2026-12-05', 5),
('ORD-024', 'Power Bank', 220, 'delivered', '2026-12-07', 6),
('ORD-025', 'Casque gaming', 850, 'pending', '2026-12-09', 1),
('ORD-026', 'PC Gaming', 9500, 'delivered', '2026-12-10', 2),
('ORD-027', 'Ventilateur ordinateur', 180, 'pending', '2026-12-11', 3),
('ORD-028', 'Disque SSD', 650, 'delivered', '2026-12-12', 4),
('ORD-029', 'Telephone iPhone', 8900, 'delivered', '2026-12-13', 5),
('ORD-030', 'Table bureau', 1400, 'pending', '2026-12-14', 6);

-- 6. UPDATE DELIVERY

UPDATE deliveries
SET status = 'delivered'
WHERE id = 3;

-- 7. DELETE DELIVERY

DELETE FROM deliveries
WHERE id = 30;

-- 8. RECHERCHE ET FILTRAGE

-- Toutes les livraisons
SELECT * FROM deliveries;

-- Livraisons en attente
SELECT * FROM deliveries
WHERE status = 'pending';

-- Livraisons effectuees
SELECT * FROM deliveries
WHERE status = 'delivered';

-- Montant superieur a 500 DH
SELECT * FROM deliveries
WHERE amount > 500;

-- Livraisons entre deux dates
SELECT * FROM deliveries
WHERE delivery_date BETWEEN '2026-10-01' AND '2026-11-30';

-- Livraisons d'un livreur precis
SELECT * FROM deliveries
WHERE courier_id = 1;

-- Recherche par description
SELECT * FROM deliveries
WHERE description LIKE '%ordinateur%';

-- Trier par date
SELECT * FROM deliveries
ORDER BY delivery_date DESC;

-- Trier par montant
SELECT * FROM deliveries
ORDER BY amount DESC;

-- Les 5 montants les plus eleves
SELECT * FROM deliveries
ORDER BY amount DESC
LIMIT 5;

-- Les 10 dernieres livraisons
SELECT * FROM deliveries
ORDER BY delivery_date DESC, id DESC
LIMIT 10;

-- 9. JOINTURE ENTRE LES DEUX TABLES
SELECT
    deliveries.id, deliveries.order_reference, deliveries.description,
    deliveries.amount, deliveries.status, deliveries.delivery_date,
    couriers.name, couriers.phone
FROM deliveries
INNER JOIN couriers
ON deliveries.courier_id = couriers.id;

-- 10. CALCULS ET STATISTIQUES

-- Montant total
SELECT SUM(amount) AS total_amount
FROM deliveries;

-- Montant total des livraisons effectuees
SELECT SUM(amount) AS total_delivered
FROM deliveries
WHERE status = 'delivered';

-- Montant total des livraisons en attente
SELECT SUM(amount) AS total_pending
FROM deliveries
WHERE status = 'pending';

-- Nombre total des livraisons
SELECT COUNT(*) AS total_deliveries
FROM deliveries;

-- Montant moyen
SELECT AVG(amount) AS average_amount
FROM deliveries;

-- Livraison avec montant le plus eleve
SELECT *
FROM deliveries
ORDER BY amount DESC
LIMIT 1;

-- Livraison avec montant le moins eleve
SELECT *
FROM deliveries
ORDER BY amount ASC
LIMIT 1;

-- Montant total pendant novembre 2026
SELECT SUM(amount) AS monthly_total
FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 11
AND YEAR(delivery_date) = 2026;

-- Nombre de livraisons pendant novembre 2026
SELECT COUNT(*) AS monthly_deliveries
FROM deliveries
WHERE status = 'delivered'
AND MONTH(delivery_date) = 11
AND YEAR(delivery_date) = 2026;

-- 11. GROUP BY

-- Nombre de livraisons par livreur
SELECT
    couriers.name,
    COUNT(deliveries.id) AS total_deliveries
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id
GROUP BY couriers.id, couriers.name;

-- Montant total par livreur
SELECT
    couriers.name,
    SUM(deliveries.amount) AS total_amount
FROM couriers
INNER JOIN deliveries
ON couriers.id = deliveries.courier_id
GROUP BY couriers.id, couriers.name;

-- Nombre de livraisons par statut
SELECT
    status,
    COUNT(*) AS total
FROM deliveries
GROUP BY status;

-- 12. AFFICHER LES TABLES FINALES

SELECT * FROM couriers;

SELECT * FROM deliveries;
