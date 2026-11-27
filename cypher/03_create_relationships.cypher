// Histórico de músicas ouvidas
MATCH (u:User {name: 'Gabriel'}), (s:Song)
WHERE s.title IN ['Die For You', 'Die With A Smile']
MERGE (u)-[:OUVIU]->(s);

MATCH (u:User {name: 'Joao'}), (s:Song)
WHERE s.title IN ['Die For You', 'Perfect']
MERGE (u)-[:OUVIU]->(s);

MATCH (u:User {name: 'Maria'}), (s:Song)
WHERE s.title IN ['Perfect', 'Shape of You']
MERGE (u)-[:OUVIU]->(s);

MATCH (u:User {name: 'Pedro'}), (s:Song)
WHERE s.title IN ['Shape of You', 'Uptown Funk']
MERGE (u)-[:OUVIU]->(s);

// Artistas
MATCH (s:Song {title: 'Die For You'}), (a:Artist {name: 'The Weeknd'})
MERGE (s)-[:CRIADA_POR]->(a);

MATCH (s:Song {title: 'Die With A Smile'}), (a:Artist)
WHERE a.name IN ['Bruno Mars', 'Lady Gaga']
MERGE (s)-[:CRIADA_POR]->(a);

MATCH (s:Song), (a:Artist {name: 'Ed Sheeran'})
WHERE s.title IN ['Perfect', 'Shape of You']
MERGE (s)-[:CRIADA_POR]->(a);

MATCH (s:Song {title: 'Uptown Funk'}), (a:Artist)
WHERE a.name IN ['Mark Ronson', 'Bruno Mars']
MERGE (s)-[:CRIADA_POR]->(a);

// Gêneros (classificação simplificada para fins didáticos)
MATCH (s:Song {title: 'Die For You'}), (g:Genre {name: 'R&B'})
MERGE (s)-[:PERTENCE_A]->(g);

MATCH (s:Song), (g:Genre {name: 'Pop'})
WHERE s.title IN ['Die With A Smile', 'Shape of You']
MERGE (s)-[:PERTENCE_A]->(g);

MATCH (s:Song {title: 'Perfect'}), (g:Genre)
WHERE g.name IN ['Pop', 'Romantic']
MERGE (s)-[:PERTENCE_A]->(g);

MATCH (s:Song {title: 'Uptown Funk'}), (g:Genre {name: 'Funk'})
MERGE (s)-[:PERTENCE_A]->(g);
