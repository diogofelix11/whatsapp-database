USE WhatsAppDB;
GO

/* 1. TESTES DA TABELA USUARIO */

/* Telefone duplicado (telefone já cadastrado). */
INSERT INTO Usuario (nr_telefone, nm_usuario)
VALUES ('+5513991110051', N'Ana Souza');

/* Telefone no formado inválido. */
INSERT INTO Usuario (nr_telefone, nm_usuario)
VALUES ('11999999999', N'Telefone Inválido');

/* Nome não informado */
INSERT INTO Usuario (nr_telefone)
VALUES ('+5513999990001');

SELECT * FROM Usuario;


/* 2. TESTES DA TABELA CONTATO */

/* Contato válido: Gabriel Alves (ID 4) adiciona Gabrielle Mota (ID 5). */
INSERT INTO Contato (id_usuario, id_usuario_contato, nm_apelido)
VALUES (4, 5, N'Gabi');

/* Contato duplicado, Ana (ID 1) já tem Bruno (ID 2) como contato. */
INSERT INTO Contato (id_usuario, id_usuario_contato, nm_apelido)
VALUES (1, 2, N'Bruno');

/* Usuário adicionando a si mesmo. */
INSERT INTO Contato (id_usuario, id_usuario_contato, nm_apelido)
VALUES (1, 1, N'Eu');

SELECT * FROM Contato;


/* 3. TESTES DA TABELA CONVERSA */

/* Conversa válida. */
INSERT INTO Conversa (ds_tipo_conversa)
VALUES ('INDIVIDUAL');

/* Tipo inválido. */
INSERT INTO Conversa (ds_tipo_conversa)
VALUES ('FAMILIA');

SELECT * FROM Conversa;


/* 4. TESTES DA TABELA GRUPO */

/* Conversa inexistente */
INSERT INTO Grupo (id_conversa, nm_nome_grupo, id_criador)
VALUES (99, N'Grupo da Turma', 9);

/* Criador inexistente */
INSERT INTO Grupo (id_conversa, nm_nome_grupo, id_criador)
VALUES (1, N'Grupo Teste', 99);

SELECT * FROM Grupo;


/* 5. TESTES DA TABELA PARTICIPANTECONVERSA */

/* Mesmo participante na mesma conversa: Ana (ID 1) já participa da conversa 1. */
INSERT INTO ParticipanteConversa (id_conversa, id_usuario)
VALUES (1, 1);

SELECT id_conversa, id_usuario
FROM ParticipanteConversa
WHERE id_usuario = 1;

/* Usuário inexistente */
INSERT INTO ParticipanteConversa (id_conversa, id_usuario)
VALUES (1, 99);

/* Cargo inválido */
INSERT INTO ParticipanteConversa (id_conversa, id_usuario, ds_cargo)
VALUES (1, 2, 'Moderador');

/* Data de saída anterior à entrada. */
INSERT INTO ParticipanteConversa
    (id_conversa, id_usuario, dt_entrada, dt_saida)
VALUES
    (1, 2, '2026-11-16 15:00:00', '2026-11-16 14:00:00');

/* Beatriz (ID 6) silencia sua participação na conversa 6. */
UPDATE ParticipanteConversa
SET is_silenciada = 1
WHERE id_conversa = 6
AND id_usuario = 6;

SELECT Usuario.nm_usuario, Usuario.id_usuario, Grupo.nm_nome_grupo, ParticipanteConversa.id_conversa, ParticipanteConversa.is_silenciada 
FROM ParticipanteConversa
INNER JOIN Usuario
ON Usuario.id_usuario = ParticipanteConversa.id_usuario
INNER JOIN Grupo
ON ParticipanteConversa.id_conversa = Grupo.id_conversa
WHERE ParticipanteConversa.id_usuario = 6
AND ParticipanteConversa.id_conversa = 6;



/* 6. TESTES DA TABELA MENSAGEM */

/* Mensagem válida: Ana (ID 1) participa da conversa 1. */
INSERT INTO Mensagem (id_conversa, id_remetente, ds_conteudo)
VALUES (1, 1, N'Mensagem de teste');

/* Tipo de mensagem inválido. */
INSERT INTO Mensagem (id_conversa, id_remetente, ds_tipo, ds_conteudo)
VALUES (1, 1, N'Figurinha', N'figurinha.jpg');

/* Remetente que não participa da conversa. */
INSERT INTO Mensagem (id_conversa, id_remetente, ds_conteudo)
VALUES (1, 99, N'Mensagem de teste');

/* Mensagem de texto sem conteúdo. */
INSERT INTO Mensagem (id_conversa, id_remetente, ds_conteudo)
VALUES (1, 1, NULL);

SELECT * FROM Mensagem;


/* 7. TESTES DA TABELA POSTAGEMSTATUS */

/* Status válido para Diogo Felix (ID 9). */
INSERT INTO PostagemStatus
    (id_usuario, ds_tipo_postagem, ds_conteudo_postagem)
VALUES
    (9, 'Texto', N'Estudando SQL');

/* Tipo inválido */
INSERT INTO PostagemStatus
    (id_usuario, ds_tipo_postagem, ds_conteudo_postagem)
VALUES
    (9, 'Áudio', N'Teste');

/* Status sem conteúdo e sem mídia */
INSERT INTO PostagemStatus
    (id_usuario, ds_tipo_postagem)
VALUES
    (9, 'Texto');

SELECT * FROM PostagemStatus;


/* 8. TESTES DA TABELA VISUALIZACAOSTATUS */

/* Visualização válida: Gabriel (ID 4) visualiza o status 1. */
INSERT INTO VisualizacaoStatus (id_postagem, id_usuario)
VALUES (1, 4);

/* Visualização repetida: Ana (ID 1) já visualizou o status 1. */
INSERT INTO VisualizacaoStatus (id_postagem, id_usuario)
VALUES (1, 1);

/* Status inexistente. */
INSERT INTO VisualizacaoStatus (id_postagem, id_usuario)
VALUES (99, 4);

SELECT * FROM VisualizacaoStatus;


/* 9. TESTES DA TABELA CHAMADA */

/* Chamada válida: Ana (ID 1) inicia chamada na conversa 1. */
INSERT INTO Chamada
    (id_conversa, id_iniciador, ds_tipo_chamada, ds_resultado_chamada)
VALUES
    (1, 1, 'Voz', 'Atendida');

/* Tipo de chamada inválido */
INSERT INTO Chamada
    (id_conversa, id_iniciador, ds_tipo_chamada, ds_resultado_chamada)
VALUES
    (1, 1, 'Texto', 'Atendida');

/* Iniciador que não participa da conversa */
INSERT INTO Chamada
    (id_conversa, id_iniciador, ds_tipo_chamada, ds_resultado_chamada)
VALUES
    (1, 99, 'Voz', 'Atendida');

SELECT * FROM Chamada;


/* 10. TESTES DA TABELA PARTICIPANTECHAMADA */

/* Participante válido: Gabriel (ID 4) na chamada 1. */
INSERT INTO ParticipanteChamada (id_chamada, id_usuario)
VALUES (1, 4);

/* Participante repetido: Ana (ID 1) já está na chamada 1. */
INSERT INTO ParticipanteChamada (id_chamada, id_usuario)
VALUES (1, 1);

/* Usuário inexistente */
INSERT INTO ParticipanteChamada (id_chamada, id_usuario)
VALUES (1, 99);

/* Chamada inexistente */
INSERT INTO ParticipanteChamada (id_chamada, id_usuario)
VALUES (99, 8);

/* Registrar a saída de Gabriel da chamada 1. */

UPDATE ParticipanteChamada
SET dt_saida = SYSDATETIME()
WHERE id_chamada = 1
AND id_usuario = 4;

SELECT * FROM ParticipanteChamada;
GO