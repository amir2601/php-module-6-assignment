-- Question 1 Query:
SELECT * FROM posts

-- Question 2 Query:
SELECT posts.title, users.name AS author_name 
FROM posts 
LEFT JOIN users ON posts.author_id = users.id

-- Question 3 Query:
INSERT INTO posts (title, slug, body, author_id) VALUES ('Fourth Post', 'fourth-post', 'This is the fourth post content', 2)

-- Question 4 Query:
UPDATE posts SET title = 'Updated First Post' WHERE posts.id = 1

-- Question 5 Query:
SELECT users.name AS author_name, COUNT(posts.id) AS total_posts
FROM users
LEFT JOIN posts ON users.id = posts.author_id
GROUP BY users.id, users.name;

-- Question 6 Query:
SELECT * FROM posts ORDER BY created_at DESC

-- Question 7 Query:
SELECT * FROM posts ORDER BY created_at DESC LIMIT 2

-- Question 8 Query:
SELECT DISTINCT posts.id, posts.title, comments.body AS comments
FROM posts
INNER JOIN comments ON posts.id = comments.post_id

-- Question 9 Query:
SELECT posts.id, posts.title, GROUP_CONCAT(tags.name SEPARATOR ', ') AS tags
FROM posts
LEFT JOIN post_tag ON posts.id = post_tag.post_id
LEFT JOIN tags ON post_tag.tag_id = tags.id
GROUP BY posts.id, posts.title