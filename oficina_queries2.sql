/*Unificação de Clientes (PF e PJ) com COALESCE
Como posso gerar uma lista única de todos os clientes, 
exibindo o nome e o documento principal (seja CPF para PF ou CNPJ para PJ)?
Cláusulas e Funções utilizadas:
LEFT JOIN: Garante que todos os clientes da tabela principal Cliente sejam listados, 
mesmo que sua correspondência em Cliente_PF ou Cliente_PJ
não exista (o que não deveria acontecer neste modelo, mas é uma boa prática).
COALESCE(): Uma função muito útil que retorna o primeiro valor não nulo de uma lista de argumentos. 
Aqui, ela verifica se pf.CPF existe; se não, ela usa pj.CNPJ.
IF(): Usado para criar um atributo derivado (Tipo_Cliente) com base na existência do CPF.
*/

SELECT
    c.Nome,
    c.Email,
    COALESCE(pf.CPF, pj.CNPJ) AS Documento,
    IF(pf.CPF IS NOT NULL, 'Pessoa Física', 'Pessoa Jurídica') AS Tipo_Cliente
FROM Cliente c
LEFT JOIN Cliente_PF pf ON c.idCliente = pf.idCliente
LEFT JOIN Cliente_PJ pj ON c.idCliente = pj.idCliente
ORDER BY c.Nome;


/* Categorização de Ordens de Serviço com CASE
Como classificar as ordens de serviço concluídas por faixa de valor,
como "Baixo Custo" (até R200),"Custo Médio"(entre R$ 200 e R$ 500)
e "AltoCusto"(acimade R$ 500)?
Cláusulas e Funções utilizadas:CASE-WHEN-THEN-ELSE-END: 
Permite criar uma lógica condicional diretamente na sua consulta SELECT
para gerar colunas com valores derivados (categorias, status personalizados, etc.).

*/

SELECT
    id_OS,
    Valor_Total,
    CASE
        WHEN Valor_Total <= 200 THEN 'Baixo Custo'
        WHEN Valor_Total > 200 AND Valor_Total <= 500 THEN 'Custo Médio'
        ELSE 'Alto Custo'
    END AS Categoria_de_Custo
FROM Ordem_de_Servico
WHERE Status = 'Concluído'
ORDER BY Valor_Total;



/* Análise de Utilização de Peças e Serviços
Qual é o serviço mais realizado e a peça mais utilizada 
(em quantidade total) em todas as ordens de serviço?
Cláusulas utilizadas:

GROUP BY com COUNT e SUM: COUNT é usado para contar quantas vezes cada serviço foi associado a uma OS. 
SUM é usado para somar as quantidades de cada peça em todas as OS.

LIMIT 1: Usado em conjunto com ORDER BY - DESC para retornar apenas o registro do topo (o mais frequente/utilizado).
*/

-- Para o serviço mais realizado

SELECT
    s.Descricao,
    COUNT(os_s.Servico_idServico) AS Vezes_Realizado
FROM OS_Servico os_s
JOIN Servico s ON os_s.Servico_idServico = s.idServico
GROUP BY s.Descricao
ORDER BY Vezes_Realizado DESC
LIMIT 1;

-- Para a peça mais utilizada

SELECT
    p.Nome,
    SUM(os_p.Quantidade) AS Quantidade_Total_Utilizada
FROM Ordem_Servicos_Pecas os_p
JOIN Pecas p ON os_p.Pecas_idPecas = p.idPecas
GROUP BY p.Nome
ORDER BY Quantidade_Total_Utilizada DESC
LIMIT 1;



