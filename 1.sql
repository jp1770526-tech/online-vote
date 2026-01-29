CREATE DATABASE college_poll;
USE college_poll;

-- Table to store voters
CREATE TABLE voters (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50),
    roll VARCHAR(20) UNIQUE,
    voted BOOLEAN DEFAULT FALSE
);

-- Table for poll questions
CREATE TABLE questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_text VARCHAR(255) NOT NULL
);

-- Table for options
CREATE TABLE options (
    id INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT,
    option_text VARCHAR(100),
    votes INT DEFAULT 0,
    FOREIGN KEY(question_id) REFERENCES questions(id)
);

-- Insert sample question and 4 options
INSERT INTO questions(question_text) VALUES
('Which fest theme should we choose?');

INSERT INTO options(question_id, option_text) VALUES
(1,'Cultural'),
(1,'Tech'),
(1,'Sports'),
(1,'Environment');