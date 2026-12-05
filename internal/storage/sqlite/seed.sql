-- SQLite. Учебное наполнение базы.
-- ON CONFLICT ... DO NOTHING не создаёт дубликаты при перезапуске сервера.

INSERT INTO examples (id, title) VALUES
    (1, 'Первая запись'),
    (2, 'Вторая запись')
ON CONFLICT(id) DO NOTHING;

INSERT INTO region (id, title) VALUES
    (1, 'Москва')
    (2, 'Санкт-Петербург')
ON CONFLICT(id) DO NOTHING;

INSERT INTO ing_list (id) VALUES
    (1),
    (2)
ON CONFLICT(id) DO NOTHING;

INSERT INTO ingredients (id, title, about) VALUES
    (1, 'Говяжий фарш', ''),
    (2, 'Томаты', ''),
    (3, 'Картофель', '')
ON CONFLICT(id) DO NOTHING;

INSERT INTO recipe (id, title, about, category, author) VALUES
    (1, 'Котлеты', ''),
    (2, 'Драники', ''),
    (3, 'Фрикадельки', '')
ON CONFLICT(id) DO NOTHING;
-- TODO: заполните свои таблицы тестовыми данными.
-- Сначала добавляйте записи в родительские таблицы,
-- затем — в таблицы с внешними ключами.
