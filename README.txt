Liquibase Docker Playground

🚀 A ready-to-use Docker setup for experimenting with Liquibase, MySQL, and phpMyAdmin.
This project is designed for learning database migrations with Liquibase in a safe, isolated environment.

Features

MySQL 8 database

phpMyAdmin UI for managing the database

Liquibase CLI container with JDBC driver

Preconfigured unique ports (no conflicts with system MySQL/phpMyAdmin)

Support for SQL/XML/YAML changelogs

Architecture
flowchart LR
    A[Liquibase CLI] --> B[(MySQL Database)]
    C[phpMyAdmin UI] --> B


This diagram shows how Liquibase and phpMyAdmin both connect to the same MySQL container.

Services & Ports
Service	Host Port	Container Port	Notes
MySQL	4306	3306	DB server (root/root)
phpMyAdmin	8088	80	http://localhost:8088

Liquibase	–	–	Run via docker exec
Getting Started
1. Clone the repo
git clone https://github.com/your-username/liquibase-docker-playground.git
cd liquibase-docker-playground

2. Start the containers
docker compose up -d

3. Access phpMyAdmin

Open http://localhost:8088

Login with:

Username: root

Password: root

4. Run Liquibase

First, enter the container:

docker exec -it liquibase bash


Then run:

liquibase update

Changelog Example

A sample changelog.sql is provided:

--liquibase formatted sql

--changeset demo:1
CREATE TABLE person (
  id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100) NOT NULL,
  age INT
);


You can add more changelogs in the liquibase/ folder.

Configuration

Database credentials are defined in docker-compose.yml:

MYSQL_ROOT_PASSWORD: root
MYSQL_DATABASE: testdb
MYSQL_USER: user
MYSQL_PASSWORD: password


Liquibase properties in liquibase/liquibase.properties:

changeLogFile: changelog.sql
url: jdbc:mysql://db:3306/testdb
username: root
password: root
classpath: /liquibase/lib/mysql-connector-j-8.4.0.jar

Useful Commands

Restart phpMyAdmin:

docker compose restart phpmyadmin


Check logs:

docker logs liquibase


Shut down everything:

docker compose down

License

MIT – free to use, learn, and extend. 🎉
