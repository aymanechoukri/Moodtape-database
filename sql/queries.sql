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
