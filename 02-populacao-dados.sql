USE WhatsAppDB;
GO


    /* 1. USUARIOS  */
    INSERT INTO Usuario (nr_telefone, nm_usuario, ds_recado, foto_url, dt_cadastro)
    VALUES
    (N'+5513991110051', N'Ana Souza', N'Estudando SQL', 'https://fotos.com/fotos/ana.jpg', '2026-01-10 08:00:00'),
    (N'+5513991110022', N'Bruno Lima', N'Ocupado', 'https://fotos.com/fotos/bruno.jpg', '2026-01-12 09:30:00'),
    (N'+5513991110033', N'Juliana Mendes', N'Disponível', 'https://fotos.com/fotos/juliana.jpg', '2026-04-28 13:47:52'),
    (N'+5513991110054', N'Gabriel Alves', N'Dormindo', NULL, '2026-02-15 19:45:00'),
    (N'+5513991110098', N'Gabrielle Mota', N'De férias', 'https://fotos.com/fotos/gabrielle.jpg', '2026-08-21 17:56:00'),
    (N'+5513991110047', N'Beatriz Silva', N'Mãe da Luana', 'https://fotos.com/fotos/beatriz.jpg', '2026-05-15 18:03:00'),
    (N'+5513991110038', N'Gabriela Costa', N'De férias', 'https://fotos.com/fotos/gabriela.jpg', '2026-08-21 17:56:00'),
    (N'+5513991110078', N'Matheus Lima', NULL, 'https://fotos.com/fotos/matheus.jpg', '2026-02-12 21:32:00'),
    (N'+5513991110026', N'Diogo Felix', N'Estudando', 'https://fotos.com/fotos/diogo.jpg', DEFAULT),
    (N'+5513991110092', N'Leonardo de Oliveira', NULL, NULL, DEFAULT),
    (N'+5513991110064', N'Jorge Eduardo', NULL, NULL, DEFAULT);


    /* 2. CONTATOS - Agenda */
    INSERT INTO Contato (id_usuario, id_usuario_contato, nm_apelido)
    VALUES
    (1, 2, N'Bruninho'),
    (1, 9, N'Diogo Felix'),
    (1, 4, N'Gabriel'),
    (1, 3, N'Ju Mendes'),
    (9, 6, N'Bia Irmã'),
    (9, 11, N'Jorge'),
    (5, 9, N'Diogo Felix'),
    (5, 10, N'Leo'),
    (3, 4, N'Gabriel'),
    (3, 8, N'Matheus'),
    (8, 10, N'Leonardo'),
    (8, 11, N'Jorge'),
    (2, 1, N'Ana'),
    (2, 6, N'Bia'),
    (10, 3, N'Juliana'),
    (3, 10, N'Leo Oliveira'),
    (7, 5, N'Gabi Mota');

    /* 3. CONVERSAS  */

    INSERT INTO Conversa (ds_tipo_conversa) VALUES ('INDIVIDUAL');

    INSERT INTO Conversa (ds_tipo_conversa) VALUES ('INDIVIDUAL');

    INSERT INTO Conversa (ds_tipo_conversa) VALUES ('INDIVIDUAL');

    INSERT INTO Conversa (ds_tipo_conversa) VALUES ('INDIVIDUAL');

    INSERT INTO Conversa (ds_tipo_conversa) VALUES ('GRUPO');

    INSERT INTO Conversa (ds_tipo_conversa) VALUES ('GRUPO');

    INSERT INTO Conversa (ds_tipo_conversa) VALUES ('GRUPO');

    /* 4. GRUPOS - IDs das conversas: 5, 6 e 7. */
    INSERT INTO Grupo (id_conversa, nm_nome_grupo, ds_descricao_grupo, foto_url_grupo, id_criador)
    VALUES
    (5, N'Turma de Banco de Dados', N'Grupo para projetos de banco de dados', 'https://fotos.com/fotos/grupo-bd.jpg', 9),
    (6, N'Família Felix', N'Grupo da família Felix', 'https://fotos.com/fotos/foto-familia.jpg', 9),
    (7, N'Futebol de domingo', N'Grupo dos amigos do futebol', NULL, 2);

    /* 5. PARTICIPANTES DAS CONVERSAS */
    INSERT INTO ParticipanteConversa (id_conversa, id_usuario, ds_cargo)
    VALUES
    (1, 1, 'Membro'),
    (1, 3, 'Membro'),
    (2, 1, 'Membro'),
    (2, 5, 'Membro'),
    (3, 9, 'Membro'),
    (3, 6, 'Membro'),
    (4, 9, 'Membro'),
    (4, 11, 'Membro'),
    (5, 9, 'Admin'),
    (5, 1, 'Membro'),
    (5, 3, 'Membro'),
    (5, 10, 'Membro'),
    (5, 8, 'Membro'),
    (5, 4, 'Membro'),
    (6, 9, 'Admin'),
    (6, 6, 'Membro'),
    (6, 11, 'Membro'),
    (6, 7, 'Membro'),
    (7, 2, 'Admin'),
    (7, 4, 'Membro'),
    (7, 8, 'Membro'),
    (7, 10, 'Membro'),
    (7, 11, 'Membro');

    /* 6. MENSAGENS */
    INSERT INTO Mensagem (id_conversa, id_remetente, ds_tipo, ds_conteudo, dt_envio)
    VALUES
    (1, 1, 'Texto', N'Oi Ju, tudo bem?', '2026-11-17 17:00:00'),
    (1, 3, 'Texto', N'Tudo ótimo! E você?', '2026-11-17 17:01:00'),
    (1, 1, 'Texto', N'Bora estudar SQL hoje à noite?', '2026-11-17 17:02:00'),
    (1, 3, 'Texto', N'Bora! Pode ser às 20h.', '2026-11-17 17:05:00'),

    (2, 1, 'Texto', N'Como estão as férias?', '2026-11-17 17:10:00'),
    (2, 5, 'Texto', N'Estão ótimas! Estou descansando bastante.', '2026-11-17 17:11:00'),

    (3, 9, 'Texto', N'Bia, você conseguiu terminar os exercícios?', '2026-11-17 17:20:00'),
    (3, 6, 'Texto', N'Consegui sim! Falta revisar alguns detalhes.', '2026-11-17 17:21:00'),
    (3, 9, 'Localização', N'Biblioteca da faculdade', '2026-11-17 17:22:00'),

    (4, 9, 'Texto', N'Jorge, você tem o material da aula?', '2026-11-17 17:25:00'),
    (4, 11, 'Texto', N'Tenho sim, vou te enviar.', '2026-11-17 17:26:00'),
    (4, 11, 'Documento', N'material_aula.pdf', '2026-11-17 17:27:00'),

    (5, 9, 'Texto', N'Pessoal, como está o andamento do trabalho?', '2026-11-17 17:30:00'),
    (5, 3, 'Texto', N'Já terminei a parte de modelagem.', '2026-11-17 17:31:00'),
    (5, 8, 'Texto', N'Estou revisando os relacionamentos.', '2026-11-17 17:32:00'),
    (5, 10, 'Imagem', N'Print do modelo do banco de dados', '2026-11-17 17:33:00'),
    (5, 4, 'Texto', N'Ficou muito bom!', '2026-11-17 17:34:00'),
    (5, 1, 'Documento', N'modelo_banco_dados.pdf', '2026-11-17 17:35:00'),

    (6, 9, 'Texto', N'Pessoal, vamos combinar o almoço de domingo?', '2026-11-17 17:40:00'),
    (6, 6, 'Texto', N'Por mim está combinado!', '2026-11-17 17:41:00'),
    (6, 7, 'Imagem', N'foto_familia.jpg', '2026-11-17 17:42:00'),

    (7, 2, 'Texto', N'Galera, quem vai assistir ao jogo hoje?', '2026-11-17 18:00:00'),
    (7, 4, 'Texto', N'Eu vou! Já estou preparando a pipoca.', '2026-11-17 18:01:00'),
    (7, 8, 'Texto', N'Qual horário começa a partida?', '2026-11-17 18:02:00'),
    (7, 2, 'Texto', N'Às 20h30! Vai ser um jogão.', '2026-11-17 18:03:00'),
    (7, 10, 'Texto', N'Depois do jogo vamos comentar os melhores lances.', '2026-11-17 18:04:00'),
    (7, 11, 'Vídeo', N'melhores_lances.mp4', '2026-11-17 18:05:00');

    /* 7. POSTAGENS DE STATUS - IDs conforme a ordem: 1, 2 e 3. */

    INSERT INTO PostagemStatus (id_usuario, ds_tipo_postagem, ds_conteudo_postagem)
    VALUES (9, 'Texto', N'Estudando SQL Server! Mais uma etapa concluída');

    INSERT INTO PostagemStatus (id_usuario, ds_tipo_postagem, ds_conteudo_postagem, url_midia)
    VALUES (7, 'Imagem', N'Um registro do meu dia!', 'https://fotos.com/status/gabriela.jpg');

    INSERT INTO PostagemStatus (id_usuario, ds_tipo_postagem, ds_conteudo_postagem, url_midia)
    VALUES (1, 'Video', N'Um pouco sobre essa viagem maravilhosa!', 'https://videos.com/status/ana.mp4');

    /* 8. VISUALIZACOES - IDs dos status: 1, 2 e 3. */
    INSERT INTO VisualizacaoStatus (id_postagem, id_usuario)
    VALUES
    (1, 1),
    (1, 5),
    (1, 6),
    (2, 9),
    (2, 1),
    (2, 5),
    (3, 9),
    (3, 3),
    (3, 2);

    /* 9. CHAMADAS - IDs conforme a ordem: 1, 2 e 3. */

    INSERT INTO Chamada (id_conversa, id_iniciador, ds_tipo_chamada, dt_inicio_chamada, dt_fim_chamada, ds_resultado_chamada)
    VALUES (1, 1, 'Voz', '2026-11-16 19:00:00', '2026-11-16 19:15:00', 'Atendida');

    INSERT INTO Chamada (id_conversa, id_iniciador, ds_tipo_chamada, dt_inicio_chamada, dt_fim_chamada, ds_resultado_chamada)
    VALUES (3, 9, 'Video', '2026-11-16 20:00:00', NULL, 'Perdida');

    INSERT INTO Chamada (id_conversa, id_iniciador, ds_tipo_chamada, dt_inicio_chamada, dt_fim_chamada, ds_resultado_chamada)
    VALUES (7, 2, 'Voz', '2026-11-16 21:00:00', '2026-11-16 21:30:00', 'Atendida');

    /* 10. PARTICIPANTES DAS CHAMADAS */
    INSERT INTO ParticipanteChamada (id_chamada, id_usuario, dt_entrada, dt_saida)
    VALUES
    (1, 1, '2026-11-16 19:00:00', '2026-11-16 19:15:00'),
    (1, 3, '2026-11-16 19:00:00', '2026-11-16 19:15:00'),
    (2, 9, '2026-11-16 20:00:00', NULL),
    (3, 2, '2026-11-16 21:00:00', '2026-11-16 21:30:00'),
    (3, 4, '2026-11-16 21:00:00', '2026-11-16 21:30:00'),
    (3, 8, '2026-11-16 21:00:00', '2026-11-16 21:30:00'),
    (3, 10, '2026-11-16 21:00:00', '2026-11-16 21:30:00');

    GO

/* CONFERENCIA GERAL */
SELECT * FROM Usuario ORDER BY id_usuario;
SELECT * FROM Contato ORDER BY id_usuario, id_usuario_contato;
SELECT * FROM Conversa ORDER BY id_conversa;
SELECT * FROM Grupo ORDER BY id_conversa;
SELECT * FROM ParticipanteConversa ORDER BY id_conversa, id_usuario;
SELECT * FROM Mensagem ORDER BY id_mensagem;
SELECT * FROM PostagemStatus ORDER BY id_postagem;
SELECT * FROM VisualizacaoStatus ORDER BY id_postagem, id_usuario;
SELECT * FROM Chamada ORDER BY id_chamada;
SELECT * FROM ParticipanteChamada ORDER BY id_chamada, id_usuario;
GO


USE WhatsAppDB;
GO

SELECT 'Usuario' AS Tabela, COUNT(*) AS Total FROM Usuario
UNION ALL
SELECT 'Contato', COUNT(*) FROM Contato
UNION ALL
SELECT 'Conversa', COUNT(*) FROM Conversa
UNION ALL
SELECT 'Grupo', COUNT(*) FROM Grupo
UNION ALL
SELECT 'ParticipanteConversa', COUNT(*) FROM ParticipanteConversa
UNION ALL
SELECT 'Mensagem', COUNT(*) FROM Mensagem
UNION ALL
SELECT 'PostagemStatus', COUNT(*) FROM PostagemStatus
UNION ALL
SELECT 'VisualizacaoStatus', COUNT(*) FROM VisualizacaoStatus
UNION ALL
SELECT 'Chamada', COUNT(*) FROM Chamada
UNION ALL
SELECT 'ParticipanteChamada', COUNT(*) FROM ParticipanteChamada;