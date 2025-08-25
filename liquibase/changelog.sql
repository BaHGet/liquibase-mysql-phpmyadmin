--liquibase formatted sql

--changeset abdelrahman:1
CREATE TABLE person (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  age INT
);
