CREATE OR ALTER TRIGGER dbo.tr_item_entrada_atualiza_estoque
ON dbo.ITEM_ENTRADA
AFTER INSERT, UPDATE, DELETE
AS
BEGIN
    SET NOCOUNT ON;

    ;WITH Alteracoes AS (
        SELECT id_variacao, CONVERT(BIGINT, quantidade) AS ajuste
        FROM inserted

        UNION ALL

        SELECT id_variacao, -CONVERT(BIGINT, quantidade) AS ajuste
        FROM deleted
    ),
    AjustesPorVariacao AS (
        SELECT id_variacao, SUM(ajuste) AS ajuste
        FROM Alteracoes
        GROUP BY id_variacao
        HAVING SUM(ajuste) <> 0
    )
    UPDATE pv
    SET pv.qtd_estoque_atual = pv.qtd_estoque_atual + a.ajuste
    FROM dbo.PRODUTO_VARIACAO AS pv
    INNER JOIN AjustesPorVariacao AS a
        ON a.id_variacao = pv.id_variacao;
END;
GO
