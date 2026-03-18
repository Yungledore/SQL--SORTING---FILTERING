CREATE TABLE hacker_news (
    id INTEGER PRIMARY KEY,
    title TEXT,
    author TEXT,
    score INTEGER
);
INSERT INTO hacker_news (id, title, author, score) VALUES 
(1, 'Why python is the best', 'jhonny', 450),
(2, 'the future of ai', 'daquavius', 120),
(3, 'Sqlite tips and triks', 'jhonny', 310),
(5, 'proggraming language C', 'jhonny', 600),
(6, 'computer tips', 'oliver', 89);
SELECT 
    author, 
    SUM(score) AS total_score, 
    COUNT(*) AS posts
FROM hacker_news
GROUP BY author
ORDER BY total_score DESC;