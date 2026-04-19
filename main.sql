CREATE TABLE authors (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT NOT NULL,
    author_id INTEGER NOT NULL REFERENCES authors(id),
    category_id INTEGER NOT NULL REFERENCES categories(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
    id SERIAL PRIMARY KEY,
    content TEXT NOT NULL,
    post_id INTEGER NOT NULL REFERENCES posts(id),
    author_id INTEGER NOT NULL REFERENCES authors(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE post_categories (
    post_id INTEGER NOT NULL REFERENCES posts(id),
    category_id INTEGER NOT NULL REFERENCES categories(id),
    PRIMARY KEY (post_id, category_id)
);

INSERT INTO authors (name, email, bio) VALUES
('John Doe', 'john@example.com', 'This is John Doe'),
('Jane Doe', 'jane@example.com', 'This is Jane Doe'),
('Bob Smith', 'bob@example.com', 'This is Bob Smith');

INSERT INTO categories (name, slug) VALUES
('Technology', 'technology'),
('Travel', 'travel'),
('Food', 'food');

INSERT INTO posts (title, content, author_id, category_id) VALUES
('My first post', 'This is my first post', 1, 1),
('My second post', 'This is my second post', 2, 2),
('My third post', 'This is my third post', 3, 3);

INSERT INTO comments (content, post_id, author_id) VALUES
('Great post!', 1, 1),
('Nice post!', 2, 2),
('Good post!', 3, 3);

INSERT INTO post_categories (post_id, category_id) VALUES
(1, 1),
(2, 2),
(3, 3);

SELECT * FROM authors;
SELECT * FROM categories;
SELECT * FROM posts;
SELECT * FROM comments;
SELECT * FROM post_categories;

SELECT p.id, p.title, p.content, a.name AS author, c.name AS category 
FROM posts p 
JOIN authors a ON p.author_id = a.id 
JOIN categories c ON p.category_id = c.id;

SELECT p.id, p.title, p.content, a.name AS author, c.name AS category, COUNT(co.id) AS comment_count 
FROM posts p 
JOIN authors a ON p.author_id = a.id 
JOIN categories c ON p.category_id = c.id 
LEFT JOIN comments co ON p.id = co.post_id 
GROUP BY p.id, p.title, p.content, a.name, c.name;

SELECT c.name AS category, COUNT(p.id) AS post_count 
FROM categories c 
JOIN posts p ON c.id = p.category_id 
GROUP BY c.name 
ORDER BY post_count DESC;

SELECT a.name AS author, COUNT(p.id) AS post_count 
FROM authors a 
JOIN posts p ON a.id = p.author_id 
GROUP BY a.name 
ORDER BY post_count DESC;