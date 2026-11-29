CREATE TABLE ENTRADA_ESTOQUE (
    id_entrada INT IDENTITY(1,1) NOT NULL,
    id_fornecedor SMALLINT NOT NULL,
    numero_nf VARCHAR(20) NOT NULL,
    data_entrada DATETIME2(0) NOT NULL CONSTRAINT DF_Entrada_Data DEFAULT SYSDATETIME(),
    valor_total DECIMAL(12,2) NOT NULL,

    CONSTRAINT PK_EntradaEstoque PRIMARY KEY (id_entrada),
    CONSTRAINT FK_Entrada_Fornecedor FOREIGN KEY (id_fornecedor)
        REFERENCES FORNECEDOR(id_fornecedor),
    CONSTRAINT CK_Entrada_Valor CHECK (valor_total >= 0)
);
GO
