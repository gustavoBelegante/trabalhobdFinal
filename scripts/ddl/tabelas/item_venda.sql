CREATE TABLE ITEM_VENDA (
    id_item_venda INT IDENTITY(1,1) NOT NULL,
    id_venda INT NOT NULL,
    id_variacao INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_ItemVenda PRIMARY KEY (id_item_venda),
    CONSTRAINT FK_ItemVenda_Venda FOREIGN KEY (id_venda)
        REFERENCES VENDA(id_venda),
    CONSTRAINT FK_ItemVenda_Variacao FOREIGN KEY (id_variacao)
        REFERENCES PRODUTO_VARIACAO(id_variacao),
    CONSTRAINT UQ_ItemVenda_Unico UNIQUE (id_venda, id_variacao),
    CONSTRAINT CK_ItemVenda_Qtd CHECK (quantidade > 0),
    CONSTRAINT CK_ItemVenda_Preco CHECK (preco_unitario >= 0)
);
GO
