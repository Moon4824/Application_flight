-- =====================================================
-- Données de test : slofa_app (SQLite)
-- À exécuter APRÈS le script de création des tables
-- =====================================================

PRAGMA foreign_keys = ON;

-- =====================================================
-- Rôles
-- =====================================================
-- INSERT INTO role (nom) VALUES
    -- ('admin'),
    -- ('utilisateur'),
    -- ('moderateur');
-- pour hasher le mo de passe on utilise : php -r 'echo password_hash("admin", PASSWORD_DEFAULT);'
-- =====================================================
-- Utilisateurs (mot de passe = hash factice bcrypt)
-- =====================================================
INSERT INTO user (nom, prenom, email, mot_de_passe, date_ajout, role_id) VALUES
    ('Rakoto',   'Jean',    'jean.rakoto@example.com',    '$2y$10$Y1fvE/o2z9pd0.IIQ8meEOtOp1uuGRBntnmer2NwIdOOJSC96OiMe', '2024-01-10 08:30:00', 1),
    ('Randria',  'Marie',   'marie.randria@example.com',  '$2y$10$dUcRDORSBVVvvOOZxIhjSO5CHm5e4wjza6U3FxTrLkclva51jOzUe', '2024-02-15 10:00:00', 2),
    ('Rabe',     'Paul',    'paul.rabe@example.com',      '$2y$10$dUcRDORSBVVvvOOZxIhjSO5CHm5e4wjza6U3FxTrLkclva51jOzUe', '2024-03-01 14:20:00', 2),
    ('Andria',   'Soa',     'soa.andria@example.com',     '$2y$10$dUcRDORSBVVvvOOZxIhjSO5CHm5e4wjza6U3FxTrLkclva51jOzUe', '2024-03-20 09:15:00', 2),
    ('Razafy',   'Lova',    'lova.razafy@example.com',    '$2y$10$dUcRDORSBVVvvOOZxIhjSO5CHm5e4wjza6U3FxTrLkclva51jOzUe', '2024-04-05 16:45:00', 2);
    
-- =====================================================
-- Compositeurs
-- =====================================================
INSERT INTO compositeur (nom) VALUES
    ('Jean-Baptiste Lully'),
    ('Claudio Monteverdi'),
    ('Johann Sebastian Bach'),
    ('Wolfgang Amadeus Mozart'),
    ('Ludwig van Beethoven'),
    ('Antonio Vivaldi'),
    ('Georg Friedrich Haendel');

-- =====================================================
-- Catégories
-- =====================================================
INSERT INTO categorie (nom) VALUES
    ('Chant grégorien'),
    ('Motet'),
    ('Messe'),
    ('Cantate'),
    ('Hymne'),
    ('Psaume'),
    ('Opéra');

-- =====================================================
-- Solfas
-- =====================================================
INSERT INTO solfa (titre, compositeur_id, tonalite, parole, lien_image, categorie_id) VALUES
    ('Laudate Dominum',       3, 'Ré majeur',   'Laudate Dominum omnes gentes...',        '/images/solfa/laudate_dominum.png',     6),
    ('Ave Verum Corpus',      4, 'Ré majeur',   'Ave verum corpus natum de Maria Virgine...', '/images/solfa/ave_verum.png',        3),
    ('Magnificat',            3, 'Mi bémol',    'Magnificat anima mea Dominum...',        '/images/solfa/magnificat.png',          4),
    ('Gloria in Excelsis',    6, 'Sol majeur',  'Gloria in excelsis Deo...',              '/images/solfa/gloria.png',              3),
    ('Hallelujah',            7, 'Ré majeur',   'Hallelujah, for the Lord God omnipotent reigneth...', '/images/solfa/hallelujah.png', 5),
    ('Ode to Joy',            5, 'Ré majeur',   'Freude, schöner Götterfunken...',         '/images/solfa/ode_to_joy.png',          5),
    ('Cantate BWV 147',       3, 'Sol majeur',  'Jesu, joy of man''s desiring...',         '/images/solfa/bwv147.png',              4),
    ('Veni Creator Spiritus', 2, 'Do majeur',   'Veni Creator Spiritus...',                '/images/solfa/veni_creator.png',        5),
    ('Te Deum',               1, 'Ré majeur',   'Te Deum laudamus...',                     '/images/solfa/te_deum.png',             5),
    ('Exsultate Jubilate',    4, 'Fa majeur',   'Exsultate, jubilate...',                  '/images/solfa/exsultate.png',           4),
    ('Stabat Mater',          6, 'Fa mineur',   'Stabat Mater dolorosa...',                '/images/solfa/stabat_mater.png',        6),
    ('Requiem',               5, 'Ré mineur',   'Requiem aeternam dona eis...',            '/images/solfa/requiem.png',             3),
    ('Jesu meine Freude',     3, 'Mi mineur',   'Jesu meine Freude...',                    '/images/solfa/jesu_meine_freude.png',   2),
    ('Orfeo',                 2, 'La majeur',   'Ritornello...',                           '/images/solfa/orfeo.png',               7),
    ('Miserere',              6, 'Do mineur',   'Miserere mei, Deus...',                   '/images/solfa/miserere.png',            6);

-- =====================================================
-- Corbeille (quelques solfas supprimées)
-- =====================================================
INSERT INTO corbeille (solfa_id, date_suppression) VALUES
    (8,  '2024-04-10 11:00:00'),
    (13, '2024-04-12 15:30:00'),
    (14, '2024-04-18 09:00:00');

-- =====================================================
-- Vues des solfas par les utilisateurs
-- =====================================================
INSERT INTO vue_solfa (solfa_id, user_id, date_vue) VALUES
    (1,  1, '2024-05-01 10:00:00'),
    (1,  2, '2024-05-01 10:05:00'),
    (1,  3, '2024-05-02 08:30:00'),
    (2,  1, '2024-05-02 09:00:00'),
    (2,  4, '2024-05-03 14:15:00'),
    (3,  2, '2024-05-03 16:00:00'),
    (4,  3, '2024-05-04 11:20:00'),
    (5,  1, '2024-05-05 07:45:00'),
    (5,  5, '2024-05-05 09:10:00'),
    (6,  2, '2024-05-06 13:00:00'),
    (7,  4, '2024-05-07 15:30:00'),
    (9,  1, '2024-05-08 10:00:00'),
    (10, 3, '2024-05-08 11:45:00'),
    (11, 5, '2024-05-09 08:20:00'),
    (12, 1, '2024-05-10 17:00:00'),
    (15, 2, '2024-05-11 12:30:00');