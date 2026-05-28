INSERT INTO produtos (nome, quantidade, valor, categoria)
VALUES  ("pao", 10, 5.00, "comida"),
        ("arroz", 1, 35.00, "comida"),
        ("agua", 1, 2.00, "bebida");

INSERT INTO movimentacoes (dt_entrada, dt_saida, tipo, quantidade, id_produto)
VALUES  ("2026-01-01", "2026-01-02", "comida", "6", "1"),
        ("2026-02-02", "2026-02-03", "comida", "4", "2"),
        ("2026-03-03", "2026-03-04", "comida", "3", "2");
        
SELECT * FROM produtos;

SELECT id, nome, quantidade, ((quantidade / 100) * 100) AS percentual_nivel
FROM produtos

WHERE quantidade <= 0 OR quantidade >= 100;

UPDATE produtos SET quantidade = 101 WHERE id = 4;

SELECT * FROM movimentacoes;

SET SQL_SAFE_UPDATES = 0; -- Desliga o modo seguro

UPDATE movimentacoes SET dt_entrada = '2026-05-28' WHERE id_produto = 1; -- Seu código (Corrigi a data para o padrão YYYY-MM-DD)

SET SQL_SAFE_UPDATES = 1; -- Liga o modo seguro novamente
