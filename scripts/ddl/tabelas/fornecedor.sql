CREATE TABLE FORNECEDOR (
    id_fornecedor SMALLINT IDENTITY(1,1) NOT NULL,
    razao_social VARCHAR(120) NOT NULL,
    cnpj CHAR(14) NOT NULL,
    email VARCHAR(100) NOT NULL,
    telefone VARCHAR(15) NULL,

    CONSTRAINT PK_Fornecedor PRIMARY KEY (id_fornecedor),
    CONSTRAINT UQ_Fornecedor_Cnpj UNIQUE (cnpj)
);
GO
