CREATE INDEX IX_ITEM_ENTRADA_VARIACAO
ON ITEM_ENTRADA (id_variacao, id_entrada)
INCLUDE (quantidade, custo_unitario);
GO
