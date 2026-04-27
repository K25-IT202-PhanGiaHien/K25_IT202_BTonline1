CREATE DATABASE BOOK_WORM;
USE BOOK_WORM;

CREATE TABLE authors (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    birth_year INT,
    nationality VARCHAR(50)
);

CREATE TABLE books (
    id INT PRIMARY KEY AUTO_INCREMENT,
    book_name VARCHAR(150) NOT NULL,
    category VARCHAR(50),
    author_id INT,
    price DECIMAL(10,2) NOT NULL DEFAULT 0 CHECK (price >= 0),
    publish_year INT,
    FOREIGN KEY (author_id) REFERENCES authors(id)
);

CREATE TABLE customers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(15) UNIQUE NOT NULL,
    registration_date DATE DEFAULT (CURRENT_DATE)
);

INSERT INTO authors (full_name, birth_year, nationality) VALUES
('Nguyễn Nhật Ánh', 1955, 'Việt Nam'),
('Agatha Christie', 1890, 'Anh'),
('Dale Carnegie', 1888, 'Mỹ');

INSERT INTO books (book_name, category, author_id, price, publish_year) VALUES
('Mắt Biếc', 'Văn học', 1, 120000, 2019),
('Cho Tôi Xin Một Vé Đi Tuổi Thơ', 'Văn học', 1, 95000, 2008),
('Án mạng trên sông Nile', 'Trinh thám', 2, 150000, 1937),
('Đắc Nhân Tâm', 'Kỹ năng', 3, 180000, 1936);

INSERT INTO customers (full_name, email, phone) VALUES
('Nguyễn Văn A', 'vana@gmail.com', '0901234567'),
('Trần Thị B', 'thib@gmail.com', '0912345678'),
('Lê Văn C', 'vanc@yahoo.com', '0923456789');

SELECT * FROM authors;
SELECT * FROM books;
SELECT * FROM customers;