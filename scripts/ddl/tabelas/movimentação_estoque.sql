CREATE TABLE MOVIMENTACAO_ESTOQUE (
    id_movimentacao INT IDENTITY(1,1) NOT NULL,
    id_variacao INT NOT NULL,
    id_venda INT NULL,
    tipo_movimentacao VARCHAR(15) NOT NULL,
    quantidade INT NOT NULL,
    data_hora DATETIME2(0) NOT NULL CONSTRAINT DF_Movimentacao_Data DEFAULT SYSDATETIME(),
    referencia_pedido VARCHAR(30) NULL,
    observacao VARCHAR(200) NULL,

    CONSTRAINT PK_MovimentacaoEstoque PRIMARY KEY (id_movimentacao),
    CONSTRAINT FK_Movimentacao_Variacao FOREIGN KEY (id_variacao)
        REFERENCES PRODUTO_VARIACAO(id_variacao),
    CONSTRAINT FK_Movimentacao_Venda FOREIGN KEY (id_venda)
        REFERENCES VENDA(id_venda),
    CONSTRAINT CK_Movimentacao_Tipo CHECK (
        tipo_movimentacao IN ('ENTRADA', 'SAIDA_VENDA', 'DEVOLUCAO', 'AJUSTE')
    ),
    CONSTRAINT CK_Movimentacao_Qtd CHECK (quantidade <> 0)
);
GO
