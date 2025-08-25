# Liquibase + MySQL + phpMyAdmin (Docker Setup)

This repository provides a **Docker-based environment** for running **Liquibase migrations** with a MySQL database and managing it through **phpMyAdmin**.

## 🚀 Features

- **MySQL Database** (containerized)
- **phpMyAdmin** for easy DB management
- **Liquibase** for database version control and schema migrations
- Ready-to-use `docker-compose.yml`

## 📂 Project Structure

```
.
├── docker-compose.yml   # Docker services definition
├── changelogs/          # Liquibase changelog files
├── README.md            # Project documentation
```

_(File structure may vary depending on your setup)_

## 🛠️ Prerequisites

- [Docker](https://docs.docker.com/get-docker/)
- [Docker Compose](https://docs.docker.com/compose/)
- [Liquibase CLI](https://www.liquibase.org/download)

## ▶️ Usage

1. **Clone the repository**

   ```bash
   git clone https://github.com/BaHGet/liquibase-mysql-phpmyadmin.git
   cd liquibase-mysql-phpmyadmin
   ```

2. **Start the containers**

   ```bash
   docker-compose up -d
   ```

3. **Access phpMyAdmin**

   - Open: [http://localhost:8080](http://localhost:8080)
   - Login with your MySQL credentials

4. **Run Liquibase migrations**

   ```bash
   liquibase update
   ```

   You can also run rollback, status, or validate commands as needed.

## ⚡ Common Issues

- **Driver not found error (`com.mysql.jdbc.Driver`)**

  - Ensure you are using the correct MySQL JDBC driver.
  - Update your `liquibase.properties` to use:
    ```properties
    driver: com.mysql.cj.jdbc.Driver
    ```

- **Authentication issues with GitHub**
  - Use a Personal Access Token (PAT) instead of a password when pushing code.

## 📜 License

MIT License
