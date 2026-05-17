CREATE TABLE genres (
    id   INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


CREATE TABLE artists (
    id   INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL
);


CREATE TABLE albums (
    id            INTEGER PRIMARY KEY,
    title         VARCHAR(150) NOT NULL,
    release_year  INTEGER
);


CREATE TABLE tracks (
    id          INTEGER PRIMARY KEY,
    title       VARCHAR(150) NOT NULL,
    duration    INTEGER,
    album_id    INTEGER REFERENCES albums(id)
);


CREATE TABLE collections (
    id            INTEGER PRIMARY KEY,
    title         VARCHAR(150) NOT NULL,
    release_year  INTEGER
);


CREATE TABLE genreartists (
    genre_id  INTEGER REFERENCES genres(id),
    artist_id INTEGER REFERENCES artists(id),
    PRIMARY KEY (genre_id, artist_id)
);


CREATE TABLE albumartists (
    album_id  INTEGER REFERENCES albums(id),
    artist_id INTEGER REFERENCES artists(id),
    PRIMARY KEY (album_id, artist_id)
);


CREATE TABLE collectiontracks (
    collection_id INTEGER REFERENCES collections(id),
    track_id      INTEGER REFERENCES tracks(id),
    PRIMARY KEY (collection_id, track_id)
);