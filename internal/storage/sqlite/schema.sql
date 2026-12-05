-- SQLite. Замените учебную таблицу своими CREATE TABLE.
-- Используйте PRIMARY KEY, REFERENCES, NOT NULL, UNIQUE, CHECK по необходимости.

CREATE TABLE IF NOT EXISTS examples (
    id    INTEGER PRIMARY KEY,
    title TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS recipe(
    id INTEGER PRIMARY KEY
    title TEXT NOT NULL
    about TEXT
    category INTEGER REFERENCES category(id)
    author INTEGER REFERENCES accounts(id)
);

CREATE TABLE IF NOT EXISTS prices(
    id INTEGER PRIMARY KEY
    reg_id INTEGER NOT NULL REFERENCES region(id)
    ingredient TEXT NOT NULL REFERENCES ingredients(id)
    price INTEGER NOT NULL
    amount INTEGER NOT NULL

);

CREATE TABLE IF NOT EXISTS ingredients(
    id INTEGER PRIMARY KEY
    title TEXT NOT NULL
    about TEXT
);

CREATE TABLE IF NOT EXISTS ing_list(
    id INTEGER PRIMARY KEY
    recipe_id INTEGER NOT NULL REFERENCES recipe(id)
    ing_id INTEGER NOT NULL REFERENCES ingredients(id)
);

CREATE TABLE IF NOT EXISTS region(
    id INTEGER PRIMARY KEY
    title TEXT NOT NULL
);
CREATE TABLE IF NOT EXISTS category(
    id INTEGER PRIMARY KEY
    title TEXT NOT NULL
    about TEXT
);
CREATE TABLE IF NOT EXISTS accounts(
    id INTEGER PRIMARY KEY
    full_name TEXT
    creation_date DATETIME
);
CREATE TABLE IF NOT EXISTS ratings(
    id INTEGER PRIMARY KEY
    recipe_id INTEGER NOT NULL REFERENCES recipe(id)
    account_id INTEGER NOT NULL REFERENCES accounts(id)
    rating INTEGER NOT NULL DEFAULT 0
);
-- TODO: создайте таблицы своей предметной области.
-- Для связанных таблиц используйте REFERENCES parent_table(id).
