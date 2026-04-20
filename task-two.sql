INSERT INTO authors (author_name) VALUES ('Тарас Шевченко'), ('Анджей Сапковський');

INSERT INTO genres (genre_name) VALUES ('Поезія'), ('Фентезі');

INSERT INTO books (title, publication_year, author_id, genre_id) VALUES 
('Кобзар', 1999, 1, 1), 
('Відьмак', 1992, 2, 2);

INSERT INTO users (username, email) VALUES ('vadym_dev', 'vadym@example.com'), ('mariia_u', 'mariia@example.com');

INSERT INTO borrowed_books (book_id, user_id, borrow_date, return_date) VALUES 
(2, 2, '2026-04-01', '2026-04-15'),
(1, 1, '2026-04-01', '2026-04-15');
