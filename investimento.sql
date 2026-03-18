CREATE DATABASE projeto_investimentos;

USE projeto_investimentos;

DESCRIBE precos_ativos;

CREATE OR REPLACE VIEW view_rentabilidade AS
WITH dados_ordenados AS (
    SELECT Date, Ticker, Preco
    FROM precos_ativos
    ORDER BY Ticker, Date
)
SELECT 
    Date, 
    Ticker, 
    Preco AS preco_atual,
    LAG(Preco) OVER (PARTITION BY Ticker ORDER BY Date) AS preco_anterior,
    (Preco / LAG(Preco) OVER (PARTITION BY Ticker ORDER BY Date) - 1) AS retorno_diario
FROM dados_ordenados;

SELECT * FROM view_rentabilidade;

-- Criar tabela de compras
CREATE TABLE minha_carteira (
    Ticker VARCHAR(20),
    quantidade INT,
    preco_compra DOUBLE,
    data_compra DATE
);

-- Inserir compras fictícias (Exemplo para 3 ativos)
INSERT INTO minha_carteira (Ticker, quantidade, preco_compra, data_compra)
VALUES 
('VALE3.SA', 100, 75.50, '2023-01-02'),
('PETR4.SA', 200, 24.20, '2023-01-02'),
('ITUB4.SA', 150, 25.10, '2023-01-02');

SELECT 
    c.Ticker, 
    c.quantidade, 
    c.preco_compra, 
    p.preco_atual,
    (p.preco_atual * c.quantidade) AS valor_atual
FROM minha_carteira c
LEFT JOIN view_rentabilidade p ON c.Ticker = p.Ticker
WHERE p.Date = (SELECT MAX(Date) FROM precos_ativos);

CREATE OR REPLACE VIEW view_patrimonio_atual AS
SELECT 
    c.Ticker, 
    c.quantidade, 
    c.preco_compra, 
    p.preco_atual,
    (p.preco_atual * c.quantidade) AS valor_investido_atual,
    (c.preco_compra * c.quantidade) AS valor_investido_inicial,
    ((p.preco_atual / c.preco_compra) - 1) AS lucro_percentual
FROM minha_carteira c
LEFT JOIN view_rentabilidade p ON c.Ticker = p.Ticker
WHERE p.Date = (
    SELECT MAX(Date) 
    FROM precos_ativos p2 
    WHERE p2.Ticker = c.Ticker
);