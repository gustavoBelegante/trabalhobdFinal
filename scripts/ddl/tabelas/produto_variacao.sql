CREATE TABLE PRODUTO_VARIACAO (
    id_variacao INT IDENTITY(1,1) NOT NULL,
    id_produto INT NOT NULL,
    id_cor TINYINT NOT NULL,
    id_tamanho TINYINT NOT NULL,
    sku_codigo VARCHAR(30) NOT NULL,
    codigo_barras VARCHAR(14) NULL,
    qtd_estoque_atual INT NOT NULL CONSTRAINT DF_Variacao_Estoque DEFAULT 0,
    estoque_minimo SMALLINT NOT NULL CONSTRAINT DF_Variacao_Minimo DEFAULT 5,

    CONSTRAINT PK_ProdutoVariacao PRIMARY KEY (id_variacao),
    CONSTRAINT FK_Variacao_Produto FOREIGN KEY (id_produto)
        REFERENCES PRODUTO(id_produto),
    CONSTRAINT FK_Variacao_Cor FOREIGN KEY (id_cor)
        REFERENCES COR(id_cor),
    CONSTRAINT FK_Variacao_Tamanho FOREIGN KEY (id_tamanho)
        REFERENCES TAMANHO(id_tamanho),
    CONSTRAINT UQ_Variacao_Sku UNIQUE (sku_codigo),
    CONSTRAINT UQ_Variacao_Combinacao UNIQUE (id_produto, id_cor, id_tamanho),
    CONSTRAINT CK_Variacao_Estoque CHECK (qtd_estoque_atual >= 0),
    CONSTRAINT CK_Variacao_Minimo CHECK (estoque_minimo >= 0)
);
GO
