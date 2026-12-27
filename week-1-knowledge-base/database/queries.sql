-- =====================================================
-- AKIBA PHASE 2 - WEEK 1
-- TASK 5: ANALYTICAL SQL QUERIES
-- Knowledge Base / Support Docs API
-- =====================================================


-- =====================================================
-- QUERY 1: Number of documents created by each user
-- Concepts: JOIN, COUNT(), GROUP BY
-- =====================================================

SELECT
    u.id,
    u.full_name,
    COUNT(d.id) AS total_documents
FROM users u
LEFT JOIN documents d
    ON u.id = d.user_id
GROUP BY
    u.id,
    u.full_name
ORDER BY total_documents DESC;


-- =====================================================
-- QUERY 2: Number of documents in each category
-- Concepts: JOIN, COUNT(), GROUP BY
-- =====================================================

SELECT
    c.id,
    c.name AS category_name,
    COUNT(d.id) AS total_documents
FROM categories c
LEFT JOIN documents d
    ON c.id = d.category_id
GROUP BY
    c.id,
    c.name
ORDER BY total_documents DESC;


-- =====================================================
-- QUERY 3: Most frequently used tags
-- Concepts: JOIN, COUNT(), GROUP BY, ORDER BY
-- =====================================================

SELECT
    t.id,
    t.name AS tag_name,
    COUNT(dt.document_id) AS usage_count
FROM tags t
LEFT JOIN document_tags dt
    ON t.id = dt.tag_id
GROUP BY
    t.id,
    t.name
ORDER BY usage_count DESC, t.name ASC;


-- =====================================================
-- QUERY 4: Users who created more than three documents
-- Concepts: JOIN, COUNT(), GROUP BY, HAVING
-- =====================================================

SELECT
    u.id,
    u.full_name,
    COUNT(d.id) AS total_documents
FROM users u
INNER JOIN documents d
    ON u.id = d.user_id
GROUP BY
    u.id,
    u.full_name
HAVING COUNT(d.id) > 3
ORDER BY total_documents DESC;


-- =====================================================
-- QUERY 5: Number of documents associated with each tag
-- Concepts: JOIN, COUNT(), GROUP BY
-- =====================================================

SELECT
    t.name AS tag_name,
    COUNT(DISTINCT d.id) AS total_documents
FROM tags t
LEFT JOIN document_tags dt
    ON t.id = dt.tag_id
LEFT JOIN documents d
    ON dt.document_id = d.id
GROUP BY
    t.id,
    t.name
ORDER BY total_documents DESC, t.name ASC;


-- =====================================================
-- END 
-- =====================================================