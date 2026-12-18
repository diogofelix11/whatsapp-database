CREATE DATABASE WhatsAppDB;
GO

USE WhatsAppDB;
GO

 
/* 1. TABELA USUARIO - guarda os dados de quem cria conta no aplicativo */
    

CREATE TABLE Usuario(
id_usuario INT IDENTITY(1,1) NOT NULL,
nr_telefone VARCHAR(20) NOT NULL,
nm_usuario NVARCHAR(60) NOT NULL,
ds_recado NVARCHAR(139) NULL CONSTRAINT DF_ds_recado DEFAULT N'Disponível',
foto_url VARCHAR(255) NULL,
dt_cadastro DATETIME2(0) NOT NULL CONSTRAINT DF_dt_cadastro DEFAULT SYSDATETIME(),
is_usuario_ativo BIT NOT NULL CONSTRAINT DF_is_usuario_ativo DEFAULT 1,


CONSTRAINT PK_Usuario PRIMARY KEY (id_usuario),
CONSTRAINT UQ_Usuario_Telefone UNIQUE (nr_telefone),
CONSTRAINT CK_Usuario_Telefone CHECK (nr_telefone LIKE '+[0-9]%' AND nr_telefone NOT LIKE '%[^+0-9]%' AND nr_telefone NOT LIKE '+%+%')
);
GO


/* 2. CONTATO - agenda de cada usuário */

CREATE TABLE Contato (
id_usuario INT NOT NULL,
id_usuario_contato INT NOT NULL,
nm_apelido NVARCHAR(60) NULL,
is_bloqueado BIT NOT NULL CONSTRAINT DF_is_bloqueado DEFAULT 0,
dt_adicao_contato DATETIME2(0) NOT NULL CONSTRAINT DF_adicao_contato DEFAULT SYSDATETIME(),

CONSTRAINT PK_Contato PRIMARY KEY (id_usuario, id_usuario_contato), 
CONSTRAINT FK_Contato_Dono_da_agenda FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario),
CONSTRAINT FK_Contato_Contato_da_agenda FOREIGN KEY (id_usuario_contato) REFERENCES Usuario (id_usuario),
CONSTRAINT CK_Contato_NaoEhEleMesmo CHECK (id_usuario <> id_usuario_contato)
);
GO


/* 3. CONVERSA - toda conversa é INDIVIDUAL ou GRUPO */

CREATE TABLE Conversa(
id_conversa INT IDENTITY(1,1) NOT NULL,
ds_tipo_conversa VARCHAR(10) NOT NULL,
dt_data_criacao DATETIME2(0) NOT NULL CONSTRAINT DF_data_criacao DEFAULT SYSDATETIME(),

CONSTRAINT PK_Conversa PRIMARY KEY (id_conversa),
CONSTRAINT CK_Conversa_Tipo CHECK (ds_tipo_conversa IN ('INDIVIDUAL', 'GRUPO'))
);
GO

/* 4.GRUPO - dados extras das conversas do tipo GRUPO */

CREATE TABLE Grupo(
id_conversa INT NOT NULL,
nm_nome_grupo NVARCHAR(50) NOT NULL,
ds_descricao_grupo NVARCHAR(400) NULL, 
foto_url_grupo VARCHAR(255) NULL,
id_criador INT NOT NULL,

CONSTRAINT PK_Grupo PRIMARY KEY (id_conversa),
CONSTRAINT FK_Grupo_Conversa FOREIGN KEY (id_conversa) REFERENCES Conversa (id_conversa) ON DELETE CASCADE,
CONSTRAINT FK_Grupo_Criador FOREIGN KEY (id_criador) REFERENCES Usuario(id_usuario)
);
GO


/* 5. PARTICIPANTECONVERSA - quem participa de cada conversa */ 

CREATE TABLE ParticipanteConversa(
id_conversa INT NOT NULL,
id_usuario INT NOT NULL,
ds_cargo VARCHAR(10) NOT NULL CONSTRAINT DF_ds_cargo DEFAULT 'Membro',
dt_entrada DATETIME2(0) NOT NULL CONSTRAINT DF_dt_entrada DEFAULT SYSDATETIME(),
dt_saida DATETIME2(0) NULL,
is_silenciada BIT NOT NULL CONSTRAINT DF_is_silenciada DEFAULT 0,

CONSTRAINT PK_ParticipanteConversa PRIMARY KEY (id_conversa, id_usuario),
CONSTRAINT FK_Part_Conversa FOREIGN KEY (id_conversa) REFERENCES Conversa (id_conversa) ON DELETE CASCADE,
CONSTRAINT FK_Part_Usuario FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
CONSTRAINT CK_Part_Cargo CHECK (ds_cargo IN ('Membro', 'Admin')),
CONSTRAINT CK_Part_Saida CHECK (dt_saida IS NULL OR dt_saida >= dt_entrada)
);
GO

/* 6. MENSAGEM A FK composta (id_conversa, id_remetente) garante que SÓ QUEM PARTICIPA da conversa consegue enviar mensagem nela. */

CREATE TABLE Mensagem(
id_mensagem INT IDENTITY(1,1) NOT NULL,
id_conversa INT NOT NULL,
id_remetente INT NOT NULL,
ds_tipo NVARCHAR(12) NOT NULL CONSTRAINT DF_ds_tipo DEFAULT 'Texto',
ds_conteudo NVARCHAR(4000) NULL, 
dt_envio DATETIME2(0) NOT NULL CONSTRAINT DF_dt_envio DEFAULT SYSDATETIME(),
is_encaminhada BIT NOT NULL CONSTRAINT DF_is_encaminhada DEFAULT 0,
is_apagada_para_todos BIT NOT NULL CONSTRAINT DF_is_apagada DEFAULT 0,

CONSTRAINT PK_Mensagem PRIMARY KEY (id_mensagem),
CONSTRAINT FK_Mensagem_Remetente_Participante FOREIGN KEY (id_conversa, id_remetente) REFERENCES ParticipanteConversa (id_conversa, id_usuario),
CONSTRAINT CK_Mensagem_Tipo CHECK (ds_tipo IN ('Texto', 'Imagem', 'Vídeo', 'Áudio', 'Documento', 'Localização')),
CONSTRAINT CK_Mensagem_Texto CHECK (ds_tipo <> 'Texto' OR ds_conteudo IS NOT NULL OR is_apagada_para_todos = 1)
);
GO

/* 7. Postagem Status - */

CREATE TABLE PostagemStatus(
id_postagem INT IDENTITY(1,1) NOT NULL,
id_usuario INT NOT NULL,
ds_tipo_postagem VARCHAR(10) NOT NULL,
ds_conteudo_postagem NVARCHAR(700) NULL,
url_midia VARCHAR(255) NULL,
dt_publicacao DATETIME2(0) NOT NULL CONSTRAINT DF_dt_publicacao DEFAULT SYSDATETIME(),
dt_expiracao AS DATEADD(HOUR, 24, dt_publicacao),

CONSTRAINT PK_PostagemStatus PRIMARY KEY (id_postagem),
CONSTRAINT FK_Postagem_Usuario FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario),
CONSTRAINT CK_Postagem_Tipo CHECK (ds_tipo_postagem IN ('Texto', 'Imagem', 'Video')),
CONSTRAINT CK_Postagem_Conteudo CHECK (ds_conteudo_postagem IS NOT NULL or url_midia IS NOT NULL)
);
GO

/* 8. Visualização do Status */

CREATE TABLE VisualizacaoStatus(
id_postagem INT NOT NULL,
id_usuario INT NOT NULL,
dt_visualizacao DATETIME2(0) NOT NULL CONSTRAINT DF_dt_visualizacao DEFAULT SYSDATETIME(),

CONSTRAINT PK_VisualizacaoStatus PRIMARY KEY (id_postagem, id_usuario),
CONSTRAINT FK_Visualizacao_Postagem FOREIGN KEY (id_postagem) REFERENCES PostagemStatus (id_postagem) ON DELETE CASCADE,
CONSTRAINT FK_Visualizacao_Usuario FOREIGN KEY (id_usuario) REFERENCES Usuario (id_usuario)
);
GO

/* 9. CHAMADAS */

CREATE TABLE Chamada(
id_chamada INT IDENTITY (1,1) NOT NULL,
id_conversa INT NOT NULL,
id_iniciador INT NOT NULL,
ds_tipo_chamada VARCHAR(5) NOT NULL,
dt_inicio_chamada DATETIME2(0) NOT NULL CONSTRAINT DF_inicio_chamada DEFAULT SYSDATETIME(),
dt_fim_chamada DATETIME2(0) NULL,
ds_resultado_chamada VARCHAR(10) NOT NULL,

CONSTRAINT PK_Chamada PRIMARY KEY (id_chamada),
CONSTRAINT FK_Chamada_conversa FOREIGN KEY (id_conversa, id_iniciador) REFERENCES ParticipanteConversa (id_conversa, id_usuario),
CONSTRAINT CK_Tipo_chamada CHECK (ds_tipo_chamada IN ('Voz', 'Video')),
CONSTRAINT CK_Resultado_chamada CHECK (ds_resultado_chamada IN ('Atendida', 'Perdida', 'Recusada')),
CONSTRAINT CK_Fim_chamada CHECK (dt_fim_chamada IS NULL OR dt_fim_chamada >= dt_inicio_chamada)
);
GO

/* 10. Participante da Chamada */

CREATE TABLE ParticipanteChamada(
id_chamada INT NOT NULL,
id_usuario INT NOT NULL,
dt_entrada DATETIME2(0) NOT NULL CONSTRAINT DF_dt_entrada_chamada DEFAULT SYSDATETIME(),
dt_saida DATETIME2(0) NULL,

CONSTRAINT PK_ParticipanteChamada PRIMARY KEY (id_chamada, id_usuario),
CONSTRAINT FK_Chamada FOREIGN KEY (id_chamada) REFERENCES Chamada (id_chamada) ON DELETE CASCADE,
CONSTRAINT FK_Usuario FOREIGN KEY (id_usuario) REFERENCES USUARIO (id_usuario),
CONSTRAINT CK_Saida CHECK (dt_saida IS NULL OR dt_saida >= dt_entrada)
);
GO
