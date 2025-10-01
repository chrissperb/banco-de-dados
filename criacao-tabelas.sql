-- =====================================================================
-- Script DDL para Criação da Estrutura do Banco de Dados E-commerce
-- Especialista: Christian Sperb
-- =====================================================================

-- 1. Criação dos tipos ENUM customizados
CREATE TYPE status_pedido_enum AS ENUM('Processando', 'Enviado', 'Entregue', 'Cancelado');
CREATE TYPE metodo_pagamento_enum AS ENUM('PIX', 'Cartão de Crédito', 'Boleto');
CREATE TYPE status_pagamento_enum AS ENUM('Pendente', 'Aprovado', 'Recusado');


-- Tabela de Categorias: Armazena as categorias dos produtos.
-- Criada primeiro por não ter dependências externas.
CREATE TABLE Categorias (
    categoria_id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE,
    CONSTRAINT chk_nome_categoria_nao_vazio CHECK (nome <> '')
);

-- Tabela de Clientes: Armazena os dados dos clientes.
-- Também não possui dependências externas.
CREATE TABLE Clientes (
    cliente_id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_email_valido CHECK (email LIKE '%_@__%.__%')
);

-- Tabela de Produtos: Catálogo de produtos.
-- Depende da tabela Categorias.
CREATE TABLE Produtos (
    produto_id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao TEXT,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL DEFAULT 0,
    categoria_id INT,
    CONSTRAINT fk_produto_categoria FOREIGN KEY (categoria_id) REFERENCES Categorias(categoria_id) ON DELETE SET NULL,
    CONSTRAINT chk_preco_positivo CHECK (preco_unitario >= 0),
    CONSTRAINT chk_estoque_nao_negativo CHECK (estoque >= 0)
);

-- Tabela de Endereços: Armazena os endereços dos clientes.
-- Depende da tabela Clientes.
CREATE TABLE Enderecos (
    endereco_id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL,
    logradouro VARCHAR(255) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    complemento VARCHAR(100),
    bairro VARCHAR(100) NOT NULL,
    cidade VARCHAR(100) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep VARCHAR(9) NOT NULL,
    CONSTRAINT fk_endereco_cliente FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id) ON DELETE CASCADE
);

-- Tabela de Pedidos: Cabeçalho dos pedidos.
-- Depende das tabelas Clientes e Enderecos.
CREATE TABLE Pedidos (
    pedido_id SERIAL PRIMARY KEY,
    cliente_id INT NOT NULL,
    endereco_entrega_id INT NOT NULL,
    data_pedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status_pedido status_pedido_enum NOT NULL DEFAULT 'Processando',
    valor_total DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id) REFERENCES Clientes(cliente_id) ON DELETE RESTRICT,
    CONSTRAINT fk_pedido_endereco FOREIGN KEY (endereco_entrega_id) REFERENCES Enderecos(endereco_id) ON DELETE RESTRICT,
    CONSTRAINT chk_valor_total_positivo CHECK (valor_total >= 0)
);

-- Tabela de Pagamentos: Detalhes do pagamento de cada pedido.
-- Depende da tabela Pedidos.
CREATE TABLE Pagamentos (
    pagamento_id SERIAL PRIMARY KEY,
    pedido_id INT NOT NULL,
    metodo_pagamento metodo_pagamento_enum NOT NULL,
    status_pagamento status_pagamento_enum NOT NULL DEFAULT 'Pendente',
    data_pagamento TIMESTAMP,
    valor DECIMAL(10, 2) NOT NULL,
    CONSTRAINT fk_pagamento_pedido FOREIGN KEY (pedido_id) REFERENCES Pedidos(pedido_id) ON DELETE CASCADE,
    CONSTRAINT chk_valor_pagamento_positivo CHECK (valor >= 0)
);

-- Tabela de PedidoItens: Tabela associativa entre Pedidos e Produtos.
-- Resolve o relacionamento Muitos-para-Muitos.
CREATE TABLE PedidoItens (
    pedido_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario_venda DECIMAL(10, 2) NOT NULL,
    CONSTRAINT pk_pedido_item PRIMARY KEY (pedido_id, produto_id),
    CONSTRAINT fk_item_pedido FOREIGN KEY (pedido_id) REFERENCES Pedidos(pedido_id) ON DELETE CASCADE,
    CONSTRAINT fk_item_produto FOREIGN KEY (produto_id) REFERENCES Produtos(produto_id) ON DELETE RESTRICT,
    CONSTRAINT chk_quantidade_positiva CHECK (quantidade > 0),
    CONSTRAINT chk_preco_venda_positivo CHECK (preco_unitario_venda >= 0)
);

-- =====================================================================
-- Fim do Script
-- =====================================================================