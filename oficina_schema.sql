-- =====================================================
-- SISTEMA DE OFICINA MECÂNICA - SCHEMA COMPLETO
-- =====================================================
-- Arquivo: oficina_schema.sql
-- Descrição: Sistema completo de gestão para oficina mecânica
-- Autor: Desenvolvido para o desafio de projeto
-- Data: 2024
-- =====================================================

-- Criar banco de dados
CREATE DATABASE IF NOT EXISTS oficina_mecanica;
USE oficina_mecanica;

-- =====================================================
-- TABELAS PRINCIPAIS
-- =====================================================

-- Tabela de Clientes
CREATE TABLE cliente (
    idCliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) UNIQUE,
    cnpj CHAR(14) UNIQUE,
    telefone VARCHAR(15),
    email VARCHAR(100),
    endereco VARCHAR(255),
    dataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    tipoCliente ENUM('PF', 'PJ') NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_cliente_documento CHECK (
        (cpf IS NOT NULL AND cnpj IS NULL AND tipoCliente = 'PF') OR 
        (cpf IS NULL AND cnpj IS NOT NULL AND tipoCliente = 'PJ')
    )
);

-- Tabela de Veículos
CREATE TABLE veiculo (
    idVeiculo INT AUTO_INCREMENT PRIMARY KEY,
    idCliente INT NOT NULL,
    marca VARCHAR(50) NOT NULL,
    modelo VARCHAR(100) NOT NULL,
    ano INT NOT NULL,
    placa VARCHAR(8) UNIQUE NOT NULL,
    chassi VARCHAR(17) UNIQUE,
    cor VARCHAR(30),
    combustivel ENUM('Gasolina', 'Álcool', 'Diesel', 'Flex', 'Elétrico', 'Híbrido') NOT NULL,
    quilometragem INT DEFAULT 0,
    dataCadastro TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_veiculo_cliente FOREIGN KEY (idCliente) REFERENCES cliente(idCliente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_ano_veiculo CHECK (ano >= 1900 AND ano <= YEAR(CURDATE()) + 1),
    CONSTRAINT chk_quilometragem CHECK (quilometragem >= 0)
);

-- Tabela de Mecânicos
CREATE TABLE mecanico (
    idMecanico INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) UNIQUE NOT NULL,
    especialidade VARCHAR(100),
    salario DECIMAL(10,2),
    telefone VARCHAR(15),
    email VARCHAR(100),
    endereco VARCHAR(255),
    dataAdmissao DATE NOT NULL,
    ativo BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_salario_mecanico CHECK (salario > 0)
);

-- Tabela de Serviços
CREATE TABLE servico (
    idServico INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(255) NOT NULL,
    categoria ENUM('Manutenção Preventiva', 'Manutenção Corretiva', 'Elétrica', 'Mecânica', 'Funilaria', 'Pintura') NOT NULL,
    precoBase DECIMAL(10,2) NOT NULL,
    tempoEstimado INT COMMENT 'Tempo em minutos',
    garantia INT DEFAULT 90 COMMENT 'Garantia em dias',
    ativo BOOLEAN DEFAULT TRUE,
    CONSTRAINT chk_preco_servico CHECK (precoBase > 0),
    CONSTRAINT chk_tempo_estimado CHECK (tempoEstimado > 0)
);

-- Tabela de Peças
CREATE TABLE peca (
    idPeca INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    marca VARCHAR(50),
    codigo VARCHAR(50) UNIQUE,
    categoria VARCHAR(50),
    precoCompra DECIMAL(10,2) NOT NULL,
    precoVenda DECIMAL(10,2) NOT NULL,
    estoque INT DEFAULT 0,
    estoqueMinimo INT DEFAULT 1,
    unidadeMedida VARCHAR(20) DEFAULT 'UN',
    localizacao VARCHAR(50),
    CONSTRAINT chk_preco_compra CHECK (precoCompra > 0),
    CONSTRAINT chk_preco_venda CHECK (precoVenda > precoCompra),
    CONSTRAINT chk_estoque CHECK (estoque >= 0),
    CONSTRAINT chk_estoque_minimo CHECK (estoqueMinimo >= 0)
);

-- Tabela de Fornecedores
CREATE TABLE fornecedor (
    idFornecedor INT AUTO_INCREMENT PRIMARY KEY,
    razaoSocial VARCHAR(150) NOT NULL,
    nomeFantasia VARCHAR(100),
    cnpj CHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100),
    endereco VARCHAR(255),
    contato VARCHAR(100),
    ativo BOOLEAN DEFAULT TRUE
);

-- Tabela de Ordens de Serviço
CREATE TABLE ordem_servico (
    idOrdemServico INT AUTO_INCREMENT PRIMARY KEY,
    numero VARCHAR(20) UNIQUE NOT NULL,
    idCliente INT NOT NULL,
    idVeiculo INT NOT NULL,
    idMecanico INT,
    dataAbertura TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    dataFechamento TIMESTAMP NULL,
    status ENUM('Aberta', 'Em Andamento', 'Aguardando Peças', 'Concluída', 'Cancelada') DEFAULT 'Aberta',
    descricaoProblema TEXT,
    observacoes TEXT,
    quilometragemEntrada INT,
    valorTotal DECIMAL(10,2) DEFAULT 0,
    desconto DECIMAL(10,2) DEFAULT 0,
    CONSTRAINT fk_os_cliente FOREIGN KEY (idCliente) REFERENCES cliente(idCliente)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_os_veiculo FOREIGN KEY (idVeiculo) REFERENCES veiculo(idVeiculo)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_os_mecanico FOREIGN KEY (idMecanico) REFERENCES mecanico(idMecanico)
        ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT chk_quilometragem_entrada CHECK (quilometragemEntrada >= 0),
    CONSTRAINT chk_valor_total CHECK (valorTotal >= 0),
    CONSTRAINT chk_desconto CHECK (desconto >= 0 AND desconto <= valorTotal)
);

-- =====================================================
-- TABELAS DE RELACIONAMENTO
-- =====================================================

-- Relação Ordem de Serviço x Serviços
CREATE TABLE os_servico (
    idOrdemServico INT,
    idServico INT,
    idMecanico INT,
    quantidade INT DEFAULT 1,
    precoUnitario DECIMAL(10,2),
    desconto DECIMAL(10,2) DEFAULT 0,
    dataInicio TIMESTAMP NULL,
    dataConclusao TIMESTAMP NULL,
    observacoes TEXT,
    PRIMARY KEY (idOrdemServico, idServico),
    CONSTRAINT fk_os_servico_os FOREIGN KEY (idOrdemServico) REFERENCES ordem_servico(idOrdemServico)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_os_servico_servico FOREIGN KEY (idServico) REFERENCES servico(idServico)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_os_servico_mecanico FOREIGN KEY (idMecanico) REFERENCES mecanico(idMecanico)
        ON UPDATE CASCADE ON DELETE SET NULL,
    CONSTRAINT chk_quantidade_servico CHECK (quantidade > 0),
    CONSTRAINT chk_preco_unitario_servico CHECK (precoUnitario > 0),
    CONSTRAINT chk_desconto_servico CHECK (desconto >= 0)
);

-- Relação Ordem de Serviço x Peças
CREATE TABLE os_peca (
    idOrdemServico INT,
    idPeca INT,
    quantidade INT NOT NULL,
    precoUnitario DECIMAL(10,2) NOT NULL,
    desconto DECIMAL(10,2) DEFAULT 0,
    PRIMARY KEY (idOrdemServico, idPeca),
    CONSTRAINT fk_os_peca_os FOREIGN KEY (idOrdemServico) REFERENCES ordem_servico(idOrdemServico)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_os_peca_peca FOREIGN KEY (idPeca) REFERENCES peca(idPeca)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_quantidade_peca CHECK (quantidade > 0),
    CONSTRAINT chk_preco_unitario_peca CHECK (precoUnitario > 0),
    CONSTRAINT chk_desconto_peca CHECK (desconto >= 0)
);

-- Relação Fornecedor x Peças
CREATE TABLE fornecedor_peca (
    idFornecedor INT,
    idPeca INT,
    precoFornecimento DECIMAL(10,2) NOT NULL,
    prazoEntrega INT DEFAULT 7 COMMENT 'Prazo em dias',
    principal BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (idFornecedor, idPeca),
    CONSTRAINT fk_fornecedor_peca_fornecedor FOREIGN KEY (idFornecedor) REFERENCES fornecedor(idFornecedor)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_fornecedor_peca_peca FOREIGN KEY (idPeca) REFERENCES peca(idPeca)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_preco_fornecimento CHECK (precoFornecimento > 0),
    CONSTRAINT chk_prazo_entrega CHECK (prazoEntrega > 0)
);

-- Tabela de Revisões Periódicas
CREATE TABLE revisao (
    idRevisao INT AUTO_INCREMENT PRIMARY KEY,
    idVeiculo INT NOT NULL,
    tipo ENUM('10.000km', '20.000km', '30.000km', '40.000km', '50.000km', 'Anual') NOT NULL,
    dataRevisao DATE NOT NULL,
    quilometragem INT NOT NULL,
    proximaRevisao DATE,
    proximaQuilometragem INT,
    observacoes TEXT,
    CONSTRAINT fk_revisao_veiculo FOREIGN KEY (idVeiculo) REFERENCES veiculo(idVeiculo)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT chk_quilometragem_revisao CHECK (quilometragem > 0),
    CONSTRAINT chk_proxima_quilometragem CHECK (proximaQuilometragem > quilometragem)
);

-- =====================================================
-- INSERÇÃO DE DADOS PARA TESTE
-- =====================================================

-- Inserir Clientes
INSERT INTO cliente (nome, cpf, telefone, email, endereco, tipoCliente) VALUES 
('João Silva Santos', '12345678901', '11999887766', 'joao@email.com', 'Rua das Flores, 123', 'PF'),
('Maria Oliveira Costa', '98765432101', '11888776655', 'maria@email.com', 'Av. Principal, 456', 'PF'),
('Pedro Souza Lima', '11122233344', '11777665544', 'pedro@email.com', 'Rua do Comércio, 789', 'PF'),
('Carlos Eduardo Silva', '55566677788', '11666554433', 'carlos@email.com', 'Av. Central, 321', 'PF');

INSERT INTO cliente (nome, cnpj, telefone, email, endereco, tipoCliente) VALUES 
('Transportadora ABC Ltda', '12345678000195', '11555443322', 'contato@abc.com', 'Av. Empresarial, 1000', 'PJ'),
('Logística Express EIRELI', '98765432000123', '11444332211', 'logistica@express.com', 'Rua Industrial, 500', 'PJ');

-- Inserir Veículos
INSERT INTO veiculo (idCliente, marca, modelo, ano, placa, chassi, cor, combustivel, quilometragem) VALUES 
(1, 'Volkswagen', 'Gol 1.6', 2018, 'ABC1234', '1VWBH7AJ8DC123456', 'Prata', 'Flex', 45000),
(1, 'Honda', 'Civic 2.0', 2020, 'DEF5678', '2HGFB2F58LH654321', 'Preto', 'Gasolina', 25000),
(2, 'Toyota', 'Corolla 2.0', 2019, 'GHI9012', '5TFBY5F18LX987654', 'Branco', 'Flex', 35000),
(3, 'Chevrolet', 'Onix 1.0', 2017, 'JKL3456', '1G1JC5SH8H4123789', 'Azul', 'Flex', 60000),
(4, 'Ford', 'Ka 1.0', 2016, 'MNO7890', '3FADP4AJ8GM456123', 'Vermelho', 'Flex', 80000),
(5, 'Mercedes-Benz', 'Sprinter 2.2', 2019, 'PQR1234', 'WDB9066331N789456', 'Branco', 'Diesel', 120000),
(6, 'Iveco', 'Daily 3.0', 2018, 'STU5678', '93ZZE49R5JZ123456', 'Azul', 'Diesel', 150000);

-- Inserir Mecânicos
INSERT INTO mecanico (nome, cpf, especialidade, salario, telefone, email, dataAdmissao) VALUES 
('José Carlos Silva', '12312312301', 'Motor e Transmissão', 3500.00, '11999123456', 'jose@oficina.com', '2020-01-15'),
('Antonio Ferreira', '45645645601', 'Sistema Elétrico', 3200.00, '11888123456', 'antonio@oficina.com', '2019-06-10'),
('Roberto Santos', '78978978901', 'Suspensão e Freios', 3800.00, '11777123456', 'roberto@oficina.com', '2021-03-20'),
('Paulo Henrique', '32132132101', 'Ar Condicionado', 2800.00, '11666123456', 'paulo@oficina.com', '2022-08-05'),
('Marcos Oliveira', '65465465401', 'Injeção Eletrônica', 4200.00, '11555123456', 'marcos@oficina.com', '2018-11-30');

-- Inserir Serviços
INSERT INTO servico (descricao, categoria, precoBase, tempoEstimado, garantia) VALUES 
('Troca de Óleo e Filtros', 'Manutenção Preventiva', 80.00, 30, 90),
('Alinhamento e Balanceamento', 'Manutenção Preventiva', 120.00, 60, 30),
('Revisão de Freios', 'Manutenção Preventiva', 150.00, 90, 90),
('Troca de Pastilhas de Freio', 'Manutenção Corretiva', 200.00, 120, 90),
('Diagnóstico de Injeção Eletrônica', 'Elétrica', 100.00, 60, 30),
('Reparo do Sistema de Ar Condicionado', 'Mecânica', 300.00, 180, 180),
('Troca de Bateria', 'Elétrica', 50.00, 15, 365),
('Reparo de Motor', 'Mecânica', 1500.00, 480, 180),
('Troca de Embreagem', 'Mecânica', 800.00, 360, 180),
('Reparo de Suspensão', 'Mecânica', 400.00, 240, 90);

-- Inserir Peças
INSERT INTO peca (nome, marca, codigo, categoria, precoCompra, precoVenda, estoque, estoqueMinimo, localizacao) VALUES 
('Óleo Motor 5W30', 'Mobil', 'OLE001', 'Lubrificantes', 35.00, 55.00, 50, 10, 'Estante A1'),
('Filtro de Óleo', 'Mann', 'FIL001', 'Filtros', 15.00, 25.00, 30, 5, 'Estante A2'),
('Pastilha de Freio Dianteira', 'Bosch', 'PAD001', 'Freios', 80.00, 120.00, 20, 4, 'Estante B1'),
('Pastilha de Freio Traseira', 'Bosch', 'PAD002', 'Freios', 70.00, 110.00, 15, 4, 'Estante B1'),
('Bateria 60Ah', 'Moura', 'BAT001', 'Elétrica', 180.00, 280.00, 8, 2, 'Estante C1'),
('Vela de Ignição', 'NGK', 'VEL001', 'Motor', 25.00, 40.00, 40, 8, 'Estante D1'),
('Correia Dentada', 'Gates', 'COR001', 'Motor', 45.00, 70.00, 12, 3, 'Estante D2'),
('Disco de Freio', 'TRW', 'DIS001', 'Freios', 120.00, 180.00, 10, 2, 'Estante B2'),
('Amortecedor Dianteiro', 'Monroe', 'AMO001', 'Suspensão', 200.00, 300.00, 6, 2, 'Estante E1'),
('Kit Embreagem', 'Sachs', 'EMB001', 'Transmissão', 400.00, 600.00, 4, 1, 'Estante F1');

-- Inserir Fornecedores
INSERT INTO fornecedor (razaoSocial, nomeFantasia, cnpj, telefone, email, endereco, contato) VALUES 
('Distribuidora de Peças Brasil Ltda', 'Auto Peças BR', '11222333000144', '11999001122', 'vendas@autopecasbr.com', 'Av. Industrial, 1500', 'Carlos Vendas'),
('Importadora de Componentes S.A.', 'Import Auto', '22333444000155', '11888001122', 'comercial@importauto.com', 'Rua do Porto, 800', 'Ana Comercial'),
('Fornecedor Nacional de Autopeças', 'Nacional Auto', '33444555000166', '11777001122', 'pedidos@nacionalauto.com', 'Av. Nacional, 2000', 'Pedro Compras'),
('Distribuidora Regional Ltda', 'Regional Peças', '44555666000177', '11666001122', 'atendimento@regional.com', 'Rua Regional, 300', 'Maria Atendimento');

-- Inserir Ordens de Serviço
INSERT INTO ordem_servico (numero, idCliente, idVeiculo, idMecanico, descricaoProblema, quilometragemEntrada, status) VALUES 
('OS001/2024', 1, 1, 1, 'Veículo fazendo ruído no motor e consumindo muito óleo', 45000, 'Em Andamento'),
('OS002/2024', 2, 3, 2, 'Ar condicionado não está gelando adequadamente', 35000, 'Aberta'),
('OS003/2024', 3, 4, 3, 'Freios fazendo ruído e pedal ficando baixo', 60000, 'Aguardando Peças'),
('OS004/2024', 1, 2, 4, 'Revisão dos 25.000km conforme manual', 25000, 'Concluída'),
('OS005/2024', 4, 5, 5, 'Carro falhando na aceleração e com marcha lenta irregular', 80000, 'Em Andamento'),
('OS006/2024', 5, 6, 1, 'Manutenção preventiva da frota - Sprinter', 120000, 'Concluída'),
('OS007/2024', 6, 7, 2, 'Reparo no sistema elétrico - Daily', 150000, 'Aberta');

-- Relacionar Serviços com Ordens de Serviço
INSERT INTO os_servico (idOrdemServico, idServico, idMecanico, quantidade, precoUnitario, dataInicio, dataConclusao) VALUES 
(1, 1, 1, 1, 80.00, '2024-08-20 08:00:00', '2024-08-20 08:30:00'),
(1, 8, 1, 1, 1500.00, '2024-08-20 09:00:00', NULL),
(2, 6, 2, 1, 300.00, NULL, NULL),
(3, 3, 3, 1, 150.00, '2024-08-18 10:00:00', NULL),
(3, 4, 3, 1, 200.00, NULL, NULL),
(4, 1, 4, 1, 80.00, '2024-08-15 09:00:00', '2024-08-15 09:30:00'),
(4, 2, 4, 1, 120.00, '2024-08-15 10:00:00', '2024-08-15 11:00:00'),
(5, 5, 5, 1, 100.00, '2024-08-22 14:00:00', NULL),
(6, 1, 1, 1, 80.00, '2024-08-10 08:00:00', '2024-08-10 08:30:00'),
(7, 5, 2, 1, 100.00, NULL, NULL);

-- Relacionar Peças com Ordens de Serviço
INSERT INTO os_peca (idOrdemServico, idPeca, quantidade, precoUnitario) VALUES 
(1, 1, 5, 55.00),  -- Óleo motor
(1, 2, 1, 25.00),  -- Filtro de óleo
(3, 3, 1, 120.00), -- Pastilha dianteira
(3, 4, 1, 110.00), -- Pastilha traseira
(4, 1, 4, 55.00),  -- Óleo motor
(4, 2, 1, 25.00),  -- Filtro de óleo
(4, 6, 4, 40.00),  -- Velas de ignição
(5, 6, 4, 40.00),  -- Velas de ignição
(6, 1, 8, 55.00),  -- Óleo motor (veículo grande)
(6, 2, 1, 25.00);  -- Filtro de óleo

-- Relacionar Fornecedores com Peças
INSERT INTO fornecedor_peca (idFornecedor, idPeca, precoFornecimento, prazoEntrega, principal) VALUES 
(1, 1, 32.00, 3, TRUE),   -- Óleo Mobil
(1, 2, 12.00, 3, TRUE),   -- Filtro Mann
(2, 3, 75.00, 7, TRUE),   -- Pastilha Bosch
(2, 4, 65.00, 7, TRUE),   -- Pastilha Bosch
(3, 5, 170.00, 5, TRUE),  -- Bateria Moura
(1, 6, 22.00, 2, TRUE),   -- Vela NGK
(2, 7, 40.00, 10, TRUE),  -- Correia Gates
(3, 8, 115.00, 8, TRUE),  -- Disco TRW
(4, 9, 190.00, 15, TRUE), -- Amortecedor Monroe
(4, 10, 380.00, 20, TRUE); -- Kit Embreagem

-- Inserir Revisões
INSERT INTO revisao (idVeiculo, tipo, dataRevisao, quilometragem, proximaRevisao, proximaQuilometragem) VALUES 
(2, '20.000km', '2024-08-15', 25000, '2024-12-15', 30000),
(3, '30.000km', '2024-07-10', 35000, '2024-11-10', 40000),
(1, '40.000km', '2024-06-20', 45000, '2024-10-20', 50000);

-- Atualizar valores totais das ordens de serviço
UPDATE ordem_servico SET valorTotal = 1905.00, dataFechamento = '2024-08-20 17:30:00', status = 'Concluída' WHERE idOrdemServico = 1;
UPDATE ordem_servico SET valorTotal = 300.00 WHERE idOrdemServico = 2;
UPDATE ordem_servico SET valorTotal = 580.00 WHERE idOrdemServico = 3;
UPDATE ordem_servico SET valorTotal = 540.00, dataFechamento = '2024-08-15 16:00:00' WHERE idOrdemServico = 4;
UPDATE ordem_servico SET valorTotal = 260.00 WHERE idOrdemServico = 5;
UPDATE ordem_servico SET valorTotal = 545.00, dataFechamento = '2024-08-10 12:00:00' WHERE idOrdemServico = 6;
UPDATE ordem_servico SET valorTotal = 100.00 WHERE idOrdemServico = 7;

-- =====================================================
-- ÍNDICES PARA PERFORMANCE
-- =====================================================

CREATE INDEX idx_cliente_cpf ON cliente(cpf);
CREATE INDEX idx_cliente_cnpj ON cliente(cnpj);
CREATE INDEX idx_veiculo_placa ON veiculo(placa);
CREATE INDEX idx_os_numero ON ordem_servico(numero);
CREATE INDEX idx_os_status ON ordem_servico(status);
CREATE INDEX idx_os_data_abertura ON ordem_servico(dataAbertura);
CREATE INDEX idx_peca_codigo ON peca(codigo);
CREATE INDEX idx_peca_categoria ON peca(categoria);
CREATE INDEX idx_servico_categoria ON servico(categoria);

-- =====================================================
-- VIEWS ÚTEIS
-- =====================================================

-- View para ordens de serviço completas
CREATE VIEW vw_os_completa AS
SELECT 
    os.idOrdemServico,
    os.numero,
    c.nome as nomeCliente,
    CONCAT(v.marca, ' ', v.modelo, ' - ', v.placa) as veiculo,
    m.nome as nomeMecanico,
    os.status,
    os.dataAbertura,
    os.valorTotal
FROM ordem_servico os
JOIN cliente c ON os.idCliente = c.idCliente
JOIN veiculo v ON os.idVeiculo = v.idVeiculo
LEFT JOIN mecanico m ON os.idMecanico = m.idMecanico;

-- View para peças em estoque baixo
CREATE VIEW vw_estoque_baixo AS
SELECT 
    idPeca,
    nome,
    marca,
    categoria,
    estoque,
    estoqueMinimo,
    (estoqueMinimo - estoque) as quantidadeComprar,
    precoCompra,
    (estoqueMinimo - estoque) * precoCompra as valorCompra
FROM peca 
WHERE estoque <= estoqueMinimo;

COMMIT;