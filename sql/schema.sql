CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    creator_pseudo VARCHAR(50) NOT NULL,
    mood ENUM('study', 'gym', 'chill', 'road_trip', 'party') NOT NULL,
    visibility ENUM('public', 'private') NOT NULL DEFAULT 'public',
    creation_date DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titre VARCHAR(100) NOT NULL,
    artiste VARCHAR(50) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duration_seconds INT NOT NULL CHECK (duration_seconds > 0),
    release_year YEAR,
    listens INT NOT NULL DEFAULT 0 CHECK (listens >= 0),
    added_date DATE DEFAULT (CURRENT_DATE),
    playlist_id INT NOT NULL,

    CONSTRAINT fk_morceaux_playlist
        FOREIGN KEY (playlist_id)
        REFERENCES playlists(id)
        ON DELETE CASCADE
);

