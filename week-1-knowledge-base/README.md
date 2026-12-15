Knowledge Base / Support Docs API

Project Overview

This project is part of the AKIBA Phase 2 Backend Development Program.

It focuses on designing and implementing a relational database for a Knowledge Base / Support Docs API using PostgreSQL and raw SQL.

The system organizes support documents into categories and tags and manages users who create documents.

Technologies Used

- Python
- PostgreSQL
- SQL
- Psycopg
- Python-dotenv
- Git and GitHub

Project Structure

week-1-knowledge-base/
├── database/
│   ├── schema.sql
│   ├── seed.sql
│   ├── queries.sql
│   └── indexes.sql
├── scripts/
│   └── connect_db.py
├── docs/
│   └── erd.png
├── .env.example
├── .gitignore
├── README.md
└── requirements.txt

Database

Database name: "knowledge_base_db"

The database will contain the following tables:

- users
- documents
- categories
- tags
- document_tags

Setup Instructions

1. Clone the repository

git clone YOUR_REPOSITORY_URL

2. Navigate to the project directory

cd week-1-knowledge-base

3. Create and activate a virtual environment

python -m venv .venv

Windows PowerShell:

.\.venv\Scripts\Activate.ps1

4. Install dependencies

pip install -r requirements.txt

5. Configure environment variables

Create a ".env" file using ".env.example" as a template and provide your PostgreSQL credentials.

6. Create the database

Create a PostgreSQL database named "knowledge_base_db".

Project Tasks

1. Environment and database setup
2. Entity Relationship Diagram (ERD)
3. Database schema design
4. Database seed data
5. SQL queries and analysis
6. Query optimization and indexing
7. Python database connection

Security

Database credentials are stored in ".env". This file must never be committed to GitHub.