CREATE TABLE CATEGORIA (
    id_categoria TINYINT IDENTITY(1,1) NOT NULL,
    id_categoria_pai TINYINT NULL,
    nome VARCHAR(60) NOT NULL,
    ativo BIT NOT NULL CONSTRAINT DF_Categoria_Ativo DEFAULT 1,

    CONSTRAINT PK_Categoria PRIMARY KEY (id_categoria),
    CONSTRAINT FK_Categoria_Pai FOREIGN KEY (id_categoria_pai)
        REFERENCES CATEGORIA(id_categoria)
);
GO
