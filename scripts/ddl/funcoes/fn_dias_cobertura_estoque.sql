CREATE OR ALTER FUNCTION fn_dias_cobertura_estoque (
@id_variacao INT,
@data_inicio DATE,
@data_fim DATE
)
RETURNS DECIMAL(10,2)
AS
BEGIN
DECLARE @Estoque INT;
DECLARE @total_vendido INT;
DECLARE @dias_periodo INT;
DECLARE @media_diaria DECIMAL(18,6);
DECLARE @dias_cobertura DECIMAL(10,2);
SELECT @estoque = qtd_estoque_atual
FROM PRODUTO_VARIACAO
WHERE id_variacao = @id_variacao;

SELECT @total_vendido = ISNULL(SUM(iv.quantidade), 0)
FROM ITEM_VENDA iv
INNER JOIN VENDA v
    ON v.id_venda = iv.id_venda
WHERE iv.id_variacao = @id_variacao
    AND v.status_pedido IN ('PAGO', 'ENVIADO')
    AND v.data_venda >= @data_inicio
    AND v.data_venda < DATEADD(DAY, 1, @data_fim);

SET @dias_periodo = DATEDIFF(DAY, @data_inicio, @data_fim) + 1;

IF @dias_periodo <= 0 OR @total_vendido = 0
    RETURN NULL;

SET @media_diaria =
    CAST(@total_vendido AS DECIMAL(18,6)) / @dias_periodo;

SET @dias_cobertura = @estoque / @media_diaria;

RETURN @dias_cobertura;
END;
GO

;WITH Cobertura AS (
    SELECT
        p.nome AS produto,
        c.nome_cor AS cor,
        t.sigla AS tamanho,
        pv.sku_codigo,
        pv.qtd_estoque_atual,
        dbo.fn_dias_cobertura_estoque(
            pv.id_variacao,
            '2026-11-01',
            '2026-11-26'
        ) AS dias_cobertura
    FROM dbo.PRODUTO_VARIACAO AS pv
    INNER JOIN dbo.PRODUTO AS p
        ON p.id_produto = pv.id_produto
    INNER JOIN dbo.COR AS c
        ON c.id_cor = pv.id_cor
    INNER JOIN dbo.TAMANHO AS t
        ON t.id_tamanho = pv.id_tamanho
)
SELECT
    produto,
    cor,
    tamanho,
    sku_codigo,
    qtd_estoque_atual,
    dias_cobertura
FROM Cobertura
ORDER BY
    CASE WHEN dias_cobertura IS NULL THEN 1 ELSE 0 END,
    dias_cobertura;
