   SELECT title, duration
     FROM tracks
 ORDER BY duration DESC
    LIMIT 1;


   SELECT title
     FROM tracks
    WHERE duration >= 210;


   SELECT title
     FROM collections
    WHERE release_year BETWEEN 2018 AND 2020;


   SELECT name
     FROM artists
    WHERE name NOT LIKE '% %';


   SELECT title
     FROM tracks
    WHERE title ILIKE 'my %'        
       OR title ILIKE '% my'        
       OR title ILIKE '% my %'      
       OR title ILIKE 'my'          
       OR title ILIKE 'мой %'       
       OR title ILIKE '% мой'
       OR title ILIKE '% мой %'
       OR title ILIKE 'мой';



   SELECT g.name          AS genre_name,
          COUNT(ga.artist_id) AS artist_count
     FROM genres AS g
LEFT JOIN genreartists AS ga ON g.id = ga.genre_id
 GROUP BY g.id, g.name
 ORDER BY artist_count DESC;


   SELECT COUNT(t.id) AS track_count
     FROM tracks AS t
     JOIN albums AS a ON t.album_id = a.id
    WHERE a.release_year BETWEEN 2019 AND 2020;


   SELECT a.title         AS album_title,
          AVG(t.duration) AS avg_duration
     FROM albums AS a
     JOIN tracks AS t ON a.id = t.album_id
 GROUP BY a.id, a.title
 ORDER BY avg_duration DESC;


   SELECT ar.name AS artist_name
     FROM artists AS ar
    WHERE NOT EXISTS (
            SELECT 1
              FROM albumartists AS aa
              JOIN albums AS al ON aa.album_id = al.id
             WHERE aa.artist_id = ar.id
               AND al.release_year = 2020
          )
 ORDER BY ar.name;


   SELECT DISTINCT c.title AS collection_title
     FROM collections AS c
     JOIN collectiontracks AS ct ON c.id = ct.collection_id
     JOIN tracks AS t ON ct.track_id = t.id
     JOIN albums AS a ON t.album_id = a.id
     JOIN albumartists AS aa ON a.id = aa.album_id
     JOIN artists AS ar ON aa.artist_id = ar.id
    WHERE ar.name = 'Queen'
 ORDER BY c.title;