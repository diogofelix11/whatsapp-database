USE WhatsAppDB;
GO

/* SCRIPTS DE ALTERAÇÃO */

/* O usuário agora poderá cadastrar seu e-mail (opcional) */

ALTER TABLE Usuario
ADD ds_email VARCHAR(100) NULL;
GO

SELECT * FROM Usuario;

INSERT INTO Usuario (nr_telefone, nm_usuario, ds_email)
VALUES
(N'+5513991112021', N'Maria Fernanda', 'mariafernanda@gmail.com' ),
(N'+5513991113052', N'Luciano Machado', 'lucianomachado@gmail.com' ),
(N'+5513991110403', N'Kaique Araujo', 'kaiquearaujo@gmail.com');
GO

SELECT * FROM Usuario;

SELECT id_usuario, nm_usuario, nr_telefone, ds_email 
FROM Usuario
WHERE ds_email IS NOT NULL
ORDER BY id_usuario;

-- Atualizando um usuário ja cadastrado anteriormente, adicionando seu e-mail -- 

SELECT id_usuario, nm_usuario, ds_email
FROM Usuario
WHERE id_usuario = 7

UPDATE Usuario
SET ds_email = 'gabriela123@gmail.com'
WHERE id_usuario = 7;

SELECT id_usuario, nm_usuario, ds_email
FROM Usuario
WHERE id_usuario = 6;

UPDATE Usuario
SET ds_email = 'beatriz321@gmail.com'
WHERE id_usuario = 6;

SELECT id_usuario, nm_usuario, ds_email
FROM Usuario
ORDER BY id_usuario;

---------------------------------------------------------------------------------------

/* O usuário agora poderá alterar o idioma do seu aplicativo, que por padrão será PT-BR */

ALTER TABLE Usuario
ADD ds_idioma VARCHAR(5) NOT NULL 
CONSTRAINT DF_idioma_usuario DEFAULT 'pt-br';

SELECT id_usuario, nr_telefone, nm_usuario, ds_idioma
FROM Usuario

-- Matheus decidiu alterar seu WhatsApp para inglês --

UPDATE Usuario
SET ds_idioma = 'en-us'
WHERE id_usuario = 8;

SELECT id_usuario, nr_telefone, nm_usuario, ds_idioma
FROM dbo.Usuario;



/* Exemplo de delete */

-- Ana Souza decidiu excluir Diogo de sua lista --

SELECT id_usuario, id_usuario_contato, nm_apelido 
FROM Contato
WHERE id_usuario = 1;

DELETE FROM Contato
WHERE id_usuario = 1 AND id_usuario_contato = 9;
GO

-- Juliana decidiu excluir Mathus da sua lista --

SELECT nm_usuario, id_usuario FROM Usuario;

SELECT id_usuario, id_usuario_contato, nm_apelido 
FROM Contato
WHERE id_usuario = 3;

DELETE FROM Contato
WHERE id_usuario = 3 AND id_usuario_contato = 8;
GO





/* SCRIPTS DE CONSULTA */

-- Verificar quais usuários estão ativos em ordem alfabéticao --

SELECT id_usuario, nm_usuario, nr_telefone
FROM Usuario WHERE is_usuario_ativo = 1
ORDER BY nm_usuario;


-- Quantas mensagens cada usuário já enviou --

SELECT Usuario.nm_usuario, COUNT (Mensagem.id_mensagem) AS total_mensagens
FROM Usuario
LEFT JOIN Mensagem ON Mensagem.id_remetente = Usuario.id_usuario
GROUP BY Usuario.id_usuario, Usuario.nm_usuario
ORDER BY total_mensagens DESC, Usuario.nm_usuario;


-- Quais usuários cadastrados nunca enviaram uma mensagem --

SELECT id_usuario, nm_usuario, nr_telefone, dt_cadastro
FROM Usuario 
LEFT JOIN Mensagem ON id_remetente = usuario.id_usuario
WHERE Mensagem.id_mensagem IS NULL;

-- Verificar a agenda de contatos do usuário ID 1 - Ana Souza -- 

SELECT Contato.id_usuario, Contato.id_usuario_contato, Contato.nm_apelido, Usuario.nm_usuario, Usuario.nr_telefone
FROM Contato 
INNER JOIN Usuario
ON Usuario.id_usuario = Contato.id_usuario_contato 
WHERE Contato.id_usuario = 1;

-- Total de mensagens enviadas --

SELECT COUNT(id_mensagem) AS TOTAL_MENSAGENS
FROM Mensagem;




-- COMMIT E ROLLBACK -- 

BEGIN TRANSACTION 
INSERT INTO Mensagem (id_conversa, id_remetente, ds_tipo, ds_conteudo)
VALUES 
(1, 1, 'Texto', 'Olá, tudo bem?');

COMMIT TRANSACTION;

SELECT COUNT(*) AS total_depois_commit FROM Mensagem;


BEGIN TRANSACTION
INSERT INTO Mensagem (id_conversa, id_remetente, ds_tipo, ds_conteudo)
VALUES
(1, 1, 'Texto', 'Mensagem enviada por engano')

SELECT COUNT(*) AS total_mensagens_transacao FROM Mensagem;

ROLLBACK TRANSACTION;
