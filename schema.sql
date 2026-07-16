CREATE TABLE books (
    id                INTEGER PRIMARY KEY AUTOINCREMENT,
    title             TEXT NOT NULL,
    place             TEXT,
    publisher         TEXT,
    year              INTEGER,
    pages             TEXT,
    series            TEXT,
    isbn              TEXT,
    edition_type      TEXT,
    format            TEXT,
    cabinet           TEXT,
    shelf             TEXT,
    call_number       TEXT,
    notes             TEXT
);

CREATE TABLE authors (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE countries (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE periods (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE themes (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE persons (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE disciplines (
    id        INTEGER PRIMARY KEY AUTOINCREMENT,
    name      TEXT NOT NULL,
    parent_id INTEGER REFERENCES disciplines(id)
);

CREATE TABLE subjects (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE museums (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE exhibitions (
    id    INTEGER PRIMARY KEY AUTOINCREMENT,
    name  TEXT NOT NULL UNIQUE
);

CREATE TABLE book_authors (
    book_id    INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    author_id  INTEGER NOT NULL REFERENCES authors(id) ON DELETE CASCADE,
    role       TEXT DEFAULT 'автор',
    PRIMARY KEY (book_id, author_id, role)
);

CREATE TABLE book_countries (
    book_id     INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    country_id  INTEGER NOT NULL REFERENCES countries(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, country_id)
);

CREATE TABLE book_periods (
    book_id    INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    period_id  INTEGER NOT NULL REFERENCES periods(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, period_id)
);

CREATE TABLE book_themes (
    book_id   INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    theme_id  INTEGER NOT NULL REFERENCES themes(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, theme_id)
);

CREATE TABLE book_persons (
    book_id    INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    person_id  INTEGER NOT NULL REFERENCES persons(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, person_id)
);

CREATE TABLE book_disciplines (
    book_id       INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    discipline_id INTEGER NOT NULL REFERENCES disciplines(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, discipline_id)
);

CREATE TABLE book_subjects (
    book_id    INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    subject_id INTEGER NOT NULL REFERENCES subjects(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, subject_id)
);

CREATE TABLE book_museums (
    book_id    INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    museum_id  INTEGER NOT NULL REFERENCES museums(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, museum_id)
);

CREATE TABLE book_exhibitions (
    book_id       INTEGER NOT NULL REFERENCES books(id) ON DELETE CASCADE,
    exhibition_id INTEGER NOT NULL REFERENCES exhibitions(id) ON DELETE CASCADE,
    PRIMARY KEY (book_id, exhibition_id)
);

CREATE INDEX idx_book_authors_author     ON book_authors(author_id);
CREATE INDEX idx_book_countries_country  ON book_countries(country_id);
CREATE INDEX idx_book_periods_period     ON book_periods(period_id);
CREATE INDEX idx_book_themes_theme       ON book_themes(theme_id);
CREATE INDEX idx_book_persons_person     ON book_persons(person_id);
CREATE INDEX idx_book_disciplines_disc   ON book_disciplines(discipline_id);
CREATE INDEX idx_book_subjects_subject   ON book_subjects(subject_id);
CREATE INDEX idx_book_museums_museum     ON book_museums(museum_id);

INSERT INTO authors (name) VALUES
    ('Вазари Дж.'), ('Соколов Г.И.'), ('Матье М.Э.'), ('Нессельштраус Ц.Г.'),
    ('Ротенберг Е.И.'), ('Дмитриева Н.А.'), ('Костеневич А.Г.'), ('Циелава С.Я.'),
    ('Петрова Т.А.'), ('Лебедянский М.С.'), ('Габричевский А.Г.');

INSERT INTO countries (name) VALUES
    ('Италия'), ('Египет'), ('Нидерланды'), ('Германия'), ('Франция'), ('Россия'), ('Латвия');

INSERT INTO periods (name) VALUES
    ('Первобытная (доисторическая) эпоха'), ('Древний период'),
    ('Античное время (эпоха Античной Греции и Римской империи)'),
    ('Средневековье'), ('Новое время'), ('Новейшее время');

INSERT INTO themes (name) VALUES
    ('Живопись'), ('Скульптура'), ('Архитектура'),
    ('История искусства (общий обзор)'), ('Монография о художнике');

INSERT INTO persons (name) VALUES ('Рафаэль Санти'), ('Штакеншнейдер А.И.');

INSERT INTO disciplines (id, name, parent_id) VALUES
    (1, 'Искусствоведение', NULL),
    (2, 'История искусства', 1),
    (3, 'История архитектуры', 1),
    (4, 'Искусство Древнего Востока', 2),
    (5, 'Античное искусство', 2),
    (6, 'Искусство Средневековья', 2),
    (7, 'Искусство Возрождения', 2),
    (8, 'Искусство Нового времени', 2),
    (9, 'Искусство Нового и Новейшего времени', 2);

INSERT INTO subjects (name) VALUES
    ('Жизнеописания художников Возрождения'),
    ('Архитектура и скульптура Древнего Рима'),
    ('Искусство и архитектура Древнего Египта'),
    ('Искусство средневековой Западной Европы'),
    ('Голландская живопись XVII века'),
    ('Искусство Северного Возрождения и Западной Европы XVII-XVIII вв., России XVIII в.'),
    ('Французская живопись из частных собраний'),
    ('Искусство и художественная культура Латвии'),
    ('Архитектурное творчество А.И. Штакеншнейдера'),
    ('Творчество Рафаэля');

INSERT INTO museums (name) VALUES ('Государственный Эрмитаж');

-- Книги
INSERT INTO books (id, title, place, publisher, year, pages, series, isbn, edition_type, format, cabinet, shelf, call_number, notes) VALUES
(1, 'Жизнеописания наиболее знаменитых живописцев, ваятелей и зодчих. Т. I', 'М.', 'Изд-во Астрель', 2001, '559 с.', NULL, '5-17-004962-5', 'монография', NULL, '1', '1', NULL, NULL),
(2, 'Искусство Древнего Рима', 'Л.', 'Искусство', 1971, '231 с.', NULL, NULL, 'монография', NULL, '2', '1', NULL, NULL),
(3, 'Искусство Древнего Египта', 'М.', 'Искусство', 1970, '199 с.', NULL, NULL, 'монография', NULL, '2', '1', NULL, NULL),
(4, 'Искусство Западной Европы в средние века', 'Л.', 'Искусство', 1964, '390 с.', NULL, NULL, 'монография', NULL, '2', '1', NULL, NULL),
(5, 'Искусство Голландии XVII в.', 'М.', 'Искусство', 1971, '235 с.', NULL, NULL, 'монография', NULL, '2', '1', NULL, NULL),
(6, 'Краткая история искусств. Вып. II: Северное возрождение; страны Западной Европы XVII и XVIII веков; Россия XVIII века', 'М.', 'Искусство', 1991, '318 с.', NULL, '5-210-00246-2', 'обзорное издание', NULL, '1', '2', NULL, 'Охватывает несколько стран и периодов одновременно'),
(7, 'Неведомые шедевры: французская живопись XIX-XX веков из частных собраний Германии', 'Нью-Йорк – СПб.', 'Изд-во Абрамс', 1995, '292 с.', NULL, NULL, 'каталог', NULL, '1', '6', NULL, 'Французская живопись из немецких собраний — пример двойной страновой привязки'),
(8, 'Искусство Латвии', 'Л.', 'Искусство', 1979, '308 с.', NULL, NULL, 'обзорное издание', NULL, '2', '1', NULL, NULL),
(9, 'Архитектор А.И. Штакеншнейдер', 'СПб.', 'Изд-во Государственного Эрмитажа', 2012, '576 с.', NULL, '978-5-93572-480-1', 'монография', NULL, '1', '6', NULL, NULL),
(10, 'Рафаэль', 'М.', 'Изобразительное искусство', 1995, '127 с.', NULL, '5-85200-347-6', 'монография', NULL, '1', '6', NULL, NULL);

INSERT INTO book_authors (book_id, author_id, role) SELECT 1, id, 'автор' FROM authors WHERE name='Вазари Дж.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 1, id, 'редактор' FROM authors WHERE name='Габричевский А.Г.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 2, id, 'автор' FROM authors WHERE name='Соколов Г.И.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 3, id, 'автор' FROM authors WHERE name='Матье М.Э.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 4, id, 'автор' FROM authors WHERE name='Нессельштраус Ц.Г.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 5, id, 'автор' FROM authors WHERE name='Ротенберг Е.И.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 6, id, 'автор' FROM authors WHERE name='Дмитриева Н.А.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 7, id, 'автор' FROM authors WHERE name='Костеневич А.Г.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 8, id, 'автор' FROM authors WHERE name='Циелава С.Я.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 9, id, 'автор' FROM authors WHERE name='Петрова Т.А.';
INSERT INTO book_authors (book_id, author_id, role) SELECT 10, id, 'автор' FROM authors WHERE name='Лебедянский М.С.';

INSERT INTO book_countries (book_id, country_id) SELECT 1, id FROM countries WHERE name='Италия';
INSERT INTO book_countries (book_id, country_id) SELECT 2, id FROM countries WHERE name='Италия';
INSERT INTO book_countries (book_id, country_id) SELECT 3, id FROM countries WHERE name='Египет';
INSERT INTO book_countries (book_id, country_id) SELECT 5, id FROM countries WHERE name='Нидерланды';
INSERT INTO book_countries (book_id, country_id) SELECT 6, id FROM countries WHERE name='Германия';
INSERT INTO book_countries (book_id, country_id) SELECT 6, id FROM countries WHERE name='Франция';
INSERT INTO book_countries (book_id, country_id) SELECT 6, id FROM countries WHERE name='Россия';
INSERT INTO book_countries (book_id, country_id) SELECT 7, id FROM countries WHERE name='Франция';
INSERT INTO book_countries (book_id, country_id) SELECT 7, id FROM countries WHERE name='Германия';
INSERT INTO book_countries (book_id, country_id) SELECT 8, id FROM countries WHERE name='Латвия';
INSERT INTO book_countries (book_id, country_id) SELECT 9, id FROM countries WHERE name='Россия';
INSERT INTO book_countries (book_id, country_id) SELECT 10, id FROM countries WHERE name='Италия';

INSERT INTO book_periods (book_id, period_id) SELECT 1, id FROM periods WHERE name='Новое время';
INSERT INTO book_periods (book_id, period_id) SELECT 2, id FROM periods WHERE name='Античное время (эпоха Античной Греции и Римской империи)';
INSERT INTO book_periods (book_id, period_id) SELECT 3, id FROM periods WHERE name='Древний период';
INSERT INTO book_periods (book_id, period_id) SELECT 4, id FROM periods WHERE name='Средневековье';
INSERT INTO book_periods (book_id, period_id) SELECT 5, id FROM periods WHERE name='Новое время';
INSERT INTO book_periods (book_id, period_id) SELECT 6, id FROM periods WHERE name='Новое время';
INSERT INTO book_periods (book_id, period_id) SELECT 7, id FROM periods WHERE name='Новое время';
INSERT INTO book_periods (book_id, period_id) SELECT 7, id FROM periods WHERE name='Новейшее время';
INSERT INTO book_periods (book_id, period_id) SELECT 8, id FROM periods WHERE name='Новое время';
INSERT INTO book_periods (book_id, period_id) SELECT 8, id FROM periods WHERE name='Новейшее время';
INSERT INTO book_periods (book_id, period_id) SELECT 9, id FROM periods WHERE name='Новое время';
INSERT INTO book_periods (book_id, period_id) SELECT 10, id FROM periods WHERE name='Новое время';

INSERT INTO book_themes (book_id, theme_id) SELECT 1, id FROM themes WHERE name='Живопись';
INSERT INTO book_themes (book_id, theme_id) SELECT 1, id FROM themes WHERE name='Скульптура';
INSERT INTO book_themes (book_id, theme_id) SELECT 1, id FROM themes WHERE name='Архитектура';
INSERT INTO book_themes (book_id, theme_id) SELECT 2, id FROM themes WHERE name='Скульптура';
INSERT INTO book_themes (book_id, theme_id) SELECT 2, id FROM themes WHERE name='Архитектура';
INSERT INTO book_themes (book_id, theme_id) SELECT 3, id FROM themes WHERE name='История искусства (общий обзор)';
INSERT INTO book_themes (book_id, theme_id) SELECT 4, id FROM themes WHERE name='История искусства (общий обзор)';
INSERT INTO book_themes (book_id, theme_id) SELECT 5, id FROM themes WHERE name='Живопись';
INSERT INTO book_themes (book_id, theme_id) SELECT 6, id FROM themes WHERE name='История искусства (общий обзор)';
INSERT INTO book_themes (book_id, theme_id) SELECT 7, id FROM themes WHERE name='Живопись';
INSERT INTO book_themes (book_id, theme_id) SELECT 8, id FROM themes WHERE name='История искусства (общий обзор)';
INSERT INTO book_themes (book_id, theme_id) SELECT 9, id FROM themes WHERE name='Архитектура';
INSERT INTO book_themes (book_id, theme_id) SELECT 9, id FROM themes WHERE name='Монография о художнике';
INSERT INTO book_themes (book_id, theme_id) SELECT 10, id FROM themes WHERE name='Живопись';
INSERT INTO book_themes (book_id, theme_id) SELECT 10, id FROM themes WHERE name='Монография о художнике';

INSERT INTO book_persons (book_id, person_id) SELECT 9, id FROM persons WHERE name='Штакеншнейдер А.И.';
INSERT INTO book_persons (book_id, person_id) SELECT 10, id FROM persons WHERE name='Рафаэль Санти';

INSERT INTO book_disciplines (book_id, discipline_id) VALUES
    (1, 7), (2, 5), (3, 4), (4, 6), (5, 8), (6, 2), (7, 9), (8, 2), (9, 3), (10, 7);

INSERT INTO book_subjects (book_id, subject_id) VALUES
    (1,1), (2,2), (3,3), (4,4), (5,5), (6,6), (7,7), (8,8), (9,9), (10,10);

INSERT INTO book_museums (book_id, museum_id) SELECT 9, id FROM museums WHERE name='Государственный Эрмитаж';
