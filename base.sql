--MySQL
CREATE DATABASE IF NOT EXISTS minitemplate;
use minitemplate; 

CREATE TABLE product(
  id INT AUTO_INCREMENT PRIMARY KEY,
  nom VARCHAR(100) NOT NULL,
  prix DECIMAL(10,2) NOT NULL,
  urlimage VARCHAR(255) NOT NULL,
  descriptionP TEXT  
);

INSERT INTO product (nom, prix, urlimage, descriptionP) VALUES
('Smartphone Ultra Pro', 125000.00, '/assets/images/1.jpg', 'Le dernier cri de la technologie mobile. Écran OLED, appareil photo 108 MP, et batterie longue durée.'),
('Écouteurs sans Fil X9', 25000.00, '/assets/images/2.jpg', 'Qualité audio exceptionnelle avec réduction de bruit active. Étui de chargement compact.'),
('Clavier Mécanique RGB', 45000.00, '/assets/images/3.jpg', 'Touches réactives et personnalisables, idéal pour le gaming et la frappe intensive.'),
('Souris Ergonomique Sans Fil', 18000.00, '/assets/images/4.jpg', 'Confort optimal pour de longues heures de travail. Capteur haute précision.'),
('Tablette Tactile Écran Rétina', 89000.00, '/assets/images/5.jpg', 'Puissance et légèreté. Idéale pour le travail, les études et le divertissement. Écran haute résolution et autonomie record.');