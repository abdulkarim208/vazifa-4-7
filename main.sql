
SHOW DATABASES;

CREATE DATABASE kutubxona;

USE kutubxona;

SHOW DATABASES;


CREATE TABLE books(
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100),
    author_id INT,
    year INT,
    category VARCHAR(30)
);

INSERT INTO books (title, author_id, year, category)
VALUES
('Otkan kunlar', 1, 1925, 'Roman'),
('Mehrobdan chayon', 1, 1929, 'Roman'),
('Sariq devni minib', 2, 1968, 'Sarguzasht'),
('Shum bola', 3, 1936, 'Qissa'),
('Ikki eshik orasi', 4, 1986, 'Roman');

SELECT * FROM books;

UPDATE books
SET year = 1926
WHERE id = 1;

SELECT * FROM books;

DELETE FROM books
WHERE id = 3;

SELECT * FROM books;

SELECT category, COUNT(*) AS kitoblar_soni
FROM books
GROUP BY category;

CREATE TABLE authors(
    id INT PRIMARY KEY AUTO_INCREMENT,
    author_name VARCHAR(50)
);

INSERT INTO authors (author_name)
VALUES
('Abdulla Qodiriy'),
('Xudoyberdi Toxtaboyev'),
('Gafur Gulom'),
('Otkir Hoshimov');

SELECT books.title, authors.author_name
FROM books
JOIN authors
ON books.author_id = authors.id;