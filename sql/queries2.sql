-- level 6;
SELECT playlists.nom, users.pseudo, morceaux.title FROM playlists
INNER JOIN users ON playlists.user_id = users.id
INNER JOIN playlist_morceaux ON playlist_morceaux.playlist_id = playlists.id
INNER JOIN morceaux ON playlist_morceaux.morceaux_id = morceaux.id
ORDER BY playlists.nom, playlist_morceaux.position;
SELECT morceaux.title, COUNT(playlist_morceaux.morceaux_id) AS totale FROM morceaux
LEFT JOIN playlist_morceaux ON morceaux.id = playlist_morceaux.morceaux_id
GROUP BY morceaux.title;
SELECT morceaux.title, COUNT(playlist_morceaux.playlist_id) AS nb FROM morceaux
INNER JOIN playlist_morceaux ON morceaux.id = playlist_morceaux.morceaux_id
GROUP BY morceaux.title;
SELECT users.pseudo, COUNT(playlist_morceaux.playlist_id) AS nb, SUM(morceaux.listens) AS totale_listens
FROM playlists
INNER JOIN users ON users.id = playlists.user_id
INNER JOIN playlist_morceaux ON playlists.id = playlist_morceaux.playlist_id
INNER JOIN morceaux ON morceaux.id = playlist_morceaux.morceaux_id
GROUP BY users.pseudo;
SELECT users.pseudo, users.pays, COUNT(playlist_morceaux.playlist_id) AS totale FROM playlists
INNER JOIN users ON users.id = playlists.user_id
INNER JOIN playlist_morceaux ON playlist_morceaux.playlist_id = playlists.id
GROUP BY users.pseudo, users.pays
HAVING totale >= 3;
SELECT playlists.nom, users.pseudo, COUNT(morceaux.genre) AS nb, ROUND(SUM(morceaux.duration_seconds / 60), 2) AS totale FROM playlists
INNER JOIN users ON users.id = playlists.user_id
INNER JOIN playlist_morceaux ON playlists.id = playlist_morceaux.playlist_id
INNER JOIN morceaux ON morceaux.id = playlist_morceaux.morceaux_id
GROUP BY playlists.nom, users.pseudo;