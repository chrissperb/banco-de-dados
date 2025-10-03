-- =====================================================================
-- Case 1
-- Script DDL para Criação da Estrutura do Banco de Dados da Clínica
-- SGBD: PostgreSQL
-- Especialista: Christian Sperb
-- Data: 01/10/2025
-- =====================================================================

-- 1. Criação de Tipos ENUM para padronização de campos de status e método
CREATE TYPE consulta_status AS ENUM ('Agendada', 'Realizada', 'Cancelada', 'Não Compareceu');
CREATE TYPE pagamento_metodo AS ENUM ('PIX', 'Cartão de Crédito', 'Cartão de Débito', 'Dinheiro', 'Convênio');
CREATE TYPE pagamento_status AS ENUM ('Pago', 'Pendente', 'Cancelado');


-- 2. Criação das Tabelas Principais (sem dependências externas)

-- Tabela de Pacientes: Armazena os dados cadastrais dos pacientes.
CREATE TABLE Pacientes (
    paciente_id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    data_nascimento DATE NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(255) UNIQUE,
    data_cadastro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_nome_paciente_nao_vazio CHECK (nome <> '')
);

-- Tabela de Médicos: Armazena os dados dos profissionais da clínica.
CREATE TABLE Medicos (
    medico_id SERIAL PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    especialidade VARCHAR(100) NOT NULL,
    crm VARCHAR(20) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    CONSTRAINT chk_nome_medico_nao_vazio CHECK (nome <> '')
);


-- 3. Criação das Tabelas Dependentes

-- Tabela de Consultas: Entidade central que conecta pacientes e médicos.
CREATE TABLE Consultas (
    consulta_id SERIAL PRIMARY KEY,
    paciente_id INT NOT NULL,
    medico_id INT NOT NULL,
    data_hora TIMESTAMP NOT NULL,
    status consulta_status NOT NULL DEFAULT 'Agendada',
    observacoes TEXT,

    -- Definição das Chaves Estrangeiras
    CONSTRAINT fk_consulta_paciente
        FOREIGN KEY (paciente_id)
        REFERENCES Pacientes(paciente_id)
        ON DELETE RESTRICT, -- Impede excluir um paciente que tenha consultas

    CONSTRAINT fk_consulta_medico
        FOREIGN KEY (medico_id)
        REFERENCES Medicos(medico_id)
        ON DELETE RESTRICT -- Impede excluir um médico que tenha consultas
);

-- Tabela de Pagamentos: Registra as transações financeiras de cada consulta.
CREATE TABLE Pagamentos (
    pagamento_id SERIAL PRIMARY KEY,
    consulta_id INT NOT NULL UNIQUE, -- UNIQUE garante a relação 1-para-1 com Consultas
    valor DECIMAL(10, 2) NOT NULL,
    data_pagamento DATE NOT NULL DEFAULT CURRENT_DATE,
    metodo_pagamento pagamento_metodo NOT NULL,
    status_pagamento pagamento_status NOT NULL DEFAULT 'Pendente',

    -- Definição da Chave Estrangeira
    CONSTRAINT fk_pagamento_consulta
        FOREIGN KEY (consulta_id)
        REFERENCES Consultas(consulta_id)
        ON DELETE CASCADE, -- Se a consulta for deletada, o pagamento associado também é

    -- Definição de Regras de Negócio
    CONSTRAINT chk_valor_nao_negativo CHECK (valor >= 0)
);

-- =====================================================================
-- Fim do Script
-- =====================================================================