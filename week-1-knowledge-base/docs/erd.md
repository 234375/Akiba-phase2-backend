```mermaid
erDiagram

    USERS ||--o{ DOCUMENTS : creates

    CATEGORIES ||--o{ DOCUMENTS : contains

    DOCUMENTS ||--o{ DOCUMENT_TAGS : has

    TAGS ||--o{ DOCUMENT_TAGS : assigned_to

    USERS {
        int id PK
        varchar full_name
        varchar email UK
        timestamp created_at
    }

    CATEGORIES {
        int id PK
        varchar name UK
        text description
        timestamp created_at
    }

    TAGS {
        int id PK
        varchar name UK
        timestamp created_at
    }

    DOCUMENTS {
        int id PK
        int user_id FK
        int category_id FK
        varchar title
        text content
        timestamp created_at
        timestamp updated_at
    }

    DOCUMENT_TAGS {
        int document_id PK, FK
        int tag_id PK, FK
    }
```
