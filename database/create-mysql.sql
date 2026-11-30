-- Run once with a MySQL administrator. Set a new password locally before use.
CREATE DATABASE IF NOT EXISTS chronicle CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
-- Create the application account with the same password you put in CHRONICLE_DB_PASSWORD.
-- CREATE USER 'chronicle'@'localhost' IDENTIFIED BY 'REPLACE_WITH_YOUR_LOCAL_PASSWORD';
-- GRANT ALL PRIVILEGES ON chronicle.* TO 'chronicle'@'localhost';
-- Flyway reads V1__schema.sql and V2__catalog.sql from src/main/resources/db/migration on app start.
