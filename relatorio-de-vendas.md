# **Relatório de Análise de Vendas – E-commerce**

**Data:** 30 de Setembro de 2025 <br>
**De:** Christian, Desenvolvedor Especialista em Dados <br>
**Para:** Time de Negócios e Liderança

#### **1. Resumo Executivo**
A recente estruturação de nossa base de dados nos permitiu extrair os primeiros indicadores de desempenho do nosso e-commerce. A análise inicial revela três pontos principais:

1.  **Alto Valor Agregado:** Nosso **ticket médio é de R$ 2.549,45**, impulsionado significativamente pela categoria de **Eletrônicos**, que lidera o faturamento.
2.  **Popularidade em Vestuário:** Em termos de volume, os itens da categoria **Roupas** são os mais vendidos, indicando uma forte demanda por produtos de uso diário.
3.  **Potencial de Fidelização:** Já identificamos clientes com compras de altíssimo valor, representando uma oportunidade clara para a criação de programas de fidelidade e marketing de relacionamento.

Este relatório detalha esses pontos e propõe ações para capitalizar sobre estas descobertas.

#### **2. Principais Indicadores de Desempenho (KPIs)**

Com base nos dados coletados, calculamos os seguintes KPIs essenciais:

  * **Faturamento Total (no período analisado):** R$ 12.747,24
  * **Total de Pedidos:** 5
  * **Ticket Médio por Pedido:** **R$ 2.549,45**
      * *Análise:* Este valor é elevado e fortemente influenciado por compras de eletrônicos de alto custo. Isso sugere que temos dois perfis de compra distintos: um de alto valor e outro de menor valor, focado em itens de vestuário.
  * **Produto Mais Vendido (por unidades):** **Calça Jeans Slim (6 unidades)**
      * *Análise:* Nosso item de vestuário com maior preço unitário é também o mais popular em quantidade, mostrando boa aceitação de mercado. A Camiseta Básica segue de perto, com 5 unidades vendidas.
  * **Tempo Médio Entre Pedidos:**
      * *Análise:* Com o conjunto de dados atual (vendas concentradas em um único momento), este cálculo ainda não é representativo. Implementamos a consulta necessária e, à medida que o histórico de vendas crescer, poderemos medir a frequência de compra dos clientes e a eficácia de nossas campanhas de retenção.

#### **3. Consultas Relevantes e Resultados ("Prints")**

Abaixo estão os resultados de algumas das consultas mais importantes para o negócio.

**Consulta 1: Faturamento Total por Categoria** <br>
*Objetivo: Entender quais categorias geram mais receita.*

```sql
-- Query
SELECT 
    c.nome AS categoria, 
    SUM(pi.quantidade * pi.preco_unitario_venda) AS faturamento_total
FROM 
    PedidoItens pi
JOIN 
    Produtos p ON pi.produto_id = p.produto_id
JOIN 
    Categorias c ON p.categoria_id = c.categoria_id
GROUP BY 
    c.categoria_id, 
    c.nome
ORDER BY 
    faturamento_total DESC;
```

**Resultado:**
| Categoria   | Faturamento Total |
| :---        | :---              |
| Eletrônicos | 10798.40          |
| Roupas      | 1429.54           |
| Livros      | 529.30            |

-----

**Consulta 2: Ranking de Produtos Mais Vendidos (por Unidade)** <br>
*Objetivo: Identificar os produtos mais populares para gestão de estoque e marketing.*

```sql
-- Query
SELECT 
    p.nome AS produto, 
    SUM(pi.quantidade) AS total_vendido
FROM 
    PedidoItens pi
JOIN 
    Produtos p ON pi.produto_id = p.produto_id
GROUP BY 
    p.produto_id, 
    p.nome
ORDER BY 
    total_vendido DESC;
```

**Resultado:**
| Produto                                       | Total Vendido |
| :---                                          | :---          |
| Calça Jeans Slim                              | 6             |
| Camiseta Básica Branca                        | 5             |
| Inteligência Artificial: Uma Abordagem Moderna| 2             |
| Smartphone XPTO                               | 1             |
| Notebook Pro                                  | 1             |
| O Senhor dos Anéis                            | 1             |

-----

**Consulta 3: Ranking de Clientes por Valor Gasto (Top Spenders)** <br>
*Objetivo: Identificar nossos clientes mais valiosos.*

```sql
-- Query
SELECT 
    c.nome, 
    gastos.total_gasto
FROM 
    Clientes c
JOIN 
    (SELECT 
        cliente_id, 
        SUM(valor_total) AS total_gasto 
    FROM 
        Pedidos 
    GROUP BY 
        cliente_id) AS gastos
ON c.cliente_id = gastos.cliente_id
ORDER BY 
    gastos.total_gasto DESC;
```

**Resultado:**
| Nome          | Total Gasto |
| :---          | :---        |
| Bruno Costa   | 7798.50     |
| Ana Silva     | 3419.20     |
| Daniela Faria | 999.95      |
| Carlos Dias   | 529.59      |

#### **4. Sugestões de Melhorias e Ações Estratégicas**

Com base na análise, sugerimos as seguintes ações para impulsionar o crescimento:

1.  **Ação: Criar combos de vestuário.**

      * **Dado:** A categoria "Roupas" possui os produtos mais vendidos em volume.
      * **Sugestão:** Lançar ofertas como "Kit Essencial: 2 Camisetas + 1 Calça Jeans com 10% de desconto". Isso pode aumentar o ticket médio dos clientes que buscam esses itens.

2.  **Ação: Investir em marketing para Eletrônicos.**

      * **Dado:** "Eletrônicos" é a categoria com maior faturamento, impulsionada por itens de alto valor.
      * **Sugestão:** Criar campanhas de marketing de performance (Google Ads, Meta Ads) segmentadas para o público interessado em "Notebook Pro" e "Smartphone XPTO", destacando condições de pagamento e especificações técnicas.

3.  **Ação: Implementar um programa de fidelidade (VIP).**

      * **Dado:** Temos clientes, como Bruno Costa, que realizam compras únicas de valor extremamente alto.
      * **Sugestão:** Criar um programa "Cliente VIP" para quem gasta acima de um determinado valor (ex: R$ 5.000). Benefícios podem incluir frete grátis vitalício, acesso antecipado a produtos e um cupom de desconto para a segunda compra, incentivando a retenção.

4.  **Ação: Estratégia de Cross-sell e Up-sell.**

      * **Dado:** O ticket médio é alto, mas concentrado em poucos produtos por carrinho.
      * **Sugestão:** Na página de um "Notebook Pro", recomendar ativamente produtos complementares como mouses, mochilas ou softwares (cross-sell). Para um "Smartphone XPTO", oferecer uma versão com mais memória por um valor adicional (up-sell).

Estamos apenas começando a explorar o potencial dos nossos dados. O próximo passo será a criação de um dashboard em tempo real para acompanhar esses KPIs continuamente.

Estou à disposição para discutir estes pontos em mais detalhes.