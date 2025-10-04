-- CRIANDO A TABELA DE GAMES
CREATE TABLE IF NOT EXISTS games (
   id_game UUID PRIMARY KEY NOT NULL,
   title VARCHAR NOT NULL,
   genre VARCHAR(100) NOT NULL,
   description TEXT,
   plataform VARCHAR(100),
   banner_image TEXT,
   cover_image TEXT,
   created_at DATE NOT NULL DEFAULT CURRENT_DATE
)

-- INSERINDO JOGOS NA TABELA GAMES
INSERT INTO games VALUES(
    '8f3b8dba-bcb3-4290-8619-6a2ca68eb91e',
    'The Legend of Zelda: Breath of the Wild',
    'Aventura',
    'Jogo de aventura',
    'Nintendo',
    NULL,
    NULL
)

INSERT INTO games VALUES(
    '66d95cad-ea75-4bf1-bc69-39d992a9ad7f',
    'Super Mario Odyssey',
    'Plataforma',
    'Mario em uma aventura 3D',
    'Nintendo',
    NULL,
    NULL
);


INSERT INTO games VALUES(
    'af263093-333f-44b0-b08b-b3d27a2c3e0f',
    'God of War',
    'Ação',
    'Kratos enfrenta deuses e monstros',
    'PlayStation',
    NULL,
    NULL
);

INSERT INTO games VALUES(
    '99e6e1f5-509d-4f06-a0d2-daf3279a79f5',
    'Minecraft',
    'Sandbox',
    'Construa mundos infinitos',
    'Multiplataforma',
    NULL,
    NULL
);

INSERT INTO games VALUES(
    'a1b2c3d4-e5f6-7890-abcd-1234ef567890',
    'Hollow Knight',
    'Metroidvania',
    'Explore Hallownest e derrote inimigos',
    'PC',
    NULL,
    NULL
);