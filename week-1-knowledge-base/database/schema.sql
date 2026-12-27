-- =========================================
-- 1. USERS TABLE
-- =========================================

CREATE TABLE users (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    full_name VARCHAR(150) NOT NULL
        CHECK (LENGTH(TRIM(full_name)) > 0),

    email VARCHAR(255) NOT NULL UNIQUE
        CHECK (LENGTH(TRIM(email)) > 0),

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
-- =========================================
-- 2. CATEGORIES TABLE
-- =========================================

CREATE TABLE categories (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name VARCHAR(100) NOT NULL UNIQUE
        CHECK (LENGTH(TRIM(name)) > 0),

    description TEXT,

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
-- =========================================
-- 3. TAGS TABLE
-- =========================================

CREATE TABLE tags (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    name VARCHAR(100) NOT NULL UNIQUE
        CHECK (LENGTH(TRIM(name)) > 0),

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
-- =========================================
-- 4. DOCUMENTS TABLE
-- =========================================

CREATE TABLE documents (
    id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,

    user_id INTEGER NOT NULL,
    category_id INTEGER NOT NULL,

    title VARCHAR(255) NOT NULL
        CHECK (LENGTH(TRIM(title)) > 0),

    content TEXT NOT NULL
        CHECK (LENGTH(TRIM(content)) > 0),

    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_documents_user
        FOREIGN KEY (user_id)
        REFERENCES users(id)
        ON DELETE RESTRICT,

    CONSTRAINT fk_documents_category
        FOREIGN KEY (category_id)
        REFERENCES categories(id)
        ON DELETE RESTRICT
);
-- =========================================
-- 5. DOCUMENT_TAGS TABLE
-- =========================================

CREATE TABLE document_tags (
    document_id INTEGER NOT NULL,
    tag_id INTEGER NOT NULL,

    PRIMARY KEY (document_id, tag_id),

    CONSTRAINT fk_document_tags_document
        FOREIGN KEY (document_id)
        REFERENCES documents(id)
        ON DELETE CASCADE,

    CONSTRAINT fk_document_tags_tag
        FOREIGN KEY (tag_id)
        REFERENCES tags(id)
        ON DELETE CASCADE
);