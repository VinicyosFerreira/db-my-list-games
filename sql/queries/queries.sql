-- SELECIONAR POR GÊNERO
SELECT id_game , title FROM games
WHERE genre = 'Sandbox';

-- SELECIONAR JOGOS FAVORITOS DE AMIGOS POR USUÁRIO ESPECIFICO
SELECT users.username, users.name, users_games.status , games.title
FROM user_friend
INNER JOIN users
ON user_friend.id_friend = users.id_user
INNER JOIN users_games
ON users_games.id_user = users.id_user  
INNER JOIN games
ON users_games.id_game = games.id_game
WHERE users_games.status =  'wishlist' 
AND user_friend.id_user = '7895fd09-df5e-406f-94eb-e53e360031ca';

-- SELECIONAR TODOS AMIGOS DE UM USUÁRIO ESPECIFICO INPENDENTE DO STATUS E JOGOS
SELECT users.username, users.name
FROM user_friend
INNER JOIN users
ON user_friend.id_friend = users.id_user
WHERE user_friend.id_user = '7895fd09-df5e-406f-94eb-e53e360031ca';

-- SELECIONAR NOSSA LISTA DE JOGOS INDEPENDENTE DO STATUS
SELECT users.username, users.name, users_games.status , games.title
FROM users_games
INNER JOIN users
ON users_games.id_user = users.id_user  
INNER JOIN games
ON users_games.id_game = games.id_game
WHERE users_games.id_user = '7895fd09-df5e-406f-94eb-e53e360031ca';

-- SELECIONAR NOSSA LISTA DE JOGOS FAVORITOS
SELECT users.username, users.name, users_games.status , games.title
FROM users_games
INNER JOIN users
ON users_games.id_user = users.id_user  
INNER JOIN games
ON users_games.id_game = games.id_game
WHERE users_games.id_user = '7895fd09-df5e-406f-94eb-e53e360031ca'
AND users_games.status = 'wishlist';

