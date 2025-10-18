BEGIN;

CREATE TABLE IF NOT EXISTS genres (
    genre_id     SERIAL PRIMARY KEY,
    name         VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS artists (
    artist_id    SERIAL PRIMARY KEY,
    name         VARCHAR(255) NOT NULL
);

CREATE TABLE IF NOT EXISTS albums (
    album_id     SERIAL PRIMARY KEY,
    title        VARCHAR(255) NOT NULL,
    release_year SMALLINT NOT NULL CHECK (release_year BETWEEN 1900 AND 2100)
);

CREATE TABLE IF NOT EXISTS tracks (
    track_id          SERIAL PRIMARY KEY,
    title             VARCHAR(255) NOT NULL,
    duration_seconds  INTEGER NOT NULL CHECK (duration_seconds > 0),
    album_id          INTEGER NOT NULL REFERENCES albums(album_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS compilations (
    compilation_id SERIAL PRIMARY KEY,
    title          VARCHAR(255) NOT NULL,
    release_year   SMALLINT NOT NULL CHECK (release_year BETWEEN 1900 AND 2100)
);

CREATE TABLE IF NOT EXISTS artist_genre (
    artist_id INTEGER NOT NULL REFERENCES artists(artist_id) ON DELETE CASCADE,
    genre_id  INTEGER NOT NULL REFERENCES genres(genre_id)  ON DELETE CASCADE,
    PRIMARY KEY (artist_id, genre_id)
);

CREATE TABLE IF NOT EXISTS artist_album (
    artist_id INTEGER NOT NULL REFERENCES artists(artist_id) ON DELETE CASCADE,
    album_id  INTEGER NOT NULL REFERENCES albums(album_id)  ON DELETE CASCADE,
    PRIMARY KEY (artist_id, album_id)
);

CREATE TABLE IF NOT EXISTS compilation_track (
    compilation_id INTEGER NOT NULL REFERENCES compilations(compilation_id) ON DELETE CASCADE,
    track_id       INTEGER NOT NULL REFERENCES tracks(track_id)             ON DELETE CASCADE,
    track_order    SMALLINT NULL CHECK (track_order > 0),
    PRIMARY KEY (compilation_id, track_id)
);

COMMIT;
