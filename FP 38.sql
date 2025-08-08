create database FP38;
USE FP38;
CREATE TABLE pets (id INT, name VARCHAR(50), species VARCHAR(30));
CREATE TABLE adopters (id INT, name VARCHAR(50));
CREATE TABLE adoptions (pet_id INT, adopter_id INT, date DATE);

INSERT INTO pets VALUES (1, 'Bruno', 'Dog'), (2, 'Milo', 'Cat');
INSERT INTO adopters VALUES (1, 'Akash'), (2, 'Divya');
INSERT INTO adoptions VALUES (1, 1, '2025-07-10');

-- Unadopted pets
SELECT name FROM pets WHERE id NOT IN (SELECT pet_id FROM adoptions);
