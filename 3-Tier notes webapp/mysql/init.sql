-- Ensure UTF-8 encoding when MySQL executes this initialization script
SET NAMES utf8mb4;
SET CHARACTER SET utf8mb4;

-- Create database if it does not already exist
CREATE DATABASE IF NOT EXISTS notes_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE notes_db;

-- Create notes table with utf8mb4 support
CREATE TABLE IF NOT EXISTS notes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content MEDIUMTEXT NOT NULL,
    color VARCHAR(20) DEFAULT '#ffffff',
    is_pinned BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Insert welcome sample notes if table is empty
-- Uses CHAR(0xE280A2 USING utf8mb4) for the bullet point (•) so encoding stays clean across systems
INSERT INTO notes (title, content, color, is_pinned)
SELECT * FROM (
    SELECT 'Welcome to Notes!' AS title, 
           CONCAT(
               'This is your mobile-style Notes web application.\n\nKey features:\n',
               CHAR(0xE280A2 USING utf8mb4), ' Create, edit, and save notes easily\n',
               CHAR(0xE280A2 USING utf8mb4), ' Pin your important notes to the top\n',
               CHAR(0xE280A2 USING utf8mb4), ' Color-code your thoughts\n',
               CHAR(0xE280A2 USING utf8mb4), ' Instant live search\n\n',
               'All notes are securely stored in your MySQL database!'
           ) AS content, 
           '#fef08a' AS color, 
           1 AS is_pinned
) AS tmp
WHERE NOT EXISTS (
    SELECT 1 FROM notes LIMIT 1
);

INSERT INTO notes (title, content, color, is_pinned)
SELECT * FROM (
    SELECT 'Project Architecture' AS title, 
           CONCAT(
               'Architecture overview:\n',
               CHAR(0xE280A2 USING utf8mb4), ' Frontend: Served by Nginx web server\n',
               CHAR(0xE280A2 USING utf8mb4), ' Reverse Proxy: Nginx proxies /api calls to the backend\n',
               CHAR(0xE280A2 USING utf8mb4), ' Backend: Express.js REST API\n',
               CHAR(0xE280A2 USING utf8mb4), ' Database: MySQL persisting all notes data'
           ) AS content, 
           '#bae6fd' AS color, 
           0 AS is_pinned
) AS tmp
WHERE (SELECT COUNT(*) FROM notes) = 1;
