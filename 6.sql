-- Names of songs by Post Malone (JOIN songs to artists)
SELECT songs.name FROM songs JOIN artists ON songs.artist_id = artists.id WHERE artists.name = 'Post Malone';
