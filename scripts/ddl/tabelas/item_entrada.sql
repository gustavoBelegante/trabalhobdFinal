CREATE TABLE ITEM_ENTRADA (
    id_item_entrada INT IDENTITY(1,1) NOT NULL,
    id_entrada INT NOT NULL,
    id_variacao INT NOT NULL,
    quantidade INT NOT NULL,
    custo_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_ItemEntrada PRIMARY KEY (id_item_entrada),
    CONSTRAINT FK_ItemEntrada_Entrada FOREIGN KEY (id_entrada)
        REFERENCES ENTRADA_ESTOQUE(id_entrada),
    CONSTRAINT FK_ItemEntrada_Variacao FOREIGN KEY (id_variacao)
        REFERENCES PRODUTO_VARIACAO(id_variacao),
    CONSTRAINT UQ_ItemEntrada_Unico UNIQUE (id_entrada, id_variacao),
    CONSTRAINT CK_ItemEntrada_Qtd CHECK (quantidade > 0),
    CONSTRAINT CK_ItemEntrada_Custo CHECK (custo_unitario >= 0)
);
GO
