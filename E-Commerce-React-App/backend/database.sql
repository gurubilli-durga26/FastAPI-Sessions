CREATE DATABASE IF NOT EXISTS shopease
CHARACTER SET utf8mb4;

USE shopease;
CREATE TABLE if not Exists users(
  id int AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT null,
  email VARCHAR(50) NOT null UNIQUE,
  password_harsh VARCHAR(255) not NULL,
  is_verified BOOLEAN not NULL DEFAULT FALSE,
  created_at TIMESTAMP not NULL DEFAULT CURRENT_TIMESTAMP
);
show tables;

SELECT * from users;
desc users;
SHOW COLUMNS FROM users;

ALTER TABLE users
    ADD COLUMN otp_hash VARCHAR(255) NULL,
    ADD COLUMN otp_expires_at DATETIME NULL,
    ADD COLUMN otp_sent_at DATETIME NULL,
    ADD COLUMN otp_attempts INT UNSIGNED NOT NULL DEFAULT 0;


SELECT email, is_verified, otp_sent_at, otp_expires_at
FROM users
WHERE email = 'gurubillidurga@gmail.com';
CREATE TABLE IF NOT EXISTS catalog_products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    brand VARCHAR(60) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    image VARCHAR(255) NOT NULL,
    category VARCHAR(50) NOT NULL,
    budget VARCHAR(20) NOT NULL,
    rating DECIMAL(2, 1) NOT NULL
);
show tables;
select*from catalog_products;
INSERT INTO catalog_products(
    name,brand,price,image,category,budget,rating
)values( 
    "Black Desk lamp",
    "Generic",
    899,
    "https://plus.unsplash.com/premium_photo-1770845340130-382f60b3ca6b?w=900&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
    "Home & Kitchen",
    "Low",
    4.5
),
( 
    "Kettle",
    "Generic",
    599,
    "https://images.unsplash.com/photo-1594213114663-d94db9b17125?q=80&w=2338&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D",
    "Home & Kitchen",
    "Low",
    4.0
);
delete from catalog_products where id=13;

