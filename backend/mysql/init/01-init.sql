CREATE DATABASE IF NOT EXISTS authdb;
USE authdb;

CREATE TABLE IF NOT EXISTS Users (
    Id BIGINT PRIMARY KEY AUTO_INCREMENT,
    Username VARCHAR(50) NOT NULL,
    Email VARCHAR(255) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    CreatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    LastLoginAt TIMESTAMP NULL,
    IsActive BOOLEAN DEFAULT TRUE,
    RefreshToken VARCHAR(255) NULL,
    INDEX idx_email (Email),
    INDEX idx_username (Username)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Insert test users
-- Passwords: admin123 and test123
INSERT INTO Users (Username, Email, PasswordHash, IsActive) VALUES
('admin', 'admin@example.com', '$2a$11$ij7BwPrI.AJsZF3YJR/N9.4hkqy4kC7j1uqG4IUF7jPWEZjHCVHFy', true),
('test', 'test@example.com', '$2a$11$3O8D1kPdvXHPAWOkY4.PaOYo9q.YhwxQnQY6n5hZ9MwWbdgNxdXYy', true); 