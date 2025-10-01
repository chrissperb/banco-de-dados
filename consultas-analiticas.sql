-- =====================================================================
-- Script DQL - Consultas Analíticas
-- Especialista: Christian Sperb
-- =====================================================================

-- 1 - Objetivo: Listar pedidos de um cliente específico, com total e data.
SELECT
    p.pedido_id,
    p.data_pedido,
    p.valor_total
FROM
    Pedidos p
JOIN
    Clientes c ON p.cliente_id = c.cliente_id
WHERE
    c.nome = 'Ana Silva' -- Altere o nome para consultar outro cliente
ORDER BY
    p.data_pedido DESC;


-- 2 - Objetivo: Ranking de produtos mais vendidos no mês atual.
SELECT p.nome AS produto, SUM(pi.quantidade) AS total_vendido
FROM PedidoItens pi
JOIN Produtos p ON pi.produto_id = p.produto_id
JOIN Pedidos ped ON pi.pedido_id = ped.pedido_id
WHERE
    EXTRACT(MONTH FROM ped.data_pedido) = EXTRACT(MONTH FROM CURRENT_DATE)
    AND EXTRACT(YEAR FROM ped.data_pedido) = EXTRACT(YEAR FROM CURRENT_DATE)
GROUP BY p.produto_id, p.nome ORDER BY total_vendido DESC;

-- 3 - Objetivo: Faturamento total por categoria.
SELECT c.nome AS categoria, SUM(pi.quantidade * pi.preco_unitario_venda) AS faturamento_total
FROM PedidoItens pi
JOIN Produtos p ON pi.produto_id = p.produto_id
JOIN Categorias c ON p.categoria_id = c.categoria_id
GROUP BY c.categoria_id, c.nome
ORDER BY faturamento_total DESC;


-- 4 - Objetivo: Identificar pedidos com pagamento pendente.
SELECT
    p.pedido_id,
    c.nome AS cliente,
    p.data_pedido,
    p.valor_total,
    pag.metodo_pagamento
FROM
    Pedidos p
JOIN
    Pagamentos pag ON p.pedido_id = pag.pedido_id
JOIN
    Clientes c ON p.cliente_id = c.cliente_id
WHERE
    pag.status_pagamento = 'Pendente';


-- 5 - Objetivo: Recalcular o valor total de um pedido específico (ex: Pedido 3).
SELECT
    pedido_id,
    SUM(quantidade * preco_unitario_venda) AS valor_calculado
FROM
    PedidoItens
WHERE
    pedido_id = 3 -- Altere o ID para calcular o valor de outro pedido
GROUP BY
    pedido_id;


-- 6 - Objetivo: Encontrar clientes recorrentes.
SELECT
    c.nome,
    COUNT(p.pedido_id) AS total_pedidos
FROM
    Clientes c
JOIN
    Pedidos p ON c.cliente_id = p.cliente_id
GROUP BY
    c.cliente_id, c.nome
HAVING
    COUNT(p.pedido_id) > 1; -- Ajustado para '> 1' para retornar a 'Ana Silva' com os dados de exemplo.


-- 7 - Objetivo: Classificar pedidos por prioridade de valor.
SELECT
    pedido_id,
    valor_total,
    CASE
        WHEN valor_total > 5000 THEN 'Alta Prioridade'
        WHEN valor_total > 1000 THEN 'Média Prioridade'
        ELSE 'Baixa Prioridade'
    END AS prioridade
FROM
    Pedidos
ORDER BY
    valor_total DESC;


-- 8 - Objetivo: Identificar produtos sem vendas.
-- Nota: Com os dados de exemplo, todos os produtos foram vendidos.
-- Para testar, devemos adicionar um novo produto: INSERT INTO Produtos (nome, preco_unitario, categoria_id) VALUES ('Produto Encalhado', 99.99, 3);
SELECT
    p.produto_id,
    p.nome,
    p.preco_unitario
FROM
    Produtos p
LEFT JOIN
    PedidoItens pi ON p.produto_id = pi.produto_id
WHERE
    pi.pedido_id IS NULL; -- A mágica acontece aqui: filtra onde a junção falha.


-- 9 - Objetivo: Ranking dos 2 clientes que mais gastaram no total.
SELECT
    c.nome,
    gastos.total_gasto
FROM
    Clientes c
JOIN (
    -- Subconsulta que calcula o total gasto por cada cliente
    SELECT
        cliente_id,
        SUM(valor_total) AS total_gasto
    FROM
        Pedidos
    GROUP BY
        cliente_id
) AS gastos ON c.cliente_id = gastos.cliente_id
ORDER BY
    gastos.total_gasto DESC
LIMIT 2;


-- 10 - Objetivo: Criar uma lista unificada de pedidos pagos e pendentes.
-- Primeira consulta: Pedidos com pagamento aprovado
SELECT
    p.pedido_id,
    p.valor_total,
    'Pago' AS status_financeiro
FROM
    Pedidos p
JOIN
    Pagamentos pag ON p.pedido_id = pag.pedido_id
WHERE
    pag.status_pagamento = 'Aprovado'

UNION ALL

-- Segunda consulta: Pedidos com pagamento pendente
SELECT
    p.pedido_id,
    p.valor_total,
    'Pendente' AS status_financeiro
FROM
    Pedidos p
JOIN
    Pagamentos pag ON p.pedido_id = pag.pedido_id
WHERE
    pag.status_pagamento = 'Pendente'
ORDER BY
    pedido_id;