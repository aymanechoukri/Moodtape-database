INSERT INTO morceaux (
    titre,
    artiste,
    genre,
    duration_seconds,
    release_year,
    listens,
    added_date,
    playlist_id
) VALUES ('PARANOIA', 'mide', 'PHONK', 120, 2023, 1, '2026-12-14', 1);

UPDATE morceaux SET listens = 230 WHERE id = 9;

DELETE FROM morceaux WHERE id = 20;