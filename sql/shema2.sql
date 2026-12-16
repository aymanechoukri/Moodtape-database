CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    pseudo VARCHAR(100) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    pays VARCHAR(100) NOT NULL,
    date_inscription DATE NOT NULL DEFAULT (CURRENT_DATE)
);

CREATE TABLE playlists (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    mood ENUM('study', 'gym', 'chill', 'road_trip', 'party') NOT NULL,
    visibility BOOLEAN DEFAULT TRUE,
    creation_date DATE NOT NULL DEFAULT (CURRENT_DATE),
    user_id INT NOT NULL,

    FOREIGN KEY(user_id) REFERENCES users(id)
    ON DELETE CASCADE
);

CREATE TABLE morceaux (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    artist VARCHAR(50) NOT NULL,
    genre VARCHAR(50) NOT NULL,
    duration_seconds INT NOT NULL CHECK (duration_seconds >= 0),
    listens INT NOT NULL DEFAULT 0 CHECK (listens >= 0)
);

CREATE TABLE playlist_morceaux (
   playlist_id INT NOT NULL,
   morceaux_id INT NOT NULL,
   position INT NOT NULL DEFAULT 1 CHECK (position > 0),
   date_add DATE NOT NULL DEFAULT (CURRENT_DATE),
   PRIMARY KEY (playlist_id, morceaux_id),
   FOREIGN KEY (morceaux_id) REFERENCES morceaux(id) ON DELETE CASCADE,
   FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE
);