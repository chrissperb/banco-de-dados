-- =====================================================================
-- Script DML - Parte 1: Inserção de Dados
-- Especialista: Christian Sperb
-- =====================================================================

-- 1. Inserção de dados iniciais nas tabelas
-- a. Inserindo 3 categorias
INSERT INTO Categorias (nome) VALUES
('Eletrônicos'),
('Livros'),
('Roupas');

-- b. Inserindo 6 produtos, associando-os às categorias criadas
INSERT INTO Produtos (nome, descricao, preco_unitario, estoque, categoria_id) VALUES
('Smartphone XPTO', 'Última geração com câmera de 108MP', 2999.90, 50, 1),
('Notebook Pro', 'Potente para trabalho e jogos, 16GB RAM', 7499.00, 30, 1),
('O Senhor dos Anéis', 'Edição de colecionador, capa dura', 149.90, 100, 2),
('Inteligência Artificial: Uma Abordagem Moderna', 'Livro referência na área de IA', 299.50, 80, 2),
('Camiseta Básica Branca', '100% Algodão Pima', 59.90, 200, 3),
('Calça Jeans Slim', 'Confortável e estilosa para o dia a dia', 199.99, 150, 3);

-- c. Inserindo 4 clientes e seus respectivos endereços
-- Cliente 1
INSERT INTO Clientes (nome, email, telefone) VALUES ('Ana Silva', 'ana.silva@email.com', '11987654321');
INSERT INTO Enderecos (cliente_id, logradouro, numero, bairro, cidade, estado, cep) VALUES (1, 'Rua das Flores', '123', 'Centro', 'São Paulo', 'SP', '01000-001');

-- Cliente 2
INSERT INTO Clientes (nome, email, telefone) VALUES ('Bruno Costa', 'bruno.costa@email.com', '21912345678');
INSERT INTO Enderecos (cliente_id, logradouro, numero, bairro, cidade, estado, cep) VALUES (2, 'Avenida Copacabana', '456', 'Copacabana', 'Rio de Janeiro', 'RJ', '22020-002');

-- Cliente 3
INSERT INTO Clientes (nome, email, telefone) VALUES ('Carlos Dias', 'carlos.dias@email.com', '31999998888');
INSERT INTO Enderecos (cliente_id, logradouro, numero, bairro, cidade, estado, cep) VALUES (3, 'Rua da Bahia', '789', 'Lourdes', 'Belo Horizonte', 'MG', '30160-011');

-- Cliente 4
INSERT INTO Clientes (nome, email, telefone) VALUES ('Daniela Faria', 'daniela.faria@email.com', '41977776666');
INSERT INTO Enderecos (cliente_id, logradouro, numero, bairro, cidade, estado, cep) VALUES (4, 'Avenida Cândido de Abreu', '101', 'Centro Cívico', 'Curitiba', 'PR', '80530-000');

-- d. Inserindo 5 pedidos com múltiplos produtos
-- Pedido 1 (Cliente: Ana Silva)
INSERT INTO Pedidos (cliente_id, endereco_entrega_id, valor_total) VALUES (1, 1, 3119.70); -- 1x Smartphone (2999.90) + 2x Camiseta (119.80)
INSERT INTO PedidoItens (pedido_id, produto_id, quantidade, preco_unitario_venda) VALUES
(1, 1, 1, 2999.90),
(1, 5, 2, 59.90);

-- Pedido 2 (Cliente: Bruno Costa)
INSERT INTO Pedidos (cliente_id, endereco_entrega_id, valor_total) VALUES (2, 2, 7798.50); -- 1x Notebook (7499.00) + 1x Livro IA (299.50)
INSERT INTO PedidoItens (pedido_id, produto_id, quantidade, preco_unitario_venda) VALUES
(2, 2, 1, 7499.00),
(2, 4, 1, 299.50);

-- Pedido 3 (Cliente: Carlos Dias)
INSERT INTO Pedidos (cliente_id, endereco_entrega_id, valor_total) VALUES (3, 3, 529.59); -- 1x Livro SdA (149.90) + 3x Camiseta (179.70) + 1x Calça (199.99)
INSERT INTO PedidoItens (pedido_id, produto_id, quantidade, preco_unitario_venda) VALUES
(3, 3, 1, 149.90),
(3, 5, 3, 59.90),
(3, 6, 1, 199.99);

-- Pedido 4 (Cliente: Ana Silva, segundo pedido)
INSERT INTO Pedidos (cliente_id, endereco_entrega_id, valor_total) VALUES (1, 1, 299.50); -- 1x Livro IA (299.50)
INSERT INTO PedidoItens (pedido_id, produto_id, quantidade, preco_unitario_venda) VALUES (4, 4, 1, 299.50);

-- Pedido 5 (Cliente: Daniela Faria)
INSERT INTO Pedidos (cliente_id, endereco_entrega_id, valor_total) VALUES (4, 4, 999.95); -- 5x Calça Jeans (999.95)
INSERT INTO PedidoItens (pedido_id, produto_id, quantidade, preco_unitario_venda) VALUES (5, 6, 5, 199.99);

-- e. Inserindo 5 registros de pagamento
INSERT INTO Pagamentos (pedido_id, metodo_pagamento, status_pagamento, data_pagamento, valor) VALUES
(1, 'Cartão de Crédito', 'Aprovado', NOW(), 3119.70),
(2, 'PIX', 'Aprovado', NOW(), 7798.50),
(3, 'Boleto', 'Recusado', NOW(), 529.59),
(4, 'PIX', 'Aprovado', NOW(), 299.50),
(5, 'Boleto', 'Pendente', NULL, 999.95);

-- =====================================================================
-- Script DML - Parte 2: Atualização de Status de Pedidos
-- =====================================================================

-- 2. Altera o status dos pedidos com pagamento APROVADO para 'Enviado'
UPDATE Pedidos
SET status_pedido = 'Enviado'
WHERE pedido_id IN (
    SELECT pedido_id FROM Pagamentos WHERE status_pagamento = 'Aprovado'
);

-- Altera o status do pedido com pagamento RECUSADO para 'Cancelado'
UPDATE Pedidos
SET status_pedido = 'Cancelado'
WHERE pedido_id IN (
    SELECT pedido_id FROM Pagamentos WHERE status_pagamento = 'Recusado'
);

-- Nota: O pedido 5, cujo pagamento está 'Pendente', permanecerá com o status
-- padrão 'Processando', pois não se encaixa nas regras de atualização acima.

-- =====================================================================
-- Script DML - Parte 3: Teste de Exclusão e FOREIGN KEYS
-- =====================================================================

-- 3. Tentativa de exclusão do cliente 'Ana Silva' (cliente_id = 1)
-- IMPORTANTE: Esta operação irá FALHAR, e esse é o comportamento esperado.

DELETE FROM Clientes WHERE cliente_id = 1;