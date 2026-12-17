INSERT INTO users (pseudo, email, pays)
VALUES
('Aymane', 'aymane@gmail.com', 'Morocco'),
('Youssef', 'youssef@gmail.com', 'Morocco'),
('Sara', 'sara@gmail.com', 'France');

INSERT INTO playlists (nom, mood, visibility, user_id)
VALUES
('AURA', 'chill', TRUE, 1),
('Focus', 'study', TRUE, 1),
('Fire', 'gym', TRUE, 2),
('Road Life', 'road_trip', FALSE, 2),
('Party Time', 'party', TRUE, 3);

INSERT INTO morceaux (title, artist, genre, duration_seconds, listens)
VALUES
('Night Drive', 'Drake', 'Hip-Hop', 210, 1500),
('Calm Down', 'Rema', 'Afrobeats', 240, 2000),
('Blinding Lights', 'The Weeknd', 'Pop', 200, 3500),
('Starboy', 'The Weeknd', 'Pop', 230, 2800),
('One Dance', 'Drake', 'Hip-Hop', 180, 1700),
('Essence', 'Wizkid', 'Afrobeats', 260, 1200),
('Flowers', 'Miley Cyrus', 'Pop', 190, 3000),
('Ye', 'Burna Boy', 'Afrobeats', 220, 900);

INSERT INTO playlist_morceaux
(playlist_id, morceaux_id, position)
VALUES
(1, 1, 1),
(1, 2, 2),
(1, 3, 3),
(2, 3, 1),
(2, 4, 2),
(2, 5, 3),
(3, 4, 1),
(3, 6, 2),
(3, 8, 3),
(4, 1, 1),
(4, 5, 2),
(4, 8, 3),
(5, 2, 1),
(5, 7, 2),
(5, 6, 3);