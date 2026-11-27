// Usuários
MERGE (:User {name: 'Gabriel', age: 20});
MERGE (:User {name: 'Joao', age: 25});
MERGE (:User {name: 'Maria', age: 22});
MERGE (:User {name: 'Pedro', age: 28});

// Músicas
MERGE (:Song {title: 'Die For You', year: 2016});
MERGE (:Song {title: 'Die With A Smile', year: 2024});
MERGE (:Song {title: 'Shape of You', year: 2017});
MERGE (:Song {title: 'Perfect', year: 2017});
MERGE (:Song {title: 'Uptown Funk', year: 2014});

// Artistas
MERGE (:Artist {name: 'The Weeknd'});
MERGE (:Artist {name: 'Bruno Mars'});
MERGE (:Artist {name: 'Lady Gaga'});
MERGE (:Artist {name: 'Ed Sheeran'});
MERGE (:Artist {name: 'Mark Ronson'});

// Gêneros
MERGE (:Genre {name: 'R&B'});
MERGE (:Genre {name: 'Pop'});
MERGE (:Genre {name: 'Romantic'});
MERGE (:Genre {name: 'Funk'});
