USE tifosi;
CREATE TABLE ingredient (
    id_ingredient INT NOT NULL AUTO_INCREMENT,
    nom_ingredient VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (id_ingredient)
) ENGINE=InnoDB;
CREATE TABLE focaccia (
    id_focaccia INT NOT NULL AUTO_INCREMENT,
    nom_focaccia VARCHAR(100) NOT NULL UNIQUE,
    prix DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_focaccia)
) ENGINE=InnoDB;
CREATE TABLE marques (
    id_marque INT NOT NULL,
    nom_marque VARCHAR(50) NOT NULL UNIQUE,
    PRIMARY KEY (id_marque)
) ENGINE=InnoDB;
CREATE TABLE boissons (
    id_boisson INT NOT NULL AUTO_INCREMENT,
    nom_boisson VARCHAR(100) NOT NULL UNIQUE,
    id_marque INT NOT NULL,
    PRIMARY KEY (id_boisson),
    FOREIGN KEY (id_marque) REFERENCES marques(id_marque)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;CREATE TABLE menu (
    id_menu INT NOT NULL AUTO_INCREMENT,
    nom_menu VARCHAR(100) NOT NULL,
    prix DECIMAL(5,2) NOT NULL,
    PRIMARY KEY (id_menu)
) ENGINE=InnoDB;
CREATE TABLE client (
    id_client INT NOT NULL AUTO_INCREMENT,
    nom_client VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    PRIMARY KEY (id_client)
) ENGINE=InnoDB;
show tables;
INSERT INTO ingredient (id_ingredient, nom_ingredient) VALUES
(1,'Ail'),
(2,'Ananas'),
(3,'Artichaut'),
(4,'Bacon'),
(5,'Base Tomate'),
(6,'Base crème'),
(7,'Champignon'),
(8,'Chevre'),
(9,'Cresson'),
(10,'Emmental'),
(11,'Gorgonzola'),
(12,'Jambon cuit'),
(13,'Jambon fumé'),
(14,'Oeuf'),
(15,'Oignon'),
(16,'Olive noire'),
(17,'Olive verte'),
(18,'Parmesan'),
(19,'Piment'),
(20,'Poivre'),
(21,'Pomme de terre'),
(22,'Raclette'),
(23,'Salami'),
(24,'Tomate cerise'),
(25,'Mozarella');
INSERT INTO focaccia (id_focaccia, nom_focaccia, prix) VALUES
(1,'Mozaccia',9.80),
(2,'Gorgonzollaccia',10.80),
(3,'Raclaccia',11.80),
(4,'Emmentalaccia',9.80),
(5,'Tradizione',8.90),
(6,'Hawaienne',11.20);
CREATE TABLE focaccia_ingredient (
    id_focaccia INT NOT NULL,
    id_ingredient INT NOT NULL,
    PRIMARY KEY (id_focaccia, id_ingredient),
    FOREIGN KEY (id_focaccia) REFERENCES focaccia(id_focaccia)
        ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (id_ingredient) REFERENCES ingredient(id_ingredient)
        ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB;
INSERT INTO focaccia_ingredient VALUES
-- Mozaccia
(1,5),(1,25),(1,9),(1,20),(1,16),

-- Gorgonzollaccia
(2,5),(2,11),(2,9),(2,20),(2,16),

-- Raclaccia
(3,6),(3,22),(3,21),(3,4),(3,20),

-- Emmentalaccia
(4,5),(4,10),(4,9),(4,20),(4,16),

-- Tradizione
(5,5),(5,12),(5,7),(5,16),(5,20),

-- Hawaienne
(6,5),(6,12),(6,2),(6,25),(6,20);
INSERT INTO marques VALUES
(1,'Coca-cola'),
(2,'Cristalline'),
(3,'Monster'),
(4,'Pepsico');
INSERT INTO boissons (nom_boisson,id_marque) VALUES
('Coca-cola zéro',1),
('Coca-cola original',1),
('Fanta citron',1),
('Fanta orange',1),
('Capri-sun',1),
('Pepsi',4),
('Pepsi Max Zéro',4),
('Lipton zéro citron',4),
('Lipton Peach',4),
('Monster energy ultra gold',3),
('Monster energy ultra blue',3),
('Eau de source',2);

-- =====================================
-- TABLE MENU
-- =====================================
INSERT INTO menu (nom_menu, prix) VALUES
('Menu Solo',13.90),
('Menu Duo',24.90);
INSERT INTO client (nom_client, email) VALUES
('Dan','DAN@email.com'),
('Billy Byllie','bili@email.com');
SHOW TABLES;
SELECT * FROM focaccia;
SELECT * FROM ingredient;
SELECT * FROM boissons;
SELECT nom_focaccia
FROM focaccia
ORDER BY nom_focaccia ASC;
SELECT COUNT(*) AS total_ingredients
FROM ingredient;
SELECT AVG(prix) AS prix_moyen
FROM focaccia;
SELECT b.nom_boisson, m.nom_marque
FROM boissons b
JOIN marques m ON b.id_marque = m.id_marque
ORDER BY b.nom_boisson ASC;
SELECT i.nom_ingredient
FROM ingredient i
JOIN focaccia_ingredient fi ON i.id_ingredient = fi.id_ingredient
JOIN focaccia f ON fi.id_focaccia = f.id_focaccia
WHERE f.nom_focaccia = 'Raclaccia';
SELECT f.nom_focaccia, COUNT(fi.id_ingredient) AS nombre_ingredients
FROM focaccia f
LEFT JOIN focaccia_ingredient fi 
ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia;
SELECT f.nom_focaccia, COUNT(fi.id_ingredient) AS nb
FROM focaccia f
JOIN focaccia_ingredient fi ON f.id_focaccia = fi.id_focaccia
GROUP BY f.id_focaccia
ORDER BY nb DESC
LIMIT 1;
SELECT i.nom_ingredient
FROM ingredient i
LEFT JOIN focaccia_ingredient fi 
ON i.id_ingredient = fi.id_ingredient
WHERE fi.id_focaccia IS NULL;
SELECT f.nom_focaccia
FROM focaccia f
WHERE f.id_focaccia NOT IN (
    SELECT fi.id_focaccia
    FROM focaccia_ingredient fi
    JOIN ingredient i 
    ON fi.id_ingredient = i.id_ingredient
    WHERE i.nom_ingredient = 'Champignon'
);

