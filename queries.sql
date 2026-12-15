SELECT id, name, releaseYear FROM Game ORDER BY releaseYear;

SELECT Game.name, Genre.name FROM Game
JOIN GenreInGame ON Game.id = GenreInGame.gameId
JOIN Genre ON Genre.id = GenreInGame.genreId
ORDER BY Game.name, Genre.name;

SELECT Game.name, Game.releaseYear, Genre.name FROM Game
JOIN GenreInGame ON Game.id = GenreInGame.gameId
JOIN Genre ON Genre.id = GenreInGame.genreId
WHERE LOWER(Genre.name) = LOWER('Action')
ORDER BY Game.name;

SELECT Game.name, Publisher.name FROM Game
JOIN GamePublisher ON Game.id = GamePublisher.gameId
JOIN Publisher ON Publisher.id = GamePublisher.publisherId
WHERE LOWER(Publisher.name) = LOWER('Nintendo')
ORDER BY Game.name;

SELECT id, name, releaseYear FROM Game
WHERE LOWER(name) LIKE LOWER('%zel%')
ORDER BY name;
