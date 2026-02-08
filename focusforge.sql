-- =====================================================
-- FocusForge Task & Time Tracking Database
-- Demonstrates relational schema design, foreign keys,
-- joins, aggregates, and basic CRUD operations
-- =====================================================


-- Reset database so the script can be safely re-run
DROP DATABASE IF EXISTS focusforge_db;
CREATE DATABASE focusforge_db;
USE focusforge_db;


-- Users of the system
CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- High-level projects that group related tasks
CREATE TABLE projects (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);


-- Tasks assigned to users and linked to projects (many-to-one relationships)
CREATE TABLE tasks (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(100) NOT NULL,
    description TEXT,
    status VARCHAR(20) NOT NULL DEFAULT 'pending',
    hours_estimated INT,
    user_id INT NOT NULL,
    project_id INT NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (project_id) REFERENCES projects(id)
);


-- Time tracking sessions for each task (one task can have many sessions)
CREATE TABLE sessions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    task_id INT NOT NULL,
    minutes_worked INT NOT NULL,
    session_date DATE NOT NULL,
    FOREIGN KEY (task_id) REFERENCES tasks(id)
);


-- Indexes to improve performance when searching by foreign keys
CREATE INDEX idx_tasks_user_id ON tasks(user_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_sessions_task_id ON sessions(task_id);


-- Sample users
INSERT INTO users (name, email) VALUES
('Drew Stanley', 'drew@email.com'),
('Alex Kim', 'alex@email.com'),
('Jordan Lee', 'jordan@email.com');


-- Sample projects
INSERT INTO projects (name, description) VALUES
('CSE 310 SQL Project', 'Relational database project'),
('FocusForge', 'Productivity system'),
('Gym Progress', 'Workout tracking');


-- Sample tasks assigned to users and projects
INSERT INTO tasks (title, description, status, hours_estimated, user_id, project_id) VALUES
('Design schema', 'Create tables', 'complete', 2, 1, 1),
('Seed data', 'Insert test data', 'pending', 1, 1, 1),
('Write queries', 'SQL practice', 'pending', 3, 1, 1),
('Backend planning', 'Design app flow', 'pending', 2, 2, 2),
('Leg day', 'Workout session', 'pending', 2, 3, 3);


-- Sample time log sessions
INSERT INTO sessions (task_id, minutes_worked, session_date) VALUES
(1, 60, '2026-02-01'),
(1, 45, '2026-02-02'),
(2, 30, '2026-02-02'),
(3, 90, '2026-02-03'),
(3, 50, '2026-02-04'),
(4, 40, '2026-02-04'),
(5, 75, '2026-02-05');


-- View all data in each table
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM tasks;
SELECT * FROM sessions;


-- Join tasks with users and projects to show assignments
SELECT t.title, u.name, p.name
FROM tasks t
JOIN users u ON t.user_id = u.id
JOIN projects p ON t.project_id = p.id;


-- Aggregate total estimated hours per user
SELECT u.name, SUM(t.hours_estimated)
FROM users u
JOIN tasks t ON t.user_id = u.id
GROUP BY u.name;


-- Aggregate total minutes worked per task
SELECT t.title, SUM(s.minutes_worked)
FROM tasks t
JOIN sessions s ON s.task_id = t.id
GROUP BY t.title;


-- Count total number of tasks
SELECT COUNT(*) FROM tasks;


-- Update example: mark a task complete
UPDATE tasks
SET status = 'complete'
WHERE id = 2;


-- Delete example: remove short sessions
DELETE FROM sessions
WHERE id > 0 AND minutes_worked < 35;


-- Remove old view if it exists
DROP VIEW IF EXISTS task_summary;


-- Create reusable summary view of total minutes per task
CREATE VIEW task_summary AS
SELECT t.id, t.title, SUM(s.minutes_worked) AS total_minutes
FROM tasks t
LEFT JOIN sessions s ON s.task_id = t.id
GROUP BY t.id, t.title;


-- Display the summary view
SELECT * FROM task_summary;


-- Find tasks with no sessions logged
SELECT t.id, t.title
FROM tasks t
LEFT JOIN sessions s ON s.task_id = t.id
WHERE s.id IS NULL;


-- Show database structure information
SHOW TABLES;
DESCRIBE tasks;
DESCRIBE sessions;


-- Verify table contents again
SELECT * FROM tasks;
SELECT * FROM sessions;


-- Join tasks with their assigned users
SELECT t.title, u.name
FROM tasks t
JOIN users u ON t.user_id = u.id;


-- Aggregate minutes worked per task
SELECT task_id, SUM(minutes_worked)
FROM sessions
GROUP BY task_id;


-- Additional update example
UPDATE tasks SET status='complete' WHERE id=1;


-- Final view check
SELECT * FROM task_summary;
