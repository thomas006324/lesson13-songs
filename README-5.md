# Lesson 13 – Songs

CS50x 2026 problem set for IT 145-5: eight questions about a music database (`songs.db`, songs and artists from Apple Music), answered with one SQL query each. All eight queries pass check50 (`check50 cs50/problems/2026/x/songs`).

## The database

```sql
CREATE TABLE songs (
    id INTEGER,
    name TEXT,
    artist_id INTEGER,
    danceability REAL,
    energy REAL,
    key INTEGER,
    loudness REAL,
    speechiness REAL,
    valence REAL,
    tempo REAL,
    duration_ms INTEGER
);
CREATE TABLE artists (
    id INTEGER,
    name TEXT
);
```

## The eight queries

**1. List the names of all songs**

```sql
-- Names of all songs
SELECT name FROM songs;
```

**2. List the names of all songs in order of tempo, slowest first**

```sql
-- Names of all songs by tempo, slowest first
SELECT name FROM songs ORDER BY tempo ASC;
```

**3. List the names of the five longest songs, longest first**

```sql
-- Names of the five longest songs, longest first
SELECT name FROM songs ORDER BY duration_ms DESC LIMIT 5;
```

**4. List the names of danceable songs (danceability, energy and valence all above 0.75)**

```sql
-- Danceable songs: danceability, energy and valence all above 0.75
SELECT name FROM songs WHERE danceability > 0.75 AND energy > 0.75 AND valence > 0.75;
```

**5. Print the average energy of all songs**

```sql
-- Average energy of all songs
SELECT AVG(energy) FROM songs;
```

**6. List the names of songs by Post Malone**

```sql
-- Names of songs by Post Malone (JOIN songs to artists)
SELECT songs.name FROM songs JOIN artists ON songs.artist_id = artists.id WHERE artists.name = 'Post Malone';
```

**7. Print the average energy of songs by Drake**

```sql
-- Average energy of songs by Drake (JOIN songs to artists)
SELECT AVG(songs.energy) FROM songs JOIN artists ON songs.artist_id = artists.id WHERE artists.name = 'Drake';
```

**8. List the names of songs that feature other artists ("feat." in the name)**

```sql
-- Names of songs that feature other artists ("feat." in the name)
SELECT name FROM songs WHERE name LIKE '%feat.%';
```

Queries 6 and 7 use a `JOIN` between `songs` and `artists` on `songs.artist_id = artists.id`. Query 8 needs only the `songs` table, because "feat." is part of the song's name, so it uses `LIKE '%feat.%'`.
