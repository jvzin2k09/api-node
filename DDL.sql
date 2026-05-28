DROP DATABASE saep;
CREATE DATABASE saep;
USE saep;

CREATE TABLE produtos (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(200),
quantidade INT,
valor DECIMAL(10, 2),
categoria VARCHAR(200));

CREATE TABLE movimentacoes (
id INT AUTO_INCREMENT PRIMARY KEY,
dt_entrada DATE,
dt_saida DATE,
tipo VARCHAR(10),
quantidade INT,
id_produto INT);

CREATE VIEW v_produto AS
SELECT 
nome,
quantidade, 
valor,
categoria,
(quantidade * valor) AS
valor_total
FROM produtos;

CREATE VIEW vw_alerta_estoque AS
SELECT 
    id,
    nome,
    quantidade,
    ROUND(((quantidade / 100) * 100), 2) AS percentual_nivel
FROM produtos;