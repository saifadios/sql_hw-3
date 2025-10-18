
-- ======================
-- ЗАДАНИЕ 2
-- ======================

-- 2.1 Название и продолжительность самого длительного трека
SELECT title, duration_seconds
FROM tracks
ORDER BY duration_seconds DESC
LIMIT 1;

-- 2.2 Название треков, продолжительность которых не менее 210 секунд
SELECT title
FROM tracks
WHERE duration_seconds >= 210;

-- 2.3 Названия сборников, вышедших в 2018–2020
SELECT title
FROM compilations
WHERE release_year BETWEEN 2018 AND 2020;

-- 2.4 Исполнители, чьё имя состоит из одного слова
SELECT name
FROM artists
WHERE name NOT LIKE '% %';

-- 2.5 Названия треков, содержащих слово "мой" или "my"
SELECT title
FROM tracks
WHERE
      title ILIKE 'my %'
   OR title ILIKE '% my %'
   OR title ILIKE '% my'
   OR title ILIKE 'мой %'
   OR title ILIKE '% мой %'
   OR title ILIKE '% мой';


-- ======================
-- ЗАДАНИЕ 3
-- ======================

-- 3.1 Количество исполнителей в каждом жанре
SELECT g.name AS genre, COUNT(DISTINCT ag.artist_id) AS artist_count
FROM genres g
LEFT JOIN artist_genre ag ON ag.genre_id = g.genre_id
GROUP BY g.genre_id, g.name
ORDER BY g.name;

-- 3.2 Количество треков, вошедших в альбомы 2019–2020
SELECT COUNT(t.track_id) AS track_count_2019_2020
FROM tracks t
JOIN albums a ON a.album_id = t.album_id
WHERE a.release_year BETWEEN 2019 AND 2020;

-- 3.3 Средняя продолжительность треков по каждому альбому (в секундах)
SELECT a.title AS album, ROUND(AVG(t.duration_seconds))::INT AS avg_duration_sec
FROM albums a
JOIN tracks t ON t.album_id = a.album_id
GROUP BY a.album_id, a.title
ORDER BY a.title;

-- 3.4 Исполнители, не выпускавшие альбомы в 2020 году
SELECT DISTINCT ar.name
FROM artists ar
WHERE NOT EXISTS (
    SELECT 1
    FROM artist_album aa
    JOIN albums a ON a.album_id = aa.album_id
    WHERE aa.artist_id = ar.artist_id AND a.release_year = 2020
)
ORDER BY ar.name;

-- 3.5 Названия сборников, где есть исполнитель 'Ария'
SELECT DISTINCT c.title
FROM compilations c
JOIN compilation_track ct ON ct.compilation_id = c.compilation_id
JOIN tracks t ON t.track_id = ct.track_id
JOIN albums a ON a.album_id = t.album_id
JOIN artist_album aa ON aa.album_id = a.album_id
JOIN artists ar ON ar.artist_id = aa.artist_id
WHERE ar.name = 'Ария';


-- ======================
-- ЗАДАНИЕ 4
-- ======================

-- 4.1 Названия альбомов, где у исполнителя больше одного жанра
SELECT DISTINCT a.title
FROM albums a
JOIN artist_album aa ON aa.album_id = a.album_id
JOIN artists ar ON ar.artist_id = aa.artist_id
JOIN artist_genre ag ON ag.artist_id = ar.artist_id
GROUP BY a.title, ar.artist_id
HAVING COUNT(DISTINCT ag.genre_id) > 1;

-- 4.2 Наименования треков, которые не входят в сборники
SELECT t.title
FROM tracks t
LEFT JOIN compilation_track ct ON ct.track_id = t.track_id
WHERE ct.track_id IS NULL;

-- 4.3 Исполнитель(и) самого короткого трека
SELECT DISTINCT ar.name
FROM tracks t
JOIN albums a ON a.album_id = t.album_id
JOIN artist_album aa ON aa.album_id = a.album_id
JOIN artists ar ON ar.artist_id = aa.artist_id
WHERE t.duration_seconds = (SELECT MIN(duration_seconds) FROM tracks)
ORDER BY ar.name;

-- 4.4 Альбомы с наименьшим количеством треков
SELECT a.title
FROM albums a
JOIN (
    SELECT album_id, COUNT(*) AS cnt
    FROM tracks
    GROUP BY album_id
) x ON x.album_id = a.album_id
WHERE x.cnt = (
    SELECT MIN(cnt)
    FROM (
        SELECT COUNT(*) AS cnt
        FROM tracks
        GROUP BY album_id
    ) m
)
ORDER BY a.title;
