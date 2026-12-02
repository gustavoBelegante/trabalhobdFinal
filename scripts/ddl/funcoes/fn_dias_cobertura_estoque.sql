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
