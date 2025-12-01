CREATE DATABASE spotify_analysis;
USE spotify_analysis;
CREATE TABLE spotify_top_songs (
    song_id INT PRIMARY KEY AUTO_INCREMENT,
    song_name VARCHAR(200),
    artist VARCHAR(200),
    album VARCHAR(200),
    release_year INT,
    streams_millions DECIMAL(10,2),
    genre VARCHAR(100),
    duration_sec INT,
    popularity INT
);
select * from spotify_top_songs;
INSERT INTO spotify_top_songs 
(song_name, artist, album, release_year, streams_millions, genre, duration_sec, popularity)
VALUES
("Blinding Lights", "The Weeknd", "After Hours", 2019, 3600.50, "Pop", 200, 98),
("Shape of You", "Ed Sheeran", "Divide", 2017, 3500.10, "Pop", 233, 97),
("Someone You Loved", "Lewis Capaldi", "Divinely Uninspired", 2018, 2800.60, "Pop", 182, 95),
("Starboy", "The Weeknd", "Starboy", 2016, 2600.30, "R&B", 230, 96),
("Bad Habits", "Ed Sheeran", "=", 2021, 2400.80, "Pop", 234, 94),
("Heat Waves", "Glass Animals", "Dreamland", 2020, 2300.40, "Indie", 238, 93),
("Levitating", "Dua Lipa", "Future Nostalgia", 2020, 2100.55, "Pop", 203, 92),
("Peaches", "Justin Bieber", "Justice", 2021, 2000.70, "R&B", 198, 90),
("Perfect", "Ed Sheeran", "Divide", 2017, 2700.90, "Pop", 263, 96),
("Industry Baby", "Lil Nas X", "Montero", 2021, 1950.40, "HipHop", 210, 91),
("Save Your Tears", "The Weeknd", "After Hours", 2020, 2200.20, "Pop", 215, 94),
("Sunflower", "Post Malone", "Spider-Man: OST", 2018, 2900.75, "HipHop", 158, 96),
("Stay", "The Kid Laroi & Justin Bieber", "F*CK LOVE 3", 2021, 3100.65, "Pop", 141, 99),
("Believer", "Imagine Dragons", "Evolve", 2017, 2500.90, "Rock", 204, 95),
("Senorita", "Shawn Mendes & Camila Cabello", "Senorita", 2019, 2300.85, "Pop", 191, 93);

-- Top 5 Most Streamed Songs
SELECT song_name, artist, streams_millions
FROM spotify_top_songs
ORDER BY streams_millions DESC
LIMIT 5;

-- Total Streams by Each Artist
SELECT artist, SUM(streams_millions) AS total_streams
FROM spotify_top_songs
GROUP BY artist
ORDER BY total_streams DESC;

-- Count of Songs by Genre
SELECT genre, COUNT(*) AS total_songs
FROM spotify_top_songs
GROUP BY genre;

-- Top 5 Most Popular Songs
SELECT song_name, artist, popularity
FROM spotify_top_songs
ORDER BY popularity DESC
LIMIT 5;

-- Average Song Duration by Genre
SELECT genre, AVG(duration_sec) AS avg_duration
FROM spotify_top_songs
GROUP BY genre;

-- Songs Released After 2020
SELECT song_name, artist, release_year
FROM spotify_top_songs
WHERE release_year > 2020;

-- Artist With Most Songs in the Dataset
SELECT artist, COUNT(*) AS number_of_songs
FROM spotify_top_songs
GROUP BY artist
ORDER BY number_of_songs DESC
LIMIT 1;
