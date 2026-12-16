--level 1;
SELECT * FROM morceaux;
SELECT titre, artiste FROM morceaux;
SELECT DISTINCT mood FROM playlists;

--level 2;
SELECT * FROM morceaux WHERE genre = 'Rap';
SELECT * FROM morceaux WHERE artiste = 'Naya';
SELECT * FROM morceaux WHERE duration_seconds > 2 * 60;
SELECT * FROM morceaux WHERE release_year BETWEEN 2020 AND 2024;
SELECT * FROM morceaux WHERE genre IN ('Pop', 'Rap', 'PHONK');
SELECT * FROM playlists WHERE mood = 'study' AND visibility = 'private';

--level 3;
SELECT * FROM morceaux ORDER BY added_date ASC;
SELECT * FROM morceaux ORDER BY duration_seconds ASC LIMIT 3;
SELECT * FROM morceaux ORDER BY genre ASC, titre ASC;
SELECT * FROM morceaux ORDER BY added_date DESC LIMIT 10;

--level 4;
SELECT COUNT(*) FROM morceaux;
SELECT ROUND(AVG(listens), 2) AS moyeen_seconds, ROUND(AVG(listens)/60, 2) AS moyeen_min  FROM morceaux;
SELECT MIN(duration_seconds) AS short, MAX(duration_seconds) AS long_du FROM morceaux;
SELECT SUM(duration_seconds / 60) AS totle_duration FROM morceaux;


--level 5;
SELECT genre, COUNT(*) AS br FROM morceaux GROUP BY genre;
SELECT artiste SUM(listens) AS totale_listen FROM morceaux GROUP BY artiste ORDER BY totale_listen DESC;
SELECT playlist_id, COUNT(*) AS totale FROM morceaux GROUP BY playlist_id;
SELECT playlist_id, COUNT(*) AS totale FROM morceaux GROUP BY playlist_id HAVING totale >= 5;

--bonus;
SELECT nom, mood, titre FROM playlists
INNER JOIN morceaux ON playlists.id = morceaux.playlist_id;
SELECT nom, ROUND(SUM(duration_seconds /60), 2) AS totale FROM playlists
INNER JOIN morceaux ON playlists.id = morceaux.playlist_id
GROUP BY nom;
SELECT playlists.nom, morceaux.titre FROM playlists
LEFT JOIN morceaux ON playlists.id = morceaux.playlist_id
WHERE morceaux.titre IS NULL;
SELECT playlists.mood, COUNT(morceaux.titre) AS totale FROM playlists
INNER JOIN morceaux ON playlists.id = morceaux.playlist_id
GROUP BY playlists.mood;