-- Consultas no banco e tabelas

-- Recuperação com JOIN entre tabelas de especialização
-- Liste todos os clientes que são Pessoas Físicas, mostrando o nome e o CPF.

SELECT c.Nome, c.Email, pf.CPF
FROM Cliente c
JOIN Cliente_PF pf ON c.idCliente = pf.idCliente;


-- Quais mecânicos trabalharam em mais de uma ordem de serviço?
-- Cláusulas utilizadas: SELECT, FROM, JOIN...ON, GROUP BY, HAVING.
SELECT m.Nome, m.Especialidade, COUNT(osm.Ordem_de_Servico_id_OS) AS Total_OS
FROM Mecanico m
JOIN OS_Mecanico osm ON m.idMecanico = osm.Mecanico_idMecanico
GROUP BY m.idMecanico, m.Nome, m.Especialidade
HAVING COUNT(osm.Ordem_de_Servico_id_OS) > 1;


-- Para a ordem de serviço de ID = 2, liste todas as peças utilizadas, a quantidade, o preço unitário e o subtotal por peça.
-- Cláusulas utilizadas: SELECT, FROM, JOIN...ON, WHERE, Atributo Derivado (Subtotal).

SELECT 
    p.Nome AS Peca,
    osp.Quantidade,
    p.Preco AS Preco_Unitario,
    (osp.Quantidade * p.Preco) AS Subtotal
FROM Ordem_Servicos_Pecas osp
JOIN Pecas p ON osp.Pecas_idPecas = p.idPecas
WHERE osp.Ordem_de_Servico_id_OS = 2;

/* Para a ordem de serviço ID = 1, recalcule seu valor total somando os serviços e as peças
para verificar se o Valor_Total armazenado está correto.
Cláusulas utilizadas: SELECT, FROM, WHERE, Subqueries Correlacionadas, 
SUM, JOIN, Atributo Derivado.*/

SELECT
    os.Valor_Total AS Valor_Armazenado,
    (
        (SELECT SUM(Valor) FROM OS_Servico WHERE Ordem_de_Servico_id_OS = os.id_OS) +
        (SELECT SUM(p.Preco * osp.Quantidade) 
         FROM Ordem_Servicos_Pecas osp 
         JOIN Pecas p ON osp.Pecas_idPecas = p.idPecas 
         WHERE osp.Ordem_de_Servico_id_OS = os.id_OS)
    ) AS Valor_Calculado
FROM Ordem_de_Servico os
WHERE os.id_OS = 1;

