CREATE TABLE TAMANHO (
    id_tamanho TINYINT IDENTITY(1,1) NOT NULL,
    sigla VARCHAR(10) NOT NULL,
    descricao VARCHAR(40) NULL,
    ordem_exibicao TINYINT NOT NULL,

    CONSTRAINT PK_Tamanho PRIMARY KEY (id_tamanho),
    CONSTRAINT UQ_Tamanho_Sigla UNIQUE (sigla)
);
GO
