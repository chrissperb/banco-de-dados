# Sistema de Gestão de Clínicas Médicas
## Diagrama de Entidades e Relacionamentos do Banco de Dados


```mermaid
erDiagram
    PACIENTES {
        int paciente_id PK "ID Único do Paciente"
        varchar nome "Nome completo"
        date data_nascimento
        varchar telefone "Telefone para contato"
        varchar email "Email (Opcional)"
        varchar cpf "CPF (Único)"
        datetime data_cadastro
    }

    MEDICOS {
        int medico_id PK "ID Único do Médico"
        varchar nome "Nome completo"
        varchar especialidade "Especialidade médica"
        varchar crm "CRM do Médico (Único)"
        varchar telefone "Telefone profissional"
    }

    CONSULTAS {
        int consulta_id PK "ID Único da Consulta"
        int paciente_id FK "Chave Estrangeira para Pacientes"
        int medico_id FK "Chave Estrangeira para Médicos"
        timestamp data_hora "Data e hora da consulta"
        varchar status "Ex: Agendada, Realizada, Cancelada"
        text observacoes "Anotações da consulta (Prontuário)"
    }

    PAGAMENTOS {
        int pagamento_id PK "ID Único do Pagamento"
        int consulta_id FK "Chave Estrangeira para Consultas (Única)"
        decimal valor "Valor da consulta"
        date data_pagamento
        varchar metodo_pagamento "Ex: PIX, Cartão, Convênio"
        varchar status_pagamento "Ex: Pago, Pendente"
    }

    %% --- Relacionamentos ---
    PACIENTES ||--|{ CONSULTAS : "possui"
    MEDICOS ||--|{ CONSULTAS : "realiza"
    CONSULTAS ||--o| PAGAMENTOS : "gera"
```

### Explicação do Diagrama:
- **Linhas e Símbolos:** As linhas conectam as tabelas e os símbolos nas pontas representam a cardinalidade da relação.

  - `|| (duas barras verticais) significa "um e somente um".`

  - `|{ (barra e "pé de galinha") significa "um ou muitos".`

  - `o{ (círculo e "pé de galinha") significa "zero ou muitos".`