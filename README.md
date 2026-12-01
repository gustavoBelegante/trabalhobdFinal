## Projeto Sistema de Estoque para E-Commerce - Grupo A

Este projeto consiste na criação de um modelo físico de um banco de dados para um sistema de estoque para e-commerce. O projeto foi desenvolvido em C# .NET, criando um CRUD para cadastro dos itens xyz, onde a aplicacao faz conexão com o banco de dados através de uma biblioteca chamada entity framework e realiza operações de adição, atualização e deleção dos dados, usando todos os conceitos e dinâmicas práticas de SQL desenvolvidas em aula.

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

### Passos para execução do CRUD

1. Instrução 1.
```
código 1
```
1. Instrução 2.
```
código 2
```

[Codigo Fonte](crud/)

### Relatório Final
O relatório final está disponível no arquivo [Relatório Final](relatorio-final/Relatorio_Final.docx)

### Referências Bibliográticas

