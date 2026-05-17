INSERT INTO genres (id, name)
VALUES (1, 'Rock'),
       (2, 'Pop'),
       (3, 'Jazz');


INSERT INTO artists (id, name)
VALUES (1, 'The Beatles'),
       (2, 'Queen'),
       (3, 'Miles Davis'),
       (4, 'Dua Lipa');


INSERT INTO albums (id, title, release_year)
VALUES (1, 'Abbey Road', 1969),
       (2, 'A Night at the Opera', 1975),
       (3, 'Kind of Blue', 1959),
       (4, 'Future Nostalgia', 2020);


INSERT INTO tracks (id, title, duration, album_id)
VALUES (1, 'Come Together', 259, 1),
       (2, 'Something', 182, 1),
       (3, 'Bohemian Rhapsody', 354, 2),
       (4, 'You Are My Best Friend', 170, 2),
       (5, 'So What', 562, 3),
       (6, 'Freddie Freeloader', 577, 3),
       (7, 'Don''t Start Now', 220, 4),
       (8, 'Levitating', 203, 4),
       (9, 'my own', 180, 1),
       (10, 'own my', 190, 1),
       (11, 'my', 150, 2),
       (12, 'oh my god', 200, 2),
       (13, 'myself', 170, 3),
       (14, 'by myself', 180, 3),
       (15, 'bemy self', 160, 4),
       (16, 'myself by', 175, 4),
       (17, 'by myself by', 185, 1),
       (18, 'beemy', 165, 2),
       (19, 'premyne', 195, 3),
       (20, 'My Love', 210, 4);


INSERT INTO collections (id, title, release_year)
VALUES (1, 'Greatest Hits I', 1981),
       (2, 'Rock Legends', 2020),
       (3, 'Jazz Essentials', 2019),
       (4, 'Love Songs Collection', 2023);


INSERT INTO genreartists (genre_id, artist_id)
VALUES (1, 1),
       (2, 1),
       (1, 2),
       (3, 3),
       (2, 4);


INSERT INTO albumartists (album_id, artist_id)
VALUES (1, 1),
       (2, 2),
       (3, 3),
       (4, 4);


INSERT INTO collectiontracks (collection_id, track_id)
VALUES (1, 3),
       (1, 4),
       (2, 1),
       (2, 3),
       (3, 5),
       (3, 6),
       (4, 2),
       (4, 4),
       (4, 11);  