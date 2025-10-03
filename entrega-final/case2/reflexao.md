# Análise comparativa dentro do nosso contexto de feedbacks de aplicativos

### 1. Qual seria o impacto de armazenar isso em um banco relacional (SQL)?
Armazenar esses dados em um banco como PostgreSQL ou MySQL seria totalmente possível, mas enfrentaríamos alguns atritos e desafios de modelagem e manutenção:

- **Esquema Rígido (Schema):** Este é o maior impacto.

  - **Campos Ausentes:** Para o feedback que não tinha comentário ou localização, as colunas existiriam na tabela, mas ficariam com o valor `NULL`. Isso pode levar a tabelas "esparsas" com muitos espaços vazios.

  - **Campos Novos:** Para inserir o feedback com o campo `tags`, não seria possível fazê-lo diretamente. Um desenvolvedor precisaria executar um comando DDL (ALTER TABLE ...) para adicionar a nova coluna (ou, mais realisticamente, criar tabelas de Tags e de junção), o que exigiria uma migração do banco, podendo causar indisponibilidade e tornando o desenvolvimento mais lento.

- **Necessidade de JOINs:** Para evitar a repetição de dados do usuário (nome, email) em cada linha de feedback, a abordagem relacional correta seria normalizar o banco, criando tabelas separadas: `usuarios`, `feedbacks`, `localizacoes`, etc. Para ler um único feedback completo, precisaríamos executar uma consulta com múltiplos JOINs, o que se torna computacionalmente caro à medida que o volume de dados cresce.

- **Complexidade de Modelagem:** A estrutura aninhada e natural do nosso documento (usuario e localizacao dentro do feedback) teria que ser "achatada" ou dividida em várias tabelas. O array tags exigiria a criação de mais duas tabelas (`tags` e `feedback_tags`) para modelar a relação N:M, aumentando a complexidade geral.

        Em resumo, o impacto seria um desenvolvimento mais lento, menor flexibilidade para evoluir o produto e uma potencial queda de performance em leituras de grande volume devido à necessidade de JOINs.

### 2. Quais vantagens o NoSQL (MongoDB) trouxe neste cenário?
Ao optar pelo MongoDB, ganhamos vantagens que resolvem diretamente os problemas citados acima:

- **Flexibilidade de Esquema:** Esta é a principal vantagem. Lidamos com a ausência de campos (`comentario`, `localizacao`) e a adição de novos (`tags`) de forma nativa e transparente, sem nenhuma alteração na estrutura do banco. Isso permite que a equipe de produto adicione novos metadados aos feedbacks de forma ágil.

- **Modelo de Dados Intuitivo:** A estrutura de documento (JSON/BSON) é muito similar aos objetos que os desenvolvedores usam nas linguagens de programação (como JavaScript, Python, etc.). Isso simplifica o desenvolvimento, pois não há necessidade de um mapeamento objeto-relacional (ORM) complexo.

- **Performance de Leitura:** Todas as informações de um feedback estão contidas em um único documento. Para exibir um feedback na tela, o banco de dados realiza uma única e rápida operação de leitura, sem JOINs. Para uma aplicação que precisa carregar milhares de comentários rapidamente, essa é uma vantagem massiva.

- **Escalabilidade Horizontal:** Bancos como o MongoDB são projetados desde o início para escalar horizontalmente ("scale-out"), ou seja, distribuindo os dados por múltiplos servidores. Isso os torna ideais para lidar com o crescimento explosivo de dados, como é o caso de feedbacks de um app popular.

### 3. E os desafios? Flexibilidade demais pode atrapalhar?
Sim, absolutamente. <br>
A flexibilidade é uma faca de dois gumes e, se não for gerenciada, pode se tornar um grande desafio.

- **Inconsistência de Dados:** Este é o principal risco. Como o banco de dados não impõe um esquema, a aplicação pode acidentalmente salvar dados inconsistentes. Por exemplo:

  - Um desenvolvedor pode salvar plataforma: "android" (minúsculo) e outro plataforma: "Android" (maiúsculo). Para o banco, são duas strings diferentes, o que quebraria relatórios que tentassem agrupar por plataforma.

  - O campo `versao_app` poderia ser salvo ora como string ("1.8.2"), ora como número (1.8), tornando as comparações e filtros de versão um pesadelo.

- **A "Lógica de Negócio" na Aplicação:** A responsabilidade pela integridade e consistência dos dados é transferida do banco de dados (onde o DBA definiria as regras no DDL) para a aplicação. Os desenvolvedores precisam ser disciplinados, criar validações no código e, idealmente, usar ferramentas como o *Schema Validation* do próprio MongoDB para criar um "contrato" de como os dados devem ser salvos.

- **Duplicação de Dados e Atualizações:** No nosso modelo, se a usuária "Maria Silva" atualizar seu email, precisaríamos encontrar e atualizar todos os documentos de feedback que ela já enviou. Em um banco relacional, a atualização seria feita em um único lugar (na tabela `usuarios`). O NoSQL, neste caso, otimiza para a velocidade de leitura, aceitando a complexidade na atualização de dados duplicados.

        Conclusão: A flexibilidade do NoSQL é uma ferramenta poderosa que acelera o desenvolvimento e melhora a performance para o caso de uso correto. No entanto, ela exige maior disciplina da equipe de desenvolvimento para garantir a consistência dos dados, um trabalho que nos bancos relacionais é, em grande parte, delegado ao próprio banco.