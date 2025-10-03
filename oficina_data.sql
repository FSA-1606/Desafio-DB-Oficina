-- Inserir dados no banco

-- Inserindo Clientes genéricos
INSERT INTO Cliente (Nome, Endereco, Telefone, Email) VALUES
('Fernando Andrade', 'Rua Alfa, 100', '11911112222', 'fernando@exemplo.com'), -- id 1
('Empresa XYZ Ltda', 'Av. Beta, 200', '1133334444', 'contato@xyz.com'),     -- id 2
('Mariana Costa', 'Rua Gama, 300', '11955556666', 'mariana@gigamail.com');      -- id 3

-- Inserindo especializações
INSERT INTO Cliente_PF (idCliente, CPF, Data_Nascimento) VALUES
(1, '12345678901', '1990-05-15'),
(3, '98765432109', '1985-11-20');
INSERT INTO Cliente_PJ (idCliente, CNPJ, Razao_Social, Nome_Fantasia) VALUES
(2, '12345678000199', 'Empresa de Transportes XYZ Ltda', 'XYZ Log');

-- Inserindo Mecânicos, Peças e Serviços
INSERT INTO Mecanico (Nome, Dados, Especialidade) VALUES
('Carlos Silva', 'MEC-01', 'Motor'),
('Beatriz Lima', 'MEC-02', 'Elétrica');
INSERT INTO Pecas (Nome, Preco) VALUES
('Óleo Motor 1L', 55.00), ('Filtro de Ar', 40.00);
INSERT INTO Servico (Descricao, Preco_Referencia) VALUES
('Troca de Óleo', 100.00), ('Revisão Elétrica', 150.00);

-- Inserindo Veículos
INSERT INTO Veiculo (Modelo, Marca, Placa, Cor, idCliente) VALUES
('Corolla', 'Toyota', 'XYZ-1234', 'Prata', 1),
('Strada', 'Fiat', 'ABC-5678', 'Branco', 2),
('Onix', 'Chevrolet', 'DEF-9012', 'Vermelho', 3);

-- Inserindo Ordens de Serviço (sem valor total ainda)
INSERT INTO Ordem_de_Servico (Data_Emissao, Status, Veiculo_idVeiculo) VALUES
('2025-10-01', 'Em Andamento', 1), -- OS 1
('2025-10-02', 'Concluído', 2),    -- OS 2
('2025-10-03', 'Aguardando', 1);   -- OS 3

-- Associando Mecânicos às Ordens de Serviço
INSERT INTO OS_Mecanico (Ordem_de_Servico_id_OS, Mecanico_idMecanico) VALUES
(1, 1), (2, 2), (2, 1);

-- Associando Serviços e Peças às Ordens de Serviço
-- OS 1: Troca de óleo
INSERT INTO OS_Servico (Valor, Ordem_de_Servico_id_OS, Servico_idServico) VALUES (100.00, 1, 1);
INSERT INTO Ordem_Servicos_Pecas (Ordem_de_Servico_id_OS, Pecas_idPecas, Quantidade) VALUES (1, 1, 4); -- 4 litros de óleo

-- OS 2: Revisão elétrica e troca do filtro de ar
INSERT INTO OS_Servico (Valor, Ordem_de_Servico_id_OS, Servico_idServico) VALUES (150.00, 2, 2);
INSERT INTO Ordem_Servicos_Pecas (Ordem_de_Servico_id_OS, Pecas_idPecas, Quantidade) VALUES (2, 2, 1);

-- Atualizando o Valor_Total na Ordem de Serviço (simulando a lógica da aplicação)
UPDATE Ordem_de_Servico SET Valor_Total = (100.00 + (55.00 * 4)), Data_Conclusao = '2025-10-02', Status = 'Concluído' WHERE id_OS = 1;
UPDATE Ordem_de_Servico SET Valor_Total = (150.00 + 40.00), Data_Conclusao = '2025-10-02' WHERE id_OS = 2;