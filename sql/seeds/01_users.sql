-- CRIANDO A TABELA DE USUÁRIOS
CREATE TABLE IF NOT EXISTS users (
	id_user UUID PRIMARY KEY NOT NULL,
	name VARCHAR(100) NOT NULL,
	username VARCHAR(100) UNIQUE NOT NULL,
	password VARCHAR(100) NOT NULL,
	created_at DATE NOT NULL DEFAULT CURRENT_DATE
);

-- INSERINDO USUÁRIOS NA TABELA USERS
INSERT INTO users VALUES(
    '7895fd09-df5e-406f-94eb-e53e360031ca',
    'usuário 1',
    'username 1',
    '12345678'
);

INSERT INTO users VALUES(
    'e6a00623-b306-4c37-abb7-55d4fbbeb897',
    'usuário 2',
    'username 2',
    '12345678'
);

INSERT INTO users VALUES(
    '12431d07-06fb-4fec-a367-7ee5841a73ed',
    'usuário 3',
    'username 3',
    '12345678'
);

INSERT INTO users VALUES(
    'e1619a27-2e48-4b07-b3a9-1d11040c47fa',
    'usuário 4',
    'username 4',
    '12345678'
)

INSERT INTO users VALUES(
    '"772907d0-9e4d-496e-b053-307b74397692"',
    'usuário 5',
    'username 5',
    '12345678'
)
