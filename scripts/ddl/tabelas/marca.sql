CREATE TABLE MARCA (
    id_marca TINYINT IDENTITY(1,1) NOT NULL,
    nome VARCHAR(60) NOT NULL,
    pais_origem VARCHAR(40) NULL,

    CONSTRAINT PK_Marca PRIMARY KEY (id_marca),
    CONSTRAINT UQ_Marca_Nome UNIQUE (nome)
);
GO
