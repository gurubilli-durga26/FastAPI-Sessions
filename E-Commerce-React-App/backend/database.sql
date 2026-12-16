CREATE DATABASE IF NOT EXISTS shopease
CHARACTER SET utf8mb4;

USE shopease;
CREATE TABLE if not Exists users(
  id int AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(20) NOT null,
  email VARCHAR(20) NOT null UNIQUE,
  password_harsh VARCHAR(255) not NULL,
  is_verified BOOLEAN not NULL DEFAULT FALSE,
  created_at TIMESTAMP not NULL DEFAULT CURRENT_TIMESTAMP
);
select*from users;
DELETE FROM users
WHERE id IS NULL;
