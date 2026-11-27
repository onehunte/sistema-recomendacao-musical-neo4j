[README.md](https://github.com/user-attachments/files/35488937/README.md)
# Sistema de Recomendação Musical com Neo4j

Projeto de estudo desenvolvido com **Neo4j Aura** e **Cypher** para demonstrar como um banco de dados em grafos pode representar relações entre usuários, músicas, artistas e gêneros musicais e gerar recomendações a partir de gostos em comum.

## Objetivo

Recomendar músicas que um usuário ainda não ouviu, usando como referência outros usuários que ouviram pelo menos uma mesma música.

A ideia central é:

1. Identificar músicas ouvidas por determinado usuário.
2. Encontrar outros usuários que também ouviram essas músicas.
3. Descobrir outras músicas ouvidas por esses usuários.
4. Excluir músicas que o usuário original já ouviu.
5. Ordenar as recomendações pela quantidade de usuários em comum.

## Tecnologias

- [Neo4j Aura](https://neo4j.com/cloud/aura/) — banco de dados em grafo na nuvem.
- Cypher — linguagem de consulta do Neo4j.

## Modelo de dados

O projeto utiliza quatro tipos de nós:

| Nó | Propriedades principais | Descrição |
|---|---|---|
| `User` | `name`, `age` | Usuários do sistema |
| `Song` | `title`, `year` | Músicas |
| `Artist` | `name` | Artistas |
| `Genre` | `name` | Gêneros musicais |

Relacionamentos:

| Relacionamento | Origem → destino | Significado |
|---|---|---|
| `OUVIU` | `User` → `Song` | O usuário ouviu a música |
| `CRIADA_POR` | `Song` → `Artist` | A música foi criada/gravada pelo artista |
| `PERTENCE_A` | `Song` → `Genre` | A música pertence ao gênero |

### Esquema do grafo

```mermaid
graph LR
    U[User] -->|OUVIU| S[Song]
    S -->|CRIADA_POR| A[Artist]
    S -->|PERTENCE_A| G[Genre]
```

## Estrutura do repositório

```text
sistema-recomendacao-musical-neo4j/
├── README.md
└── cypher/
    ├── 01_constraints.cypher
    ├── 02_create_nodes.cypher
    ├── 03_create_relationships.cypher
    └── 04_recommendations.cypher
```

## Como executar

1. Crie uma instância gratuita no [Neo4j Aura](https://neo4j.com/cloud/aura/).
2. Abra o **Query** no Neo4j Aura.
3. Execute os arquivos da pasta `cypher` na ordem numérica.
4. Ao final, execute as consultas de recomendação do arquivo `04_recommendations.cypher`.

> Os scripts usam `MERGE` para evitar a criação repetida dos mesmos nós e relacionamentos quando executados mais de uma vez. Execute em um banco de testes ou em uma instância dedicada ao projeto.

## Exemplo de recomendação

Consulta para recomendar músicas a Gabriel:

```cypher
MATCH (usuario:User {name: 'Gabriel'})-[:OUVIU]->(musicaEmComum:Song)
      <-[:OUVIU]-(outroUsuario:User)
MATCH (outroUsuario)-[:OUVIU]->(recomendacao:Song)
WHERE NOT (usuario)-[:OUVIU]->(recomendacao)
RETURN recomendacao.title AS Musica,
       COUNT(DISTINCT outroUsuario) AS UsuariosEmComum
ORDER BY UsuariosEmComum DESC;
```

A consulta identifica usuários que compartilham ao menos uma música ouvida com Gabriel e encontra outras músicas ouvidas por eles. Músicas que Gabriel já ouviu são removidas do resultado.

## Consultas adicionais

O arquivo `04_recommendations.cypher` também contém consultas para:

- Gerar recomendações para todos os usuários.
- Listar as músicas mais ouvidas.
- Identificar artistas com maior número de ouvintes.
- Consultar as músicas e seus respectivos gêneros.

## Limitações e melhorias futuras

Este é um projeto educacional com uma pequena base de dados de demonstração. O mecanismo utiliza apenas o histórico de músicas ouvidas e não considera avaliações, frequência de reprodução, data da última escuta ou similaridade entre gêneros.

Possíveis evoluções:

- Adicionar avaliações e notas dos usuários.
- Considerar quantidade e frequência de reproduções.
- Melhorar o ranking das recomendações.
- Construir uma aplicação em Python para consumir as consultas do Neo4j.
- Utilizar dados reais de um catálogo musical.

## Aprendizados demonstrados

- Criação e consulta de nós e relacionamentos.
- Modelagem de dados em grafos.
- Uso de `MATCH`, `MERGE`, `WHERE` e `RETURN`.
- Agregações com `COUNT` e ordenação com `ORDER BY`.
- Recomendação baseada em relacionamentos entre usuários e músicas.
