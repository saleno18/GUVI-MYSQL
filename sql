CREATE TABLE movies (
    movie_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    release_year YEAR,
    duration INT
);
CREATE TABLE genres (
    genre_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL
);
CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) UNIQUE,
    email VARCHAR(150)
);
CREATE TABLE artists (
    artist_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(150) NOT NULL
);
CREATE TABLE skills (
    skill_id INT PRIMARY KEY AUTO_INCREMENT,
    skill_name VARCHAR(100)
);
CREATE TABLE media (
    media_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    media_type ENUM('Image', 'Video'),
    media_url VARCHAR(255),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE
);
CREATE TABLE movie_genres (
    movie_id INT,
    genre_id INT,
    PRIMARY KEY (movie_id, genre_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (genre_id) REFERENCES genres(genre_id) ON DELETE CASCADE
);
CREATE TABLE reviews (
    review_id INT PRIMARY KEY AUTO_INCREMENT,
    movie_id INT,
    user_id INT,
    rating DECIMAL(2,1),
    comment TEXT,
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);
CREATE TABLE artist_skills (
    artist_id INT,
    skill_id INT,
    PRIMARY KEY (artist_id, skill_id),
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id) ON DELETE CASCADE,
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id) ON DELETE CASCADE
);CREATE TABLE roles (
    role_id INT PRIMARY KEY AUTO_INCREMENT,
    role_name VARCHAR(100)
);
CREATE TABLE movie_artist_roles (
    movie_id INT,
    artist_id INT,
    role_id INT,
    PRIMARY KEY (movie_id, artist_id, role_id),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id) ON DELETE CASCADE,
    FOREIGN KEY (artist_id) REFERENCES artists(artist_id) ON DELETE CASCADE,
    FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE CASCADE
);
INSERT INTO movies (title, release_year, duration) VALUES
('Inception', 2010, 148),
('Interstellar', 2014, 169);
INSERT INTO genres (name) VALUES
('Sci-Fi'), ('Action'), ('Drama');
INSERT INTO users (username, email) VALUES
('kirthana', 'kirthana@example.com'),
('swetha', 'swetha@example.com');
INSERT INTO artists (name) VALUES
('Leonardo DiCaprio'),
('Christopher Nolan');
INSERT INTO skills (skill_name) VALUES
('Acting'), ('Directing'), ('Writing');
INSERT INTO roles (role_name) VALUES
('Actor'), ('Director'), ('Writer');
INSERT INTO media (movie_id, media_type, media_url) VALUES
(1, 'Image', 'inception1.jpg'),
(1, 'Video', 'inception_trailer.mp4'),
(2, 'Image', 'interstellar.jpg');
INSERT INTO movie_genres VALUES
(1, 1), (1, 2),
(2, 1), (2, 3);
INSERT INTO reviews (movie_id, user_id, rating, comment) VALUES
(1, 1, 9.0, 'Amazing movie!'),
(1, 2, 8.5, 'Great visuals'),
(2, 1, 9.5, 'Masterpiece');
INSERT INTO artist_skills VALUES
(1, 1), 
(2, 2), 
(2, 3); 
INSERT INTO movie_artist_roles VALUES
(1, 1, 1), 
(1, 2, 2),
(1, 2, 3); 
SELECT m.title, g.name
FROM movies m
JOIN movie_genres mg ON m.movie_id = mg.movie_id
JOIN genres g ON mg.genre_id = g.genre_id;

SELECT u.username, m.title, r.rating, r.comment
FROM reviews r
JOIN users u ON r.user_id = u.user_id
JOIN movies m ON r.movie_id = m.movie_id;

SELECT a.name, m.title, r.role_name
FROM movie_artist_roles mar
JOIN artists a ON mar.artist_id = a.artist_id
JOIN movies m ON mar.movie_id = m.movie_id
JOIN roles r ON mar.role_id = r.role_id;
