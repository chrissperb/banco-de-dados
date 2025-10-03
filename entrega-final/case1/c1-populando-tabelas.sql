-- =====================================================================
-- Script DML para Inserção de Dados no Banco de Dados da Clínica
-- Especialista: Christian Sperb
-- SGBD: PostgreSQL
-- Data: 01/10/2025
-- =====================================================================

-- 1. Inserindo 3 Médicos de diferentes especialidades
INSERT INTO Medicos (nome, especialidade, crm, telefone) VALUES
('Dr. Carlos Andrade', 'Cardiologia', 'SP-123456', '11988887777'),
('Dra. Beatriz Lima', 'Dermatologia', 'RJ-654321', '21977776666'),
('Dr. Fernando Costa', 'Ortopedia', 'MG-112233', '31966665555');

-- 2. Inserindo 5 Pacientes
INSERT INTO Pacientes (nome, data_nascimento, cpf, telefone, email) VALUES
('Ana Clara Souza', '1985-04-12', '111.222.333-44', '11911112222', 'ana.souza@email.com'),
('Bruno Rocha', '1992-08-25', '222.333.444-55', '21922223333', 'bruno.rocha@email.com'),
('Camila Martins', '1978-11-30', '333.444.555-66', '31933334444', NULL),
('Diego Ferreira', '2001-01-15', '444.555.666-77', '11944445555', 'diego.f@email.com'),
('Elisa Ribeiro', '1965-07-02', '555.666.777-88', '21955556666', 'elisa.ribeiro@email.com');

-- 3. Inserindo 6 Consultas variadas
-- Pacientes e Médicos são referenciados pelos seus IDs (1, 2, 3...)
INSERT INTO Consultas (paciente_id, medico_id, data_hora, status, observacoes) VALUES
-- Consulta 1: Realizada, com observações
(1, 1, '2025-09-15 10:00:00', 'Realizada', 'Paciente apresenta quadro de hipertensão. Solicitado exame de Holter 24h.'),
-- Consulta 2: Realizada
(2, 2, '2025-09-18 14:30:00', 'Realizada', 'Remoção de nevo benigno no antebraço direito. Retorno em 15 dias.'),
-- Consulta 3: Agendada para o futuro
(3, 3, '2025-10-10 09:00:00', 'Agendada', 'Consulta inicial para avaliação de dor no joelho.'),
-- Consulta 4: Paciente não compareceu
(4, 1, '2025-09-22 11:00:00', 'Não Compareceu', NULL),
-- Consulta 5: Cancelada pelo paciente
(5, 2, '2025-09-28 16:00:00', 'Cancelada', 'Paciente ligou informando imprevisto.'),
-- Consulta 6: Realizada, mesmo paciente da consulta 1
(1, 1, '2025-09-29 10:00:00', 'Realizada', 'Consulta de retorno para análise do exame de Holter.');

-- 4. Inserindo 4 Registros de Pagamento associados às consultas
-- As consultas são referenciadas pelos seus IDs (1, 2, 3...)
INSERT INTO Pagamentos (consulta_id, valor, metodo_pagamento, status_pagamento, data_pagamento) VALUES
-- Pagamento da Consulta 1: Pago via Convênio
(1, 250.00, 'Convênio', 'Pago', '2025-09-15'),
-- Pagamento da Consulta 2: Pago via PIX
(2, 350.00, 'PIX', 'Pago', '2025-09-18'),
-- Pagamento da Consulta 3: Ainda pendente, pois a consulta é futura
(3, 180.00, 'Cartão de Crédito', 'Pendente', '2025-10-01'),
-- Pagamento da Consulta 6: Pago em dinheiro
(6, 250.00, 'Dinheiro', 'Pago', '2025-09-29');

-- Nota: As consultas 4 (Não Compareceu) e 5 (Cancelada) não possuem pagamentos associados,
-- o que está de acordo com a nossa modelagem de dados.

-- =====================================================================
-- Fim do Script
-- =====================================================================