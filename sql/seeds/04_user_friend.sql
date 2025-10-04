-- CRIANDO A TABELA DE AMIGOS
CREATE TABLE IF NOT EXISTS user_friend  (
	id_user UUID NOT NULL,
	id_friend UUID NOT NULL,
    created_at DATE NOT NULL DEFAULT CURRENT_DATE,
	PRIMARY KEY(id_user , id_friend),
	CONSTRAINT fk_user FOREIGN KEY (id_user) 
	REFERENCES users (id_user) ON DELETE CASCADE,
	CONSTRAINT fk_friend FOREIGN KEY (id_friend) REFERENCES users (id_user) ON DELETE CASCADE
);

-- INSERINDO AMIGOS NA TABELA DE user_friend
INSERT INTO user_friend VALUES(
    '7895fd09-df5e-406f-94eb-e53e360031ca',
    '12431d07-06fb-4fec-a367-7ee5841a73ed'
);

INSERT INTO user_friend VALUES(
    '7895fd09-df5e-406f-94eb-e53e360031ca',
    '12431d07-06fb-4fec-a367-7ee5841a73ed'
);

INSERT INTO user_friend VALUES(
    'e6a00623-b306-4c37-abb7-55d4fbbeb897',
    '7895fd09-df5e-406f-94eb-e53e360031ca'
);

INSERT INTO user_friend VALUES(
    '12431d07-06fb-4fec-a367-7ee5841a73ed',
    '7895fd09-df5e-406f-94eb-e53e360031ca'
);

INSERT INTO user_friend VALUES(
    '12431d07-06fb-4fec-a367-7ee5841a73ed',
    'e6a00623-b306-4c37-abb7-55d4fbbeb897'
);