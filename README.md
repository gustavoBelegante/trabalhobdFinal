## Projeto Sistema de Estoque para E-Commerce - Grupo A

Este projeto consiste na criação de um modelo físico de um banco de dados para um sistema de estoque para e-commerce. O projeto foi desenvolvido em C# .NET, criando um CRUD para cadastro dos itens xyz, onde a aplicacao faz conexão com o banco de dados através de uma biblioteca chamada entity framework e realiza operações de adição, atualização e deleção dos dados, usando todos os conceitos e dinâmicas práticas de SQL desenvolvidas em aula.

### Integrantes

Andriele Alves de Oliveira - andrieleoliveira1<br>
Gustavo Freitas Belegante - gustavoBelegante1<br>
Matheus Kanareki - matheuskanareki1<br>
Vinicius Bertier de Souza - vbertier71<br>

### Modelo Físico

Utilizamos a ferramenta de modelagem de dados dbdiagram.io para criação do modelo físico do banco de dados, para posterior exportação dos scripts DDL das tabelas e relacionamentos.
Arquivo fonte: 

### Dicionário de Dados
As informações sobre as tabelas e índices foram documentados na planilha ... [Dicionario_de_Dados.xlsx](./Dicionario_de_Dados.xlsx)

### Scripts SQL
Para este projeto foi utilizado o banco de dados [Azure SQL](https://azure.microsoft.com/pt-br/products/azure-sql/database) <br>
Este é o procedimento para criação do banco de dados Azure SQL [Criando SQL Azure serverless no Azure gratuito - Sem cartão de crédito](https://github.com/jlsilva01/sql-azure-satc).

Abaixo, segue os scripts SQL separados por tipo:
+ [Tabelas](scripts/ddl/tabelas)
+ [Índices](scripts/ddl/indices)
+ [Gatilhos](scripts/ddl/gatilhos)
+ [Procedimentos armazenados](scripts/ddl/procedimentos-armazenados)
+ [Funções](scripts/ddl/funcoes)
+ [DML](scripts/dml)

### Código Fonte do CRUD

### Passos para execução do CRUD

### Relatório Final
O relatório final está disponível no arquivo ...[Relatorio_Final.docx](./Relatorio_Final.docx)

### Referências Bibliográticas

