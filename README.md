# Banco de Dados — Simulação do WhatsApp

Projeto acadêmico desenvolvido com **Microsoft SQL Server**, com o objetivo de modelar e implementar um banco de dados relacional inspirado nas funcionalidades de um aplicativo de mensagens.

O banco representa usuários, contatos, conversas individuais e em grupo, mensagens, status e chamadas.

## Tecnologias

- Microsoft SQL Server
- SQL (T-SQL)
- SQL Server Management Studio (SSMS)

## Estrutura do projeto

| Arquivo | Descrição |
|---|---|
| `01-criacao-database.sql` | Criação do banco `WhatsAppDB` e das 10 tabelas, com suas chaves e restrições. |
| `02-populacao-dados.sql` | Inserção de dados fictícios para simular o uso do aplicativo. |
| `03-alteracoes-consultas.sql` | Alterações na estrutura, inclusão e atualização de dados, exclusões, consultas e transações. |
| `04-testes.sql` | Testes de inserções válidas e inválidas para verificar as restrições do banco. |
| `diagramas/` | Diagramas relacionais divididos por módulos. |

## Modelo do banco

O banco contém 10 tabelas:

- `Usuario`
- `Contato`
- `Conversa`
- `Grupo`
- `ParticipanteConversa`
- `Mensagem`
- `PostagemStatus`
- `VisualizacaoStatus`
- `Chamada`
- `ParticipanteChamada`

Os diagramas estão divididos em dois módulos para facilitar a leitura:

- [Conversas, mensagens e chamadas](diagramas/conversas-e-chamadas.png)
- [Contatos e status](diagramas/contatos-e-status.png)

Veja também o [README dos diagramas](diagramas/README.md).

## Conceitos praticados

- Modelagem de banco de dados relacional.
- Criação de tabelas e definição de relacionamentos.
- Chaves primárias (PK), estrangeiras (FK) e chaves compostas.
- Restrições `PRIMARY KEY`, `FOREIGN KEY`, `UNIQUE`, `CHECK` e `DEFAULT`.
- Colunas `IDENTITY` e coluna calculada.
- Integridade referencial e exclusão em cascata (`ON DELETE CASCADE`).
- Inserção, atualização e exclusão de registros (`INSERT`, `UPDATE` e `DELETE`).
- Consultas com `SELECT`, `JOIN`, `LEFT JOIN`, `GROUP BY`, `COUNT` e `ORDER BY`.
- Uso de transações com `COMMIT` e `ROLLBACK`.
- Testes de regras e restrições do banco.

## Como executar

Utilize o SQL Server Management Studio (SSMS) ou outra ferramenta compatível com SQL Server.

Em um banco novo, execute os arquivos nesta ordem:

1. `01-criacao-database.sql`
2. `02-populacao-dados.sql`
3. `03-alteracoes-consultas.sql`
4. `04-testes.sql`

**Atenção:** os scripts de criação e alteração foram preparados para uma primeira execução em um banco novo. Não execute novamente os scripts de criação/população sobre o mesmo banco sem antes recriá-lo ou limpar os dados, pois isso pode gerar conflitos de objetos e registros.

O arquivo `04-testes.sql` contém comandos propositalmente inválidos. Alguns deles devem retornar erros do SQL Server: esses erros fazem parte dos testes das restrições, como telefone duplicado, tipo não permitido, usuário inexistente e participante repetido.

## Observação

Este projeto é uma simulação acadêmica para fins de estudo. Não representa a estrutura interna real do WhatsApp e não possui integração com o aplicativo.

## Aprendizados

O desenvolvimento deste projeto permitiu praticar a construção de um banco de dados relacional desde a criação das tabelas até a inserção, consulta e validação dos dados, trabalhando principalmente com relacionamentos e integridade das informações.
