-- TIPOS DE STATUS CRIADO COM ENUM DISPONÍVEIS PARA PROPIEDADE
-- STATUS_GAMES NA TABELA USERS_GAMES
CREATE TYPE status_game AS ENUM(
   'wishlist',
   'playing',
   'completed',
   'dropped'
)

-- CRIANDO A TABELA USERS_GAMES COM RELAÇÃO N:N entre jogos e usuários
CREATE TABLE IF NOT EXISTS users_games  (
    id_game UUID NOT NULL,
	id_user UUID NOT NULL,
	status status_game NOT NULL,
	created_at DATE NOT NULL DEFAULT CURRENT_DATE,
	PRIMARY KEY(id_game , id_user),
	CONSTRAINT fk_user FOREIGN KEY(id_user) REFERENCES users (id_user),
	CONSTRAINT fk_game FOREIGN KEY(id_game) REFERENCES games (id_game)
)

-- INSERINDO USUÁRIOS E JOGOS NA TABELA USERS_GAMES
INSERT INTO users_games VALUES(
    '66d95cad-ea75-4bf1-bc69-39d992a9ad7f',
    '7895fd09-df5e-406f-94eb-e53e360031ca',
    'playing'
)

INSERT INTO users_games VALUES(
    '66d95cad-ea75-4bf1-bc69-39d992a9ad7f',
    'e6a00623-b306-4c37-abb7-55d4fbbeb897',
    'playing'
)

INSERT INTO users_games VALUES(
    '8f3b8dba-bcb3-4290-8619-6a2ca68eb91e',
    '12431d07-06fb-4fec-a367-7ee5841a73ed',
    'wishlist'
)

INSERT INTO users_games VALUES(
    '99e6e1f5-509d-4f06-a0d2-daf3279a79f5',
    '772907d0-9e4d-496e-b053-307b74397692',
    'dropped'
)

INSERT INTO users_games VALUES(
    '99e6e1f5-509d-4f06-a0d2-daf3279a79f5',
    'e1619a27-2e48-4b07-b3a9-1d11040c47fa',
    'completed'
)

INSERT INTO users_games VALUES(
    'af263093-333f-44b0-b08b-b3d27a2c3e0f',
    'e6a00623-b306-4c37-abb7-55d4fbbeb897',
    'dropped'
)

INSERT INTO users_games VALUES(
    '99e6e1f5-509d-4f06-a0d2-daf3279a79f5',
    '7895fd09-df5e-406f-94eb-e53e360031ca',
    'dropped'
)

INSERT INTO users_games VALUES(
    '99e6e1f5-509d-4f06-a0d2-daf3279a79f5',
    'e6a00623-b306-4c37-abb7-55d4fbbeb897',
    'wishlist'
)