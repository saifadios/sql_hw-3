
BEGIN;

-- === Genres ===
INSERT INTO genres (name) VALUES
  ('Rock'),
  ('Pop'),
  ('Hip-Hop'),
  ('Electronic');

-- === Artists ===
INSERT INTO artists (name) VALUES
  ('Aurora'),
  ('Mono Inc'),
  ('Kanye West'),
  ('Daft Punk'),
  ('Ария');

-- === Albums ===
INSERT INTO albums (title, release_year) VALUES
  ('Neon Skies', 2018),   -- id=1
  ('Dark Waves', 2019),   -- id=2
  ('City Lights', 2020),  -- id=3
  ('Retro Future', 2021); -- id=4

-- === Tracks ===
INSERT INTO tracks (title, duration_seconds, album_id) VALUES
  ('My Heart',            215, 1),
  ('Silent Road',         402, 1),
  ('Мой путь',            230, 2),
  ('Night Runner',        185, 2),
  ('Flashback',           210, 3),
  ('Robot Dreams',        125, 3),
  ('Stone and Steel',     460, 4),
  ('Digital Love',        240, 4);

-- === Compilations ===
INSERT INTO compilations (title, release_year) VALUES
  ('Best of 2018', 2018),  -- id=1
  ('Summer Vibes', 2019),  -- id=2
  ('My Favorites', 2020),  -- id=3
  ('Legends Mix', 2021);   -- id=4

-- === Artists-Genres ===
INSERT INTO artist_genre (artist_id, genre_id) VALUES
  (1, 2), -- Aurora - Pop
  (2, 1), -- Mono Inc - Rock
  (3, 3), -- Kanye West - Hip-Hop
  (4, 4), -- Daft Punk - Electronic
  (5, 1), -- Ария - Rock
  (5, 2); -- Ария - Pop (для задания 4.1 много-жанровость)

-- === Artists-Albums ===
INSERT INTO artist_album (artist_id, album_id) VALUES
  (1, 1),
  (2, 2),
  (4, 3),
  (5, 4);

-- === Compilation-Track ===
INSERT INTO compilation_track (compilation_id, track_id, track_order) VALUES
  (1, 1, 1),
  (1, 2, 2),
  (2, 3, 1),
  (2, 4, 2),
  (3, 5, 1),
  (3, 6, 2),
  (4, 7, 1);
  -- Заметим, что трек 8 отсутствует в сборниках (для задания 4.2)

COMMIT;
