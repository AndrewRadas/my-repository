CREATE TABLE IF NOT EXISTS pg_items (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL
);

INSERT INTO pg_items (title) VALUES
    ('Запись из PostgreSQL #1'),
    ('Запись из PostgreSQL #2');
