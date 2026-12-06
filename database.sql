BEGIN;

CREATE TABLE users (
 user_id INT PRIMARY KEY,
 username VARCHAR(50) NOT NULL,
 email VARCHAR(50) UNIQUE NOT NULL,
 password VARCHAR NOT NULL
);

CREATE TABLE genre (
 genre_id INT PRIMARY KEY,
 genre_name VARCHAR(50) NOT NULL
);

CREATE TABLE movie (
 movie_id INT PRIMARY KEY,
 title VARCHAR(50) NOT NULL,
 release_year INT CHECK (release_year BETWEEN 1850 AND 2100),
 runtime INT,
 genre_id INT REFERENCES genre(genre_id)
);

CREATE TABLE watchlist (
 watchlist_id INT PRIMARY KEY,
 user_id INT NOT NULL REFERENCES users(user_id),
 name VARCHAR(50) NOT NULL
);

CREATE TABLE rating (
 rating_id INT PRIMARY KEY,
 user_id INT NOT NULL REFERENCES users(user_id),
 movie_id INT NOT NULL REFERENCES movie(movie_id),
 rating_value INT NOT NULL CHECK (rating_value BETWEEN 1 AND 5)
);

CREATE TABLE watchlist_item (
 watchlist_item_id INT PRIMARY KEY,
 watchlist_id INT NOT NULL REFERENCES watchlist(watchlist_id),
 movie_id INT NOT NULL REFERENCES movie(movie_id)
);

CREATE TABLE makes (
 user_id INT REFERENCES users(user_id),
 rating_id INT REFERENCES rating(rating_id),
 PRIMARY KEY (user_id, rating_id)
);

CREATE TABLE creates (
 user_id INT REFERENCES users(user_id),
 watchlist_id INT REFERENCES watchlist(watchlist_id),
 PRIMARY KEY (user_id, watchlist_id)
);

CREATE TABLE contains_item (
 watchlist_id INT REFERENCES watchlist(watchlist_id),
 watchlist_item_id INT REFERENCES watchlist_item(watchlist_item_id),
 PRIMARY KEY (watchlist_item_id, watchlist_id)
);

CREATE TABLE item_of (
 watchlist_item_id INT REFERENCES watchlist_item(watchlist_item_id),
 movie_id INT REFERENCES movie(movie_id),
 PRIMARY KEY (watchlist_item_id, movie_id)
);

CREATE TABLE rates (
 rating_id INT REFERENCES rating(rating_id),
 movie_id INT REFERENCES movie(movie_id),
 PRIMARY KEY (rating_id, movie_id)
);

CREATE TABLE has (
 genre_id INT REFERENCES genre(genre_id),
 movie_id INT REFERENCES movie(movie_id),
 PRIMARY KEY (genre_id, movie_id)
);

INSERT INTO public.users (user_id, username, email, password) VALUES (1, 'john123', 'john@example.com', 'demo_hash_001');
INSERT INTO public.users (user_id, username, email, password) VALUES (2, 'emma456', 'emma@example.com', 'demo_hash_002');
INSERT INTO public.users (user_id, username, email, password) VALUES (3, 'alex789', 'alex@example.com', 'demo_hash_003');
INSERT INTO public.users (user_id, username, email, password) VALUES (4, 'sarah321', 'sarah@example.com', 'demo_hash_004');
INSERT INTO public.users (user_id, username, email, password) VALUES (5, 'mike654', 'mike@example.com', 'demo_hash_005');
INSERT INTO public.genre (genre_id, genre_name) VALUES (1, 'Action');
INSERT INTO public.genre (genre_id, genre_name) VALUES (2, 'Comedy');
INSERT INTO public.genre (genre_id, genre_name) VALUES (3, 'Drama');
INSERT INTO public.genre (genre_id, genre_name) VALUES (4, 'Science Fiction');
INSERT INTO public.genre (genre_id, genre_name) VALUES (5, 'Horror');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (1, 'The Dark Knight', 2008, 152, '1');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (2, 'Inception', 2010, 148, '4');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (3, 'Interstellar', 2014, 169, '4');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (4, 'The Hangover', 2009, 100, '2');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (5, 'Titanic', 1997, 195, '3');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (6, 'The Conjuring', 2013, 112, '5');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (7, 'Avengers Endgame', 2019, 181, '1');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (8, 'Joker', 2019, 122, '3');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (9, 'Superbad', 2007, 113, '2');
INSERT INTO public.movie (movie_id, title, release_year, runtime, genre_id) VALUES (10, 'A Quiet Place', 2018, 90, '5');
INSERT INTO public.watchlist (watchlist_id, user_id, name) VALUES (1, 1, 'My Favorite Movies');
INSERT INTO public.watchlist (watchlist_id, user_id, name) VALUES (2, 2, 'Weekend Watchlist');
INSERT INTO public.watchlist (watchlist_id, user_id, name) VALUES (3, 3, 'Sci-Fi Collection');
INSERT INTO public.watchlist (watchlist_id, user_id, name) VALUES (4, 4, 'Comedy Movies');
INSERT INTO public.watchlist (watchlist_id, user_id, name) VALUES (5, 5, 'Must Watch Movies');
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (1, 1, 1, 5);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (2, 2, 2, 4);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (3, 3, 3, 5);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (4, 4, 4, 3);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (5, 5, 5, 4);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (6, 1, 6, 4);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (7, 2, 7, 5);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (8, 3, 8, 4);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (9, 4, 9, 3);
INSERT INTO public.rating (rating_id, user_id, movie_id, rating_value) VALUES (10, 5, 10, 5);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (1, 1, 1);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (2, 1, 2);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (3, 2, 3);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (4, 2, 4);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (5, 3, 2);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (6, 3, 3);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (7, 4, 4);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (8, 4, 9);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (9, 5, 7);
INSERT INTO public.watchlist_item (watchlist_item_id, watchlist_id, movie_id) VALUES (10, 5, 10);
INSERT INTO public.makes (user_id, rating_id) VALUES (1, 1);
INSERT INTO public.makes (user_id, rating_id) VALUES (2, 2);
INSERT INTO public.makes (user_id, rating_id) VALUES (3, 3);
INSERT INTO public.makes (user_id, rating_id) VALUES (4, 4);
INSERT INTO public.makes (user_id, rating_id) VALUES (5, 5);
INSERT INTO public.makes (user_id, rating_id) VALUES (1, 6);
INSERT INTO public.makes (user_id, rating_id) VALUES (2, 7);
INSERT INTO public.makes (user_id, rating_id) VALUES (3, 8);
INSERT INTO public.makes (user_id, rating_id) VALUES (4, 9);
INSERT INTO public.makes (user_id, rating_id) VALUES (5, 10);
INSERT INTO public.creates (user_id, watchlist_id) VALUES (1, 1);
INSERT INTO public.creates (user_id, watchlist_id) VALUES (2, 2);
INSERT INTO public.creates (user_id, watchlist_id) VALUES (3, 3);
INSERT INTO public.creates (user_id, watchlist_id) VALUES (4, 4);
INSERT INTO public.creates (user_id, watchlist_id) VALUES (5, 5);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (1, 1);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (1, 2);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (2, 3);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (2, 4);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (3, 5);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (3, 6);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (4, 7);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (4, 8);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (5, 9);
INSERT INTO public.contains_item (watchlist_id, watchlist_item_id) VALUES (5, 10);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (1, 1);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (2, 2);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (3, 3);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (4, 4);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (5, 2);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (6, 3);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (7, 4);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (8, 9);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (9, 7);
INSERT INTO public.item_of (watchlist_item_id, movie_id) VALUES (10, 10);
INSERT INTO public.rates (rating_id, movie_id) VALUES (1, 1);
INSERT INTO public.rates (rating_id, movie_id) VALUES (2, 2);
INSERT INTO public.rates (rating_id, movie_id) VALUES (3, 3);
INSERT INTO public.rates (rating_id, movie_id) VALUES (4, 4);
INSERT INTO public.rates (rating_id, movie_id) VALUES (5, 5);
INSERT INTO public.rates (rating_id, movie_id) VALUES (6, 6);
INSERT INTO public.rates (rating_id, movie_id) VALUES (7, 7);
INSERT INTO public.rates (rating_id, movie_id) VALUES (8, 8);
INSERT INTO public.rates (rating_id, movie_id) VALUES (9, 9);
INSERT INTO public.rates (rating_id, movie_id) VALUES (10, 10);
INSERT INTO public.has (genre_id, movie_id) VALUES (1, 1);
INSERT INTO public.has (genre_id, movie_id) VALUES (4, 2);
INSERT INTO public.has (genre_id, movie_id) VALUES (4, 3);
INSERT INTO public.has (genre_id, movie_id) VALUES (2, 4);
INSERT INTO public.has (genre_id, movie_id) VALUES (3, 5);
INSERT INTO public.has (genre_id, movie_id) VALUES (5, 6);
INSERT INTO public.has (genre_id, movie_id) VALUES (1, 7);
INSERT INTO public.has (genre_id, movie_id) VALUES (3, 8);
INSERT INTO public.has (genre_id, movie_id) VALUES (2, 9);
INSERT INTO public.has (genre_id, movie_id) VALUES (5, 10);

COMMIT;
