USE eman_movies;
GO

INSERT INTO movie_watchlist 
(movie_id, title, rating, genere, Watch_date, platform, duration_minutes, Watched_again, language)
VALUES
(1, 'Inception', 4.50, 'Sci-Fi', '2025-01-10', 'Netflix', 148, 1, 'English'),
(2, 'Interstellar', 4.80, 'Sci-Fi', '2025-01-15', 'Netflix', 169, 1, 'English'),
(3, 'The Conjuring', 4.10, 'Horror', '2025-02-01', 'Shahid', 112, 0, 'English'),
(4, 'Sherlock Holmes', 4.30, 'Mystery', '2025-02-10', 'YouTube', 128, 1, 'English'),
(5, 'Bridgerton', 4.00, 'Romance', '2025-02-20', 'Netflix', 60, 0, 'English'),
(6, 'The Batman', 4.60, 'Action', '2025-03-01', 'Cinema', 176, 0, 'English'),
(7, 'Parasite', 4.70, 'Thriller', '2025-03-10', 'Disney+', 132, 1, 'Korean'),
(8, 'Spirited Away', 4.90, 'Animation', '2025-03-15', 'Netflix', 125, 1, 'Japanese');

SELECT * FROM movie_watchlist;
DELETE FROM movie_watchlist;