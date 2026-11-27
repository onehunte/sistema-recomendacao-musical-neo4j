// Restrições para evitar nomes/títulos duplicados.
// Execute uma vez; IF NOT EXISTS permite reexecutar.

CREATE CONSTRAINT user_name_unique IF NOT EXISTS
FOR (u:User) REQUIRE u.name IS UNIQUE;

CREATE CONSTRAINT song_title_unique IF NOT EXISTS
FOR (s:Song) REQUIRE s.title IS UNIQUE;

CREATE CONSTRAINT artist_name_unique IF NOT EXISTS
FOR (a:Artist) REQUIRE a.name IS UNIQUE;

CREATE CONSTRAINT genre_name_unique IF NOT EXISTS
FOR (g:Genre) REQUIRE g.name IS UNIQUE;
