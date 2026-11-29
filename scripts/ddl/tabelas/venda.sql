CREATE TABLE VENDA (
    id_venda INT IDENTITY(1,1) NOT NULL,
    id_cliente INT NOT NULL,
    data_venda DATETIME2(0) NOT NULL CONSTRAINT DF_Venda_Data DEFAULT SYSDATETIME(),
    status_pedido VARCHAR(15) NOT NULL CONSTRAINT DF_Venda_Status DEFAULT 'PAGO',
    valor_total DECIMAL(12,2) NOT NULL,

    CONSTRAINT PK_Venda PRIMARY KEY (id_venda),
    CONSTRAINT FK_Venda_Cliente FOREIGN KEY (id_cliente)
        REFERENCES CLIENTE(id_cliente),
    CONSTRAINT CK_Venda_Status CHECK (
        status_pedido IN ('PENDENTE', 'PAGO', 'ENVIADO', 'CANCELADO')
    ),
    CONSTRAINT CK_Venda_Valor CHECK (valor_total >= 0)
);
GO
