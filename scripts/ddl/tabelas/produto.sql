CREATE TABLE PRODUTO (
    id_produto INT IDENTITY(1,1) NOT NULL,
    id_categoria TINYINT NOT NULL,
    id_marca TINYINT NOT NULL,
    nome VARCHAR(120) NOT NULL,
    descricao VARCHAR(500) NULL,
    composicao_tecido VARCHAR(100) NULL,
    preco_venda DECIMAL(10,2) NOT NULL,
    ativo BIT NOT NULL CONSTRAINT DF_Produto_Ativo DEFAULT 1,

    CONSTRAINT PK_Produto PRIMARY KEY (id_produto),
    CONSTRAINT FK_Produto_Categoria FOREIGN KEY (id_categoria)
        REFERENCES CATEGORIA(id_categoria),
    CONSTRAINT FK_Produto_Marca FOREIGN KEY (id_marca)
        REFERENCES MARCA(id_marca),
    CONSTRAINT CK_Produto_Preco CHECK (preco_venda >= 0)
);
GO
