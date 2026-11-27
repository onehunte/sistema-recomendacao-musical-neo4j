// 1. Recomendações para Gabriel
MATCH (usuario:User {name: 'Gabriel'})-[:OUVIU]->(musicaEmComum:Song)
      <-[:OUVIU]-(outroUsuario:User)
MATCH (outroUsuario)-[:OUVIU]->(recomendacao:Song)
WHERE NOT (usuario)-[:OUVIU]->(recomendacao)
RETURN recomendacao.title AS Musica,
       COUNT(DISTINCT outroUsuario) AS UsuariosEmComum
ORDER BY UsuariosEmComum DESC;

// 2. Recomendações para todos os usuários
MATCH (usuario:User)-[:OUVIU]->(musicaEmComum:Song)
      <-[:OUVIU]-(outroUsuario:User)
MATCH (outroUsuario)-[:OUVIU]->(recomendacao:Song)
WHERE usuario <> outroUsuario
  AND NOT (usuario)-[:OUVIU]->(recomendacao)
RETURN usuario.name AS Usuario,
       recomendacao.title AS Recomendacao,
       COUNT(DISTINCT outroUsuario) AS UsuariosEmComum
ORDER BY Usuario, UsuariosEmComum DESC;

// 3. Músicas mais ouvidas
MATCH (u:User)-[:OUVIU]->(s:Song)
RETURN s.title AS Musica,
       COUNT(DISTINCT u) AS TotalUsuarios
ORDER BY TotalUsuarios DESC;

// 4. Artistas com mais ouvintes
MATCH (u:User)-[:OUVIU]->(s:Song)-[:CRIADA_POR]->(a:Artist)
RETURN a.name AS Artista,
       COUNT(DISTINCT u) AS TotalOuvintes
ORDER BY TotalOuvintes DESC;

// 5. Músicas e gêneros
MATCH (s:Song)-[:PERTENCE_A]->(g:Genre)
RETURN s.title AS Musica,
       collect(g.name) AS Generos
ORDER BY Musica;
