-- =====================================================
-- AKIBA PHASE 2 - WEEK 1
-- TASK 4: INSERT SAMPLE DATA
-- Knowledge Base / Support Docs API
-- =====================================================

BEGIN;

-- =====================================================
-- 1. USERS (5 USERS)
-- =====================================================

INSERT INTO users (full_name, email) VALUES
('Abebe Kebede', 'abebe@example.com'),
('Hana Mohammed', 'hana@example.com'),
('Dawit Tesfaye', 'dawit@example.com'),
('Mekdes Alemu', 'mekdes@example.com'),
('Yusuf Ibrahim', 'yusuf@example.com')
ON CONFLICT (email) DO NOTHING;


-- =====================================================
-- 2. CATEGORIES (5 CATEGORIES)
-- =====================================================

INSERT INTO categories (name, description) VALUES
('Python Programming', 'Python programming tutorials and guides'),
('Web Development', 'Frontend and backend web development'),
('Database Management', 'Database design, SQL and management'),
('API Development', 'REST APIs and backend service development'),
('Software Engineering', 'Software architecture, testing and best practices')
ON CONFLICT (name) DO NOTHING;


-- =====================================================
-- 3. TAGS (12 TAGS)
-- =====================================================

INSERT INTO tags (name) VALUES
('Python'),
('Django'),
('PostgreSQL'),
('SQL'),
('REST API'),
('Authentication'),
('Testing'),
('Security'),
('Git'),
('Database Design'),
('Backend'),
('Software Architecture')
ON CONFLICT (name) DO NOTHING;


-- =====================================================
-- 4. DOCUMENTS (20 DOCUMENTS)
-- =====================================================

INSERT INTO documents (
    user_id,
    category_id,
    title,
    content
)
SELECT
    u.id,
    c.id,
    sample.title,
    sample.content
FROM (
    VALUES

    ('Python Basics',
     'Introduction to Python syntax, variables, data types, operators and basic programming concepts.',
     'abebe@example.com', 'Python Programming'),

    ('Python Functions',
     'Learn how to define functions, pass arguments, return values and organize reusable Python code.',
     'hana@example.com', 'Python Programming'),

    ('Python Object-Oriented Programming',
     'Understand classes, objects, inheritance, encapsulation and polymorphism in Python.',
     'dawit@example.com', 'Python Programming'),

    ('Python Exception Handling',
     'Learn how to handle runtime errors using try, except, else and finally blocks.',
     'mekdes@example.com', 'Python Programming'),

    ('Introduction to Django',
     'Learn the Django framework, project structure, applications, settings and URL configuration.',
     'yusuf@example.com', 'Web Development'),

    ('Django Models and ORM',
     'Understand Django models, database migrations and how to interact with databases using the ORM.',
     'abebe@example.com', 'Web Development'),

    ('Django Authentication',
     'Learn how Django manages user accounts, login, logout, passwords and permissions.',
     'hana@example.com', 'Web Development'),

    ('Introduction to PostgreSQL',
     'An introduction to PostgreSQL, relational databases, database creation and basic administration.',
     'dawit@example.com', 'Database Management'),

    ('SQL Queries for Beginners',
     'Learn SELECT, INSERT, UPDATE and DELETE statements for managing relational database records.',
     'mekdes@example.com', 'Database Management'),

    ('Database Normalization',
     'Understand database normalization, first normal form, second normal form and third normal form.',
     'yusuf@example.com', 'Database Management'),

    ('Database Relationships',
     'Learn one-to-one, one-to-many and many-to-many relationships using primary and foreign keys.',
     'abebe@example.com', 'Database Management'),

    ('REST API Fundamentals',
     'Understand REST principles, HTTP methods, status codes and resource-based API design.',
     'hana@example.com', 'API Development'),
     ('Building APIs with Python',
     'Learn how to create backend API endpoints using Python frameworks.',
     'dawit@example.com', 'API Development'),

    ('API Authentication',
     'Understand authentication methods, tokens and secure access to protected API endpoints.',
     'mekdes@example.com', 'API Development'),

    ('API Error Handling',
     'Learn how to return meaningful HTTP error responses and handle unexpected API failures.',
     'yusuf@example.com', 'API Development'),

    ('Software Testing Fundamentals',
     'Introduction to unit testing, integration testing and the importance of software quality.',
     'abebe@example.com', 'Software Engineering'),

    ('Git and GitHub Basics',
     'Learn version control, repositories, commits, branches and collaboration using Git and GitHub.',
     'hana@example.com', 'Software Engineering'),

    ('Software Architecture Principles',
     'Understand modularity, separation of concerns, maintainability and scalable software design.',
     'dawit@example.com', 'Software Engineering'),

    ('Secure Software Development',
     'Explore common security risks and practices for building safer software applications.',
     'mekdes@example.com', 'Software Engineering'),

    ('Backend Development Best Practices',
     'Learn code organization, validation, error handling, documentation and maintainable backend development.',
     'yusuf@example.com', 'Software Engineering')

) AS sample(title, content, email, category_name)

JOIN users u
    ON u.email = sample.email

JOIN categories c
    ON c.name = sample.category_name

WHERE NOT EXISTS (
    SELECT 1
    FROM documents existing
    WHERE existing.title = sample.title
);


-- =====================================================
-- 5. DOCUMENT-TAG RELATIONSHIPS
-- =====================================================

INSERT INTO document_tags (document_id, tag_id)

SELECT
    d.id,
    t.id

FROM (
    VALUES

    ('Python Basics', 'Python'),
    ('Python Basics', 'Backend'),

    ('Python Functions', 'Python'),
    ('Python Functions', 'Testing'),

    ('Python Object-Oriented Programming', 'Python'),
    ('Python Object-Oriented Programming', 'Software Architecture'),

    ('Python Exception Handling', 'Python'),
    ('Python Exception Handling', 'Testing'),

    ('Introduction to Django', 'Django'),
    ('Introduction to Django', 'Backend'),

    ('Django Models and ORM', 'Django'),
    ('Django Models and ORM', 'PostgreSQL'),

    ('Django Authentication', 'Django'),
    ('Django Authentication', 'Authentication'),

    ('Introduction to PostgreSQL', 'PostgreSQL'),
    ('Introduction to PostgreSQL', 'Database Design'),

    ('SQL Queries for Beginners', 'SQL'),
    ('SQL Queries for Beginners', 'PostgreSQL'),

    ('Database Normalization', 'Database Design'),
    ('Database Normalization', 'SQL'),

    ('Database Relationships', 'Database Design'),
    ('Database Relationships', 'PostgreSQL'),

    ('REST API Fundamentals', 'REST API'),
    ('REST API Fundamentals', 'Backend'),

    ('Building APIs with Python', 'Python'),
    ('Building APIs with Python', 'REST API'),

    ('API Authentication', 'Authentication'),
    ('API Authentication', 'Security'),

    ('API Error Handling', 'REST API'),
    ('API Error Handling', 'Testing'),

    ('Software Testing Fundamentals', 'Testing'),
    ('Software Testing Fundamentals', 'Software Architecture'),

    ('Git and GitHub Basics', 'Git'),
    ('Git and GitHub Basics', 'Backend'),

    ('Software Architecture Principles', 'Software Architecture'),
    ('Software Architecture Principles', 'Backend'),

    ('Secure Software Development', 'Security'),
    ('Secure Software Development', 'Testing'),

    ('Backend Development Best Practices', 'Backend'),
    ('Backend Development Best Practices', 'Software Architecture')

) AS relationships(document_title, tag_name)

JOIN documents d
    ON d.title = relationships.document_title

JOIN tags t
    ON t.name = relationships.tag_name

ON CONFLICT (document_id, tag_id) DO NOTHING;


COMMIT;
-- =====================================================

-- =====================================================