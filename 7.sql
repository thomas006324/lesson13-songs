-- Average energy of songs by Drake (JOIN songs to artists)
SELECT AVG(songs.energy) FROM songs JOIN artists ON songs.artist_id = artists.id WHERE artists.name = 'Drake';
