CREATE DATABASE IF NOT EXISTS YOUR_DATABASE_NAME;
USE YOUR_DATABASE_NAME;

CREATE TABLE users (
                       username VARCHAR(256) NOT NULL,
                       fullName VARCHAR(256),
                       email VARCHAR(256) UNIQUE,
                       password VARCHAR(256),
                       PRIMARY KEY (username)
);

CREATE TABLE cookies (
                         username VARCHAR(256) NOT NULL,
                         expiryDate DATE,
                         token VARCHAR(256) UNIQUE,
                         PRIMARY KEY (username),
                         FOREIGN KEY (username) REFERENCES users(username)
                             ON DELETE CASCADE
);


-- Example:
-- INSERT INTO users(username, fullName, email, password)
-- VALUES ('john', 'John Doe', 'john@example.com', '<hashed-password>');