## Projeto Sistema de Estoque para E-Commerce - Grupo A

Este projeto consiste na criação de um modelo físico de banco de dados no SQL Server para um sistema de estoque de e-commerce. Como parte do projeto, foi desenvolvida uma aplicação em C# .NET com Windows Forms para cadastrar, consultar, atualizar e excluir produtos.

O cadastro permite informar o nome, a descrição, a composição do tecido, o preço de venda e o status do produto, além de vinculá-lo a uma categoria e a uma marca já cadastradas no banco. A aplicação exibe os produtos em uma tabela e permite selecionar um registro para edição ou exclusão.

A conexão com o SQL Server é feita pela biblioteca Microsoft.Data.SqlClient. A aplicação executa comandos SQL diretamente por meio de SqlCommand, utilizando SELECT, INSERT, UPDATE e DELETE. Os valores do formulário são enviados por parâmetros, e o ID do produto identifica o registro que será atualizado ou excluído.

Ajuste em relação ao seu rascunho: no código que você enviou, a biblioteca usada na conexão é a Microsoft.Data.SqlClient.

### Integrantes

Andriele Alves de Oliveira - andrieleoliveira1<br>
Gustavo Freitas Belegante - gustavoBelegante1<br>
Matheus Kanareki - matheuskanareki1<br>
Vinicius Bertier de Souza - vbertier71<br>

### Modelo Físico

Utilizamos a ferramenta de modelagem de dados dbdiagram.io para criação do modelo físico do banco de dados, para posterior exportação dos scripts DDL das tabelas e relacionamentos.<br>
Arquivo fonte: 

![Diagrama do modelo físico do banco de dados](modelo_fisico/Modelo%20Físico%20-%20Trabalho%20Final%20BD.png)

### Dicionário de Dados
As informações sobre as tabelas e índices foram documentados na planilha [Dicionário de dados](dicionario_dados/Dicionario_de_Dados.xlsx)

### Scripts SQL
Para este projeto foi utilizado o banco de dados [Azure SQL](https://azure.microsoft.com/pt-br/products/azure-sql/database) <br>
Este é o procedimento para criação do banco de dados Azure SQL [Criando SQL Azure serverless no Azure gratuito - Sem cartão de crédito](https://github.com/jlsilva01/sql-azure-satc).

### Como preparar o banco de dados

1. **Crie ou selecione o banco.** No SQL Server local, execute
   `scripts/ddl/criar_banco.sql` pelo SSMS. Se estiver usando o Azure SQL
   e o banco já tiver sido criado no portal, conecte-se diretamente a ele.
2. **Crie as tabelas.** Em uma janela de consulta conectada ao banco
   `EstoqueEcommerce`, execute `scripts/ddl/tabelas/CreateDDL.sql`.
   Esse é o script principal e já cria as 13 tabelas na ordem necessária.
   Os arquivos individuais da pasta `tabelas` servem para consulta.
3. **Popule as tabelas.** No mesmo banco, execute
   `scripts/dml/popula_tabelas.sql`. Execute a carga inicial uma vez,
   em um banco com as tabelas vazias.
4. **Crie os índices adicionais.** Execute os scripts `.sql` da pasta
   `scripts/ddl/indices/`.

Abaixo, segue os scripts SQL separados por tipo:
+ [Tabelas](scripts/ddl/tabelas)
+ [Índices](scripts/ddl/indices)
+ [Gatilhos](scripts/ddl/gatilhos)
+ [Procedimentos armazenados](scripts/ddl/procedimentos-armazenados)
+ [Funções](scripts/ddl/funcoes)
+ [DML](scripts/dml)

### Código Fonte do CRUD

- Linguagem de Programação C# .NET.<br>
- Framework .NET 4.6
- Projeto Windows Forms
- Biblioteca Entity Framework para SQL Server (nativo)

## Passos para a execução do CRUD

### 1. Instale os pré-requisitos

- Git, para clonar o repositório.
- SQL Server, para hospedar o banco de dados.
- SQL Server Management Studio (SSMS), para executar os scripts SQL.
- SDK do .NET compatível com o `TargetFramework` definido no arquivo `.csproj` do CRUD.

### 2. Clone o repositório

No CMD do Windows, abra a pasta onde deseja guardar o projeto e execute:

```cmd
git clone https://github.com/gustavoBelegante/trabalhobdFinal.git
cd trabalhobdFinal
```

### 3. Crie o banco de dados

Abra o SSMS, conecte-se à sua instância do SQL Server e clique em **Nova Consulta**. Execute:

```sql
CREATE DATABASE EstoqueEcommerce;
GO
```

Se o script de criação das tabelas já contiver `CREATE DATABASE EstoqueEcommerce`, pule esse comando e execute a criação pelo próprio arquivo.

### 4. Execute os scripts SQL

No SSMS, abra os arquivos `.sql` do repositório. Em **cada aba**, selecione o banco `EstoqueEcommerce` no menu de bancos ou coloque este trecho no início do script:

```sql
USE EstoqueEcommerce;
GO
```

Execute os arquivos nesta ordem, usando **F5** e verificando a aba **Mensagens** antes de passar ao próximo:

| Ordem | Arquivo ou pasta | O que faz |
| --- | --- | --- |
| 1 | `CreateDDL.sql` | Cria as tabelas e suas restrições. Se o repositório usa arquivos separados em `scripts/ddl/tabelas`, execute primeiro as tabelas referenciadas por chaves estrangeiras. |
| 2 | `InsertDML.sql` | Carrega os dados de exemplo. Execute o arquivo completo, na ordem em que os `INSERT`s aparecem. |
| 3 | `scripts/ddl/funcoes/` | Cria as funções usadas pelo projeto. |
| 4 | `scripts/ddl/procedimentos-armazenados/` | Cria as procedures. |
| 5 | `scripts/ddl/gatilhos/` | Cria os triggers executados nas operações do sistema. |
| 6 | `scripts/ddl/indices/` | Cria os índices. Execute cada arquivo `.sql` da pasta. |

Se algum objeto já foi criado pelo `CreateDDL.sql`, execute apenas uma versão dele. Os gatilhos criados após o `InsertDML.sql` passam a atuar nas operações seguintes. Se os dados de exemplo dependem de algum gatilho para preencher ou atualizar valores, crie esse gatilho antes de rodar o `InsertDML.sql`.

Para conferir se a carga inicial funcionou, execute em uma nova consulta:

```sql
USE EstoqueEcommerce;
GO

SELECT TOP (5) * FROM PRODUTO;
SELECT TOP (5) * FROM PRODUTO_VARIACAO;
SELECT TOP (5) * FROM VENDA;
```

### 5. Configure a conexão do CRUD

Na pasta `crud`, localize onde o projeto define a string de conexão. Procure por `ConnectionStrings` ou `UseSqlServer` nos arquivos do projeto.

Configure a conexão com o **mesmo servidor usado no SSMS** e o banco `EstoqueEcommerce`. Exemplo para autenticação do Windows no ambiente local:

```text
Server=SEU_SERVIDOR;Database=EstoqueEcommerce;Trusted_Connection=True;TrustServerCertificate=True;
```

Substitua `SEU_SERVIDOR` pelo nome que aparece na tela de conexão do SSMS. Se usar autenticação do SQL Server, configure seu usuário e senha localmente.

### 6. Execute o CRUD

No CMD, a partir da raiz do repositório, localize o arquivo de projeto:

```cmd
dir /s /b crud\*.csproj
```

Entre na pasta que contém o `.csproj` do aplicativo CRUD e execute:

```cmd
dotnet restore
dotnet run
```

Com o aplicativo aberto, faça uma consulta pelo CRUD para confirmar que ele está acessando o banco e exibindo os dados carregados.

### 7. Execute as consultas do trabalho

Abra os scripts das perguntas no SSMS, selecione `EstoqueEcommerce` e execute uma consulta por vez. Se uma consulta começar com `WITH`, selecione o bloco inteiro, incluindo todas as CTEs e o `SELECT` final.
   
[Codigo Fonte](crud/)

### Relatório Final
O relatório final está disponível no arquivo [Relatório Final](relatorio-final/Relatorio_Final.docx)

### Referências bibliográficas

- Microsoft Learn — [Expressões de tabela comuns (CTEs) em Transact-SQL](https://learn.microsoft.com/pt-br/sql/t-sql/queries/with-common-table-expression-transact-sql)
- Microsoft Learn — [CREATE TRIGGER (Transact-SQL)](https://learn.microsoft.com/pt-br/sql/t-sql/statements/create-trigger-transact-sql)
- Microsoft Learn — [CREATE INDEX (Transact-SQL)](https://learn.microsoft.com/pt-br/sql/t-sql/statements/create-index-transact-sql)
- Microsoft Learn — [CREATE FUNCTION (Transact-SQL)](https://learn.microsoft.com/pt-br/sql/t-sql/statements/create-function-transact-sql)
- Microsoft Learn — [Criar um procedimento armazenado](https://learn.microsoft.com/pt-br/sql/relational-databases/stored-procedures/create-a-stored-procedure)
- Microsoft Learn — [Visão geral do Entity Framework Core](https://learn.microsoft.com/pt-br/ef/core/)
