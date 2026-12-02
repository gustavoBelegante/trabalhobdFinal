CREATE OR ALTER PROCEDURE pr_produtos_mais_vendidos
@data_inicio DATE,
@data_fim DATE
AS
BEGIN
SET NOCOUNT ON;
WITH RankingVendas AS (
    SELECT
        c.nome AS categoria,
        p.nome AS produto,
        SUM(iv.quantidade) AS quantidade_vendida,
        DENSE_RANK() OVER (
ORDER BY SUM(iv.quantidade) DESC
) AS posicao
FROM ITEM_VENDA iv
INNER JOIN VENDA v
ON v.id_venda = iv.id_venda
INNER JOIN PRODUTO_VARIACAO pv
ON pv.id_variacao = iv.id_variacao
INNER JOIN PRODUTO p
ON p.id_produto = pv.id_produto
INNER JOIN CATEGORIA c
ON c.id_categoria = p.id_categoria
WHERE v.status_pedido IN ('PAGO', 'ENVIADO')
AND v.data_venda >= @data_inicio
AND v.data_venda < DATEADD(DAY, 1, @data_fim)
GROUP BY
c.id_categoria,
c.nome,
p.id_produto,
p.nome
)
SELECT
categoria,
produto,
quantidade_vendida,
posicao
FROM RankingVendas
ORDER BY posicao, produto;
END;
GO
