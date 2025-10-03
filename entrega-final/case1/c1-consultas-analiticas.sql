-- =====================================================================
-- Scripts DQL para Consultas Analíticas no Banco de Dados da Clínica
-- Especialista: Christian Sperb
-- SGBD: PostgreSQL
-- Data: 01/10/2025
-- =====================================================================

-- 1. Objetivo: Encontrar consultas agendadas para a semana corrente.
-- A data de hoje é: 01 de Outubro de 2025.
SELECT
    p.nome AS paciente,
    m.nome AS medico,
    c.data_hora AS data_da_consulta
FROM
    Consultas c
JOIN
    Pacientes p ON c.paciente_id = p.paciente_id
JOIN
    Medicos m ON c.medico_id = m.medico_id
WHERE
    -- Filtra a data da consulta para a mesma semana da data atual
    -- Usei um recurso do PostgreSQL para truncar a data por semana, o date_trunc
    date_trunc('week', c.data_hora) = date_trunc('week', CURRENT_DATE)
    AND c.status = 'Agendada'
ORDER BY
    c.data_hora;

-- 2. Objetivo: Ranking de médicos por número de consultas realizadas ou agendadas.
SELECT
    m.nome,
    m.especialidade,
    COUNT(c.consulta_id) AS total_consultas
FROM
    Medicos m
JOIN
    Consultas c ON m.medico_id = c.medico_id
GROUP BY
    m.medico_id, m.nome, m.especialidade
ORDER BY
    total_consultas DESC;

-- 3. Objetivo: Somar o valor de todos os pagamentos com status 'Pago' por paciente.
SELECT
    p.nome AS paciente,
    SUM(pag.valor) AS total_pago
FROM
    Pacientes p
JOIN
    Consultas c ON p.paciente_id = c.paciente_id
JOIN
    Pagamentos pag ON c.consulta_id = pag.consulta_id
WHERE
    pag.status_pagamento = 'Pago'
GROUP BY
    p.paciente_id, p.nome
ORDER BY
    total_pago DESC;

-- 4. Objetivo: Listar um histórico detalhado de todas as consultas.
SELECT
    c.data_hora,
    p.nome AS nome_paciente,
    m.nome AS nome_medico,
    m.especialidade,
    c.status
FROM
    Consultas c
JOIN
    Pacientes p ON c.paciente_id = p.paciente_id
JOIN
    Medicos m ON c.medico_id = m.medico_id
ORDER BY
    c.data_hora DESC;

-- 5. Objetivo: Criar um relatório financeiro simplificado das consultas.
SELECT
    c.consulta_id,
    p.nome AS paciente,
    c.data_hora,
    pag.valor,
    CASE
        WHEN pag.status_pagamento = 'Pago' THEN 'Pago'
        WHEN pag.status_pagamento = 'Pendente' THEN 'Em Aberto'
        ELSE 'Sem Lançamento' -- Cobre consultas canceladas ou sem pagamento registrado
    END AS situacao_financeira
FROM
    Consultas c
JOIN
    Pacientes p ON c.paciente_id = p.paciente_id
LEFT JOIN -- Usei LEFT JOIN para incluir consultas que ainda não têm pagamento
    Pagamentos pag ON c.consulta_id = pag.consulta_id
ORDER BY
    c.data_hora DESC;

-- 6. Objetivo: Encontrar pacientes que realizaram 2 ou mais consultas.
SELECT
    nome,
    email,
    telefone
FROM
    Pacientes
WHERE
    paciente_id IN (
        -- Subconsulta que retorna o ID de todos os pacientes com 2 ou mais consultas
        SELECT
            paciente_id
        FROM
            Consultas
        GROUP BY
            paciente_id
        HAVING
            COUNT(consulta_id) >= 2 -- Usando >=2 para retornar a paciente Ana Clara (com 2 consultas) no nosso exemplo
    );

-- 7. Objetivo: Ranking de pagamentos por valor.
SELECT
    p.nome AS paciente,
    pag.valor,
    pag.data_pagamento,
    pag.metodo_pagamento
FROM
    Pagamentos pag
JOIN
    Consultas c ON pag.consulta_id = c.consulta_id
JOIN
    Pacientes p ON c.paciente_id = p.paciente_id
ORDER BY
    pag.valor DESC;