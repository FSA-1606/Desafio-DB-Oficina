
-- Criar banco e tabelas 

CREATE DATABASE IF NOT EXISTS oficina;
USE oficina;

-- Tabela genérica de Cliente
CREATE TABLE Cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    Endereco VARCHAR(45),
    Telefone VARCHAR(15),
    Email VARCHAR(45)
);

-- Especialização para Cliente Pessoa Física
CREATE TABLE Cliente_PF (
    idCliente INT PRIMARY KEY,
    CPF VARCHAR(14) NOT NULL UNIQUE,
    Data_Nascimento DATE,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Especialização para Cliente Pessoa Jurídica
CREATE TABLE Cliente_PJ (
    idCliente INT PRIMARY KEY,
    CNPJ VARCHAR(14) NOT NULL UNIQUE,
    Razao_Social VARCHAR(45),
    Nome_Fantasia VARCHAR(45),
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela de Veículo
CREATE TABLE Veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    Modelo VARCHAR(45),
    Marca VARCHAR(45),
    Placa VARCHAR(45) NOT NULL UNIQUE,
    Cor VARCHAR(45),
    idCliente INT,
    FOREIGN KEY (idCliente) REFERENCES Cliente(idCliente)
);

-- Tabela de Ordem de Serviço
CREATE TABLE Ordem_de_Servico (
    id_OS INT AUTO_INCREMENT PRIMARY KEY,
    Data_Emissao DATE NOT NULL,
    Data_Conclusao DATE,
    Valor_Total DECIMAL(10,2),
    Status VARCHAR(45),
    Veiculo_idVeiculo INT NOT NULL,
    FOREIGN KEY (Veiculo_idVeiculo) REFERENCES Veiculo(idVeiculo)
);

-- Tabela de Mecânico
CREATE TABLE Mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    Dados VARCHAR(45), -- Endereço ou Código do Mecânico
    Especialidade VARCHAR(45)
);

-- Tabela de Peças (Catálogo)
CREATE TABLE Pecas (
    idPecas INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(45) NOT NULL,
    Preco DECIMAL(10,2) NOT NULL
);

-- Tabela de Serviços (Catálogo)
CREATE TABLE Servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(45) NOT NULL,
    Preco_Referencia DECIMAL(10,2) NOT NULL
);

-- Tabela associativa OS <-> Mecanico
CREATE TABLE OS_Mecanico (
    idOS_Mecanico INT AUTO_INCREMENT PRIMARY KEY,
    Ordem_de_Servico_id_OS INT,
    Mecanico_idMecanico INT,
    FOREIGN KEY (Ordem_de_Servico_id_OS) REFERENCES Ordem_de_Servico(id_OS),
    FOREIGN KEY (Mecanico_idMecanico) REFERENCES Mecanico(idMecanico)
);

-- Tabela associativa OS <-> Peças
CREATE TABLE Ordem_Servicos_Pecas (
    Ordem_de_Servico_id_OS INT,
    Pecas_idPecas INT,
    Quantidade INT NOT NULL DEFAULT 1,
    PRIMARY KEY (Ordem_de_Servico_id_OS, Pecas_idPecas),
    FOREIGN KEY (Ordem_de_Servico_id_OS) REFERENCES Ordem_de_Servico(id_OS),
    FOREIGN KEY (Pecas_idPecas) REFERENCES Pecas(idPecas)
);

-- Tabela associativa OS <-> Serviço
CREATE TABLE OS_Servico (
    idOS_Servicos INT AUTO_INCREMENT PRIMARY KEY,
    Valor DECIMAL(10,2), -- Valor do serviço na OS específica
    Ordem_de_Servico_id_OS INT,
    Servico_idServico INT,
    FOREIGN KEY (Ordem_de_Servico_id_OS) REFERENCES Ordem_de_Servico(id_OS),
    FOREIGN KEY (Servico_idServico) REFERENCES Servico(idServico)
);