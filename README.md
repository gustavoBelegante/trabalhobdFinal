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

## Passos para execução do CRUD

1. **Prepare o banco de dados.** Abra o SQL Server Management Studio (SSMS), conecte-se à sua instância do SQL Server e execute os scripts SQL do projeto. Execute primeiro os scripts de criação do banco e das tabelas e, depois, os scripts de inserção dos dados. Verifique se há categorias e marcas cadastradas, pois elas são necessárias para cadastrar um produto.

   ```sql
   USE [EstoqueEcommerce];
   SELECT id_categoria, nome FROM dbo.CATEGORIA;
   SELECT id_marca, nome FROM dbo.MARCA;
   ```

2. **Configure a conexão.** Abra o projeto no Visual Studio e localize a classe `ConexaoBanco`. Ajuste a string de conexão com o nome da sua instância do SQL Server e o nome do banco. O exemplo abaixo usa autenticação do Windows.

   ```text
   Server=NOME_DA_INSTANCIA;Database=EstoqueEcommerce;Integrated Security=True;
   ```

3. **Execute a aplicação.** No Visual Studio, restaure os pacotes NuGet do projeto, incluindo `Microsoft.Data.SqlClient`, e pressione `F5`. Ao abrir, o formulário carrega as categorias, as marcas e os produtos cadastrados no banco.

4. **Teste as operações do CRUD.**
   - **Cadastrar:** informe o nome, um preço de venda maior que zero, a categoria e a marca. Se desejar, preencha a descrição e a composição do tecido. Clique em **Cadastrar**.
   - **Consultar:** veja os produtos na tabela e clique em uma linha para carregar os dados no formulário.
   - **Atualizar:** selecione um produto, altere os campos desejados e clique em **Atualizar**.
   - **Excluir:** selecione um produto, clique em **Excluir** e confirme. Se houver registros vinculados que impeçam a exclusão, a aplicação exibirá uma mensagem.
   
[Codigo Fonte](crud/)

### Relatório Final
O relatório final está disponível no arquivo [Relatório Final](relatorio-final/Relatorio_Final.docx)

### Referências Bibliográticas

