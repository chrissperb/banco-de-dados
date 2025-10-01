# FACULDADE UNYLEYA - 2025
## Análise e Desenvolvimento de Sistemas || Disciplina de Banco de Dados
### ATIVIDADE 1 - Projeto de Banco de Dados: Gestão de Pedidos em um E-commerce.
Para o desenvolvimento de um banco de dados para o nosso e-commerce, planejei o desenvolvimento e organização dos dados usando a seguinte sequência. 

### Vídeo para assistir a apresentação do projeto: [clique aqui.](https://youtu.be/6Ox4Pb-1Fvw)

### Análise e Aplicação das Formas Normais
**1. Primeira Forma Normal (1FN):** Garantir que cada coluna da tabela contenha apenas um valor (atomicidade) e que não haja grupos de colunas repetidas.

- **Ação:** Em vez de ter colunas como `produto1`, `produto2` em um pedido, criei uma tabela separada para os itens do pedido (`PedidoItens`). Isso resolve a violação da 1FN.

**2. Segunda Forma Normal (2FN):** A tabela já deve estar em 1FN. Além disso, todos os atributos não-chave devem depender da chave primária em sua totalidade, não apenas de parte dela.

- **Ação:** Na tabela PedidoItens, criei uma chave primária composta por (`pedido_id`, `produto_id`). Atributos como `quantidade` e `preco_unitario_na_venda` dependem de ambos (qual produto e em qual pedido). O nome do produto, no entanto, depende apenas do `produto_id`, portanto, ele deve ficar na tabela `Produtos`, não na `PedidoItens`.

**3. Terceira Forma Normal (3FN):** A tabela já deve estar em 2FN. Além disso, não deve haver dependências transitivas, ou seja, nenhum atributo não-chave deve depender de outro atributo não-chave.

- **Ação:** Na tabela `Produtos`, se tivéssemos as colunas `categoria_nome` e `categoria_descricao`, elas dependeriam da categoria do produto, e não diretamente do produto em si. Para resolver isso, criamos uma tabela separada de `Categorias` e deixamos apenas a `categoria_id` (chave estrangeira) na tabela `Produtos`.

### Diagrama de entidades e relações (DER)
Segue abaixo o DER planejado para o e-commerce, em linguagem Mermaid. Nele estão contidas as entidades e suas caracterísiticas (atributos, tipos e descrição).

```mermaid
erDiagram
    CLIENTES {
        int cliente_id PK "ID Unico do Cliente"
        varchar nome "Nome do Cliente"
        varchar email "Email Unico"
        varchar telefone
        datetime data_cadastro
    }

    ENDERECOS {
        int endereco_id PK "ID Unico do Endereco"
        int cliente_id FK "Chave Estrangeira para Clientes"
        varchar logradouro
        varchar numero
        varchar bairro
        varchar cidade
        char estado
        varchar cep
    }

    PEDIDOS {
        int pedido_id PK "ID Unico do Pedido"
        int cliente_id FK "Chave Estrangeira para Clientes"
        int endereco_entrega_id FK "Chave Estrangeira para Enderecos"
        datetime data_pedido
        enum status_pedido "Processando, Enviado, etc."
        decimal valor_total
    }

    PAGAMENTOS {
        int pagamento_id PK "ID Unico do Pagamento"
        int pedido_id FK "Chave Estrangeira para Pedidos"
        enum metodo_pagamento "PIX, Cartão, Boleto"
        enum status_pagamento "Pendente, Aprovado, Recusado"
        datetime data_pagamento
        decimal valor
    }

    PEDIDO_ITENS {
        int pedido_id PK,FK "Parte da PK Composta, FK para Pedidos"
        int produto_id PK,FK "Parte da PK Composta, FK para Produtos"
        int quantidade "Quantidade do produto no pedido"
        decimal preco_unitario_venda "Preço do produto na data da compra"
    }

    PRODUTOS {
        int produto_id PK "ID Unico do Produto"
        int categoria_id FK "Chave Estrangeira para Categorias"
        varchar nome
        text descricao
        decimal preco_unitario "Preço atual do produto"
        int estoque
    }

    CATEGORIAS {
        int categoria_id PK "ID Unico da Categoria"
        varchar nome "Nome da Categoria"
    }

    %% --- Relacionamentos ---
    CLIENTES ||--|{ ENDERECOS : "possui"
    CLIENTES ||--|{ PEDIDOS : "realiza"
    ENDERECOS ||--o{ PEDIDOS : "é entregue em"
    PEDIDOS ||--|{ PAGAMENTOS : "gera"
    PEDIDOS ||--|{ PEDIDO_ITENS : "contém"
    PRODUTOS ||--|{ PEDIDO_ITENS : "compõe"
    CATEGORIAS ||--|{ PRODUTOS : "agrupa"

```
### Explicação do Diagrama:
- **Linhas e Símbolos:** As linhas conectam as tabelas e os símbolos nas pontas representam a cardinalidade da relação.

  - `|| (duas barras verticais) significa "um e somente um".`

  - `|{ (barra e "pé de galinha") significa "um ou muitos".`

  - `o{ (círculo e "pé de galinha") significa "zero ou muitos".`

- **Principais Relacionamentos Visualizados:**

  - **Cliente e Pedidos:** A linha entre CLIENTES e PEDIDOS mostra que "um" cliente `||` pode realizar "um ou muitos" `|{` pedidos.

  - **Pedido e Produtos (Muitos-para-Muitos):** A relação entre PEDIDOS e PRODUTOS é resolvida pela tabela `PEDIDO_ITENS`. O diagrama mostra que "um" pedido pode conter "muitos" itens, e "um" produto pode estar em "muitos" itens de pedidos diferentes.
 
  - **Produto, preço e categoria:** Cada produto tem um preço unitário (atributo do produto) e pertence exclusivamente a uma categoria. Uma categoria, contudo, pode ter muitos produtos.
 
  - **Pedidos e pagamentos:** Cada pedido possui uma data, status (atributos do pedido) e pode ter mais de um método de pagamento (PIX, cartão, boleto). Inseri a possibilidade de mais de um método de pagamento para clientes que usam esta facilidade.
 
  - **Pedidos e Endereços:** Cada pedido está associado a apenas um endereço de entrega.
 

## Detalhamento das tabelas

### Tabela: `Clientes`
Armazena os dados de cada cliente.

| Nome da Coluna    | Tipo de Dado   | Restrições/Notas              |
| :---              | :---           | :---                          |
| **`cliente_id`**  | `INT`          | `PRIMARY KEY, AUTO_INCREMENT` |
| `nome`            | `VARCHAR(255)` | `NOT NULL`                    |
| `email`           | `VARCHAR(255)` | `NOT NULL, UNIQUE`            |
| `telefone`        | `VARCHAR(20)`  | Opcional                      |
| `data_cadastro`   | `DATETIME`     | `DEFAULT CURRENT_TIMESTAMP`   |

### Tabela: `Categorias`
Armazena as categorias dos produtos para evitar redundância.

| Nome da Coluna     | Tipo de Dado   | Restrições/Notas              |
| :---               | :---           | :---                          |
| **`categoria_id`** | `INT`          | `PRIMARY KEY, AUTO_INCREMENT` |
| `nome`             | `VARCHAR(100)` | `NOT NULL, UNIQUE`            |

### Tabela: `Produtos`
Catálogo de todos os produtos disponíveis para venda.

| Nome da Coluna   | Tipo de Dado     | Restrições/Notas                              |
| :---             | :---             | :---                                          |
| **`produto_id`** | `INT`            | `PRIMARY KEY, AUTO_INCREMENT`                 |
| `nome`           | `VARCHAR(255)`   | `NOT NULL`                                    |
| `descricao`      | `TEXT`           | Opcional                                      |
| `preco_unitario` | `DECIMAL(10, 2)` | `NOT NULL`                                    |
| `estoque`        | `INT`            | `DEFAULT 0`                                   |
| `categoria_id`   | `INT`            | `FOREIGN KEY` para `Categorias(categoria_id)` |

### Tabela: `Enderecos`
Armazena os endereços dos clientes. Um cliente pode ter vários endereços.

| Nome da Coluna    | Tipo de Dado   | Restrições/Notas                          |
| :---              | :---           | :---                                      |
| **`endereco_id`** | `INT`          | `PRIMARY KEY, AUTO_INCREMENT`             |
| `cliente_id`      | `INT`          | `FOREIGN KEY` para `Clientes(cliente_id)` |
| `logradouro`      | `VARCHAR(255)` | `NOT NULL`                                |
| `numero`          | `VARCHAR(20)`  | `NOT NULL`                                |
| `complemento`     | `VARCHAR(100)` | Opcional                                  |
| `bairro`          | `VARCHAR(100)` | `NOT NULL`                                |
| `cidade`          | `VARCHAR(100)` | `NOT NULL`                                |
| `estado`          | `CHAR(2)`      | `NOT NULL`                                |
| `cep`             | `VARCHAR(9)`   | `NOT NULL`                                |

### Tabela: `Pedidos`
Armazena o cabeçalho de cada pedido realizado.

| Nome da Coluna        | Tipo de Dado      | Restrições/Notas                                     |
| :---                  | :---              | :---                                                 |
| **`pedido_id`**       | `INT`             | `PRIMARY KEY, AUTO_INCREMENT`                        |
| `cliente_id`          | `INT`             | `FOREIGN KEY` para `Clientes(cliente_id)`            |
| `endereco_entrega_id` | `INT`             | `FOREIGN KEY` para `Enderecos(endereco_id)`          |
| `data_pedido`         | `DATETIME`        | `DEFAULT CURRENT_TIMESTAMP`                          |
| `status_pedido`       | `ENUM`            | `('Processando', 'Enviado', 'Entregue', 'Cancelado')`|
| `valor_total`         | `DECIMAL(10, 2)`  | `NOT NULL`                                           |

### Tabela: `PedidoItens`
Tabela associativa que detalha os produtos de cada pedido.

| Nome da Coluna        | Tipo de Dado     | Restrições/Notas                                      |
| :---                  | :---             | :---                                                  |
| **`pedido_id`**       | `INT`            | `PRIMARY KEY, FOREIGN KEY` para `Pedidos(pedido_id)`  |
| **`produto_id`**      | `INT`            | `PRIMARY KEY, FOREIGN KEY` para `Produtos(produto_id)`|
| `quantidade`          | `INT`            | `NOT NULL`                                            |
| `preco_unitario_venda`| `DECIMAL(10, 2)` | `NOT NULL` -- Preço no momento da compra              |

- **Nota importante:** Armazenei o `preco_unitario_venda` aqui para garantir a integridade histórica. Se o preço do produto na tabela `Produtos` mudar no futuro, o valor deste pedido não será afetado.

### Tabela: `Pagamentos`
Gerencia os detalhes do pagamento de cada pedido.

| Nome da Coluna     | Tipo de Dado   | Restrições/Notas                         |
| :---               | :---           | :---                                     |
| **`pagamento_id`** | `INT`          | `PRIMARY KEY, AUTO_INCREMENT`            |
| `pedido_id`        | `INT`          | `FOREIGN KEY` para `Pedidos(pedido_id)`  |
| `metodo_pagamento` | `ENUM`         | `('PIX', 'Cartão de Crédito', 'Boleto')` |
| `status_pagamento` | `ENUM`         | `('Pendente', 'Aprovado', 'Recusado')`   |
| `data_pagamento`   | `DATETIME`     | `Pode ser NULL se pendente`              |
| `valor`            | `DECIMAL(10,2)`| `NOT NULL`                               |

## Resumo dos Relacionamentos
`Clientes` 1 : N `Pedidos` (Um cliente pode ter N pedidos)

`Clientes` 1 : N `Enderecos` (Um cliente pode ter N endereços)

`Pedidos` 1 : N `Pagamentos` (Um pedido pode ter várias tentativas de pagamento, embora geralmente seja 1:1)

`Categorias` 1 : N `Produtos` (Uma categoria tem N produtos)

`Pedidos` N : M `Produtos` (Um pedido pode ter N produtos, e um produto pode estar em M pedidos). Esta relação é resolvida pela tabela `PedidoItens`, resultando em:

- `Pedidos` 1 : N `PedidoItens`

- `Produtos` 1 : N `PedidoItens`


# Criação das tabelas
A criação das tabelas acima descritas pode ser feita através do arquivo `criacao-tabelas.sql`. 
## Principais Pontos do Script:
- **Ordem de Criação:** As tabelas são criadas em uma ordem que respeita suas dependências (chaves estrangeiras), evitando erros durante a execução.

- **Chaves Primárias (`PRIMARY KEY`):** Cada tabela tem uma chave primária claramente definida para identificar unicamente cada registro. A tabela `PedidoItens` utiliza uma chave primária composta (`pedido_id`, `produto_id`).

- **Chaves Estrangeiras (`FOREIGN KEY`):** As relações entre as tabelas são estabelecidas com `FOREIGN KEY`, e as cláusulas `ON DELETE` foram definidas com estratégias diferentes:

  - **CASCADE:** Se um registro pai é deletado, os registros filhos correspondentes também são (ex: Endereços de um Cliente).

  - **RESTRICT:** Impede que um registro pai seja deletado se ele tiver registros filhos associados (ex: não permitir apagar um Cliente que já fez Pedidos).

  - **SET NULL:** Se o registro pai é deletado, a coluna da chave estrangeira no registro filho é definida como `NULL` (ex: Produtos de uma Categoria).

  - **Restrições de Verificação (`CHECK`):** Foram adicionadas para garantir que valores numéricos como preços e quantidades sejam sempre positivos/não-negativos, adicionando uma camada extra de validação de dados.

- **Valores Padrão (`DEFAULT`):** Colunas como `data_cadastro` e `status_pedido` recebem um valor padrão, simplificando a inserção de novos registros.

- **Unicidade (`UNIQUE`):** Garante que não haja emails de clientes ou nomes de categorias duplicados.

# Inserção e manipulação de dados na tabela
Alguns scripts de inserção e manipulação de dados para as tabelas criadas estão descritas no arquivo `manipulacao-tabelas.sql`.
## Explicação do Comportamento das FOREIGN KEYS:
Ao tentar executar o comando 
```bash
DELETE FROM 
    Clientes 
WHERE 
    cliente_id = 1;
```

o sistema de gerenciamento de banco de dados retornará um erro de violação de chave estrangeira.

### Por que isso acontece?

**Restrição `ON DELETE RESTRICT` na Tabela Pedidos:**

Eu defini a chave estrangeira `fk_pedido_cliente` na tabela `Pedidos` com a restrição `ON DELETE RESTRICT`.

Isso significa: _"Não permita a exclusão de um cliente se ele possuir um ou mais pedidos associados"_.

```quote
Como a cliente Ana Silva (ID 1) tem dois pedidos (ID 1 e 4), o banco de dados restringe a exclusão para proteger a integridade dos dados históricos de vendas. Esta é a prática mais segura para entidades transacionais como pedidos.
```

**Restrição `ON DELETE CASCADE` na Tabela `Enderecos`:**

Por outro lado, a chave estrangeira `fk_endereco_cliente` na tabela `Enderecos` foi definida com `ON DELETE CASCADE`.

Isso significa: _"Se um cliente for excluído, exclua em cascata todos os endereços associados a ele"_.

```quote
Se a exclusão da Ana Silva fosse permitida (ou seja, se ela não tivesse nenhum pedido), o comando `DELETE` teria sucesso e, como consequência, o endereço dela (ID 1) na tabela `Enderecos` seria automaticamente apagado. Esta abordagem é útil para dados que não fazem sentido existir sem seu "dono", como os endereços de um cliente.
```

**Conclusão:** A falha na exclusão demonstra que as regras de integridade estão funcionando perfeitamente, impedindo a remoção acidental de dados vitais para o negócio.

# Exemplos de consultas analíticas
Scripts de consulta com os comandos mais utilizados da linguagem SQL foram adicionados no arquivo `consultas-analiticas.sql`. São 10 scripts comentados, com amplo uso no dia-a-dia de qualquer e-commerce.
