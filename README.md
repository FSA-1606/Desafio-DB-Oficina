Desafio: DIO Randstad - Análise de Dados

Projeto de Banco de Dados: Oficina Mecânica

Este repositório contém a solução completa para o desafio de modelagem e implementação de um banco de dados para uma oficina mecânica. O projeto abrange desde a criação do esquema lógico, passando pela implementação do banco com DDL, povoamento com DML, e finalizando com consultas SQL complexas para extração de informações de negócio.


Descrição do Projeto

O objetivo deste desafio foi construir um sistema de banco de dados relacional para gerenciar as operações de uma oficina. O sistema é capaz de registrar clientes (tanto pessoas físicas quanto jurídicas), seus veículos, as ordens de serviço, as equipes de mecânicos responsáveis, e detalhar todas as peças e serviços utilizados em cada ordem.

Modelo de Dados

O banco de dados foi modelado utilizando um Diagrama Entidade-Relacionamento Estendido (EER), que inclui a especialização de `Cliente` em `Cliente_PF` (Pessoa Física) e `Cliente_PJ` (Pessoa Jurídica). As relações N:N (muitos-para-muitos), como a associação de múltiplos mecânicos ou peças a uma mesma ordem de serviço, são resolvidas através de tabelas associativas.

Tecnologias Utilizadas

  - Linguagem:SQL
  - SGBD: MySQL

Estrutura do Repositório

O projeto está organizado nos seguintes arquivos:

  - `EER Oficina.png`: Imagem do Diagrama Entidade-Relacionamento que serviu como base para a modelagem do banco de dados.
  - `oficina_db.sql`: Script DDL (Data Definition Language) contendo os comandos `CREATE TABLE` para construir toda a estrutura do banco de dados `oficina`.
  - `oficina_data.sql`: Script DML (Data Manipulation Language) com os comandos `INSERT` para popular o banco de dados com dados de exemplo, permitindo a execução e teste das queries.
  - `oficina_queries.sql`: Contém um conjunto de consultas SQL para extrair informações relevantes, como listagem de clientes, análise de trabalho dos mecânicos e verificação de valores.
  - `oficina_queries2.sql`: Contém um segundo conjunto de consultas mais avançadas, incluindo unificação de dados, categorização com `CASE` e análise de itens mais utilizados.
  - `README.md`: Este arquivo, com a documentação completa do projeto.

Como Utilizar

Para recriar e testar este projeto em seu ambiente local, siga os passos abaixo:

1.  Clone o repositório:
    ```bash
    git clone https://github.com/seu-usuario/nome-do-repositorio.git
    ```
2.  Crie o banco de dados:Conecte-se ao seu servidor MySQL e execute o script `oficina_db.sql` para criar a estrutura de tabelas.
    ```sql
    -- Exemplo de execução via terminal
    mysql -u seu_usuario -p < oficina_db.sql
    ```
3.  Popule o banco de dados: Execute o script `oficina_data.sql` para inserir os dados de exemplo.
    ```sql
    -- Exemplo de execução via terminal
    mysql -u seu_usuario -p oficina < oficina_data.sql
    ```
4.  Execute as consultas: Abra os arquivos `oficina_queries.sql` e `oficina_queries2.sql` em seu cliente SQL de preferência e execute as queries para explorar os dados.

Consultas Implementadas

O projeto inclui diversas queries para responder a perguntas de negócio. Alguns exemplos são:

  - Listagem de todos os clientes do tipo Pessoa Física com seus respectivos CPFs.
  - Identificação de mecânicos que trabalharam em mais de uma ordem de serviço.
  - Detalhamento de todas as peças utilizadas em uma ordem de serviço específica, com cálculo de subtotal.
  - Geração de uma lista unificada de todos os clientes (PF e PJ), exibindo o documento principal de cada um.
  - Categorização de ordens de serviço concluídas por faixa de valor ("Baixo Custo", "Custo Médio", "Alto Custo").
  - Análise para encontrar qual o serviço mais requisitado e a peça mais utilizada na oficina.
  - Recálculo do valor total de uma OS para verificação de consistência dos dados armazenados.

Autor

Fernando Andrade
