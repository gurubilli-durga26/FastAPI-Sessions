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

select*from users;
