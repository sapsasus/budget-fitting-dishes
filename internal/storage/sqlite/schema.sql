-- Регионы
CREATE TABLE IF NOT EXISTS region (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL UNIQUE
);

-- Категории рецептов
CREATE TABLE IF NOT EXISTS category (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL UNIQUE,
    description TEXT
);

-- Пользователи
CREATE TABLE IF NOT EXISTS accounts (
    id INTEGER PRIMARY KEY,
    full_name TEXT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- Справочник ингредиентов
CREATE TABLE IF NOT EXISTS ingredients (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL UNIQUE,
    description TEXT
);

-- Рецепты
CREATE TABLE IF NOT EXISTS recipe (
    id INTEGER PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    category_id INTEGER NOT NULL REFERENCES category(id),
    author_id INTEGER NOT NULL REFERENCES accounts(id),
    price INTEGER CHECK (price >= 0)
);

-- Региональные цены на ингредиенты
CREATE TABLE IF NOT EXISTS prices (
    id INTEGER PRIMARY KEY,
    reg_id INTEGER NOT NULL REFERENCES region(id),
    ingredient_id INTEGER NOT NULL REFERENCES ingredients(id),
    price INTEGER NOT NULL CHECK (price >= 0),
    amount INTEGER NOT NULL CHECK (amount > 0),
    UNIQUE (reg_id, ingredient_id)
);

-- Ингредиенты, необходимые для приготовления рецепта
CREATE TABLE IF NOT EXISTS ing_list (
    id INTEGER PRIMARY KEY,
    recipe_id INTEGER NOT NULL
        REFERENCES recipe(id) ON DELETE CASCADE,
    ing_id INTEGER NOT NULL
        REFERENCES ingredients(id),
    -- Необходимое количество ингредиента в килограммах
    amount INTEGER NOT NULL CHECK (amount > 0),
    UNIQUE (recipe_id, ing_id)
);

-- Оценки рецептов
CREATE TABLE IF NOT EXISTS ratings (
    id INTEGER PRIMARY KEY,
    recipe_id INTEGER NOT NULL
        REFERENCES recipe(id) ON DELETE CASCADE,
    account_id INTEGER NOT NULL
        REFERENCES accounts(id),

    -- 1  — положительная оценка
    -- 0  — нейтральная оценка
    -- -1 — отрицательная оценка
    rating INTEGER NOT NULL DEFAULT 0
        CHECK (rating IN (-1, 0, 1)),
    UNIQUE (recipe_id, account_id)
);