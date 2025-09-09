CREATE TABLE banco (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    codigo VARCHAR(10) NOT NULL UNIQUE
);

CREATE TABLE clientes (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    documento VARCHAR(20) NOT NULL UNIQUE, -- CPF ou CNPJ
    endereco VARCHAR(255),
    telefone VARCHAR(20),
    datanascimento DATE
);

CREATE TABLE conta (
    id SERIAL PRIMARY KEY,
    agencia VARCHAR(10) NOT NULL,
    numero VARCHAR(20) NOT NULL,
    saldo DECIMAL(15, 2) DEFAULT 0.00,
    idBanco INT NOT NULL,
    idClientes INT NOT NULL,
    tipoConta VARCHAR(20) NOT NULL, -- 'corrente', 'poupanca', 'salario'
    CONSTRAINT fk_banco FOREIGN KEY (idBanco) REFERENCES banco(id),
    CONSTRAINT fk_clientes FOREIGN KEY (idClientes) REFERENCES clientes(id),
    CONSTRAINT chk_tipoConta CHECK (tipoConta IN ('corrente', 'poupanca', 'salario'))
);

CREATE TABLE parametro_sistema (
    chave VARCHAR(50) PRIMARY KEY,
    valor VARCHAR(255) NOT NULL
);

INSERT INTO banco (nome, codigo) VALUES
('Banco Unipar', '101'),
('Banco Digital Nacional', '202'),
('Creditadora Central', '303'),
('Investe Mais Banco', '404'),
('Banco da Praça', '505'),
('Neo Financeira', '606'),
('Banco Progresso', '707'),
('Financeira Futuro', '808'),
('Banco Confiança', '909'),
('União de Bancos Brasileiros', '001');

INSERT INTO clientes (nome, documento, endereco, telefone, datanascimento) VALUES
('Ana Clara Souza', '111.222.333-44', 'Rua das Flores, 123', '(45) 99988-7766', '1990-05-15'),
('Bruno Costa', '222.333.444-55', 'Avenida Central, 456', '(11) 98877-6655', '1985-11-20'),
('Carlos Eduardo Lima', '333.444.555-66', 'Praça da Matriz, 789', '(21) 97766-5544', '1992-01-30'),
('Daniela Martins', '444.555.666-77', 'Rua dos Pinheiros, 101', '(44) 96655-4433', '1998-07-22'),
('Eduardo Pereira', '555.666.777-88', 'Avenida Brasil, 202', '(51) 95544-3322', '1978-03-10'),
('Fernanda Gomes', '666.777.888-99', 'Rua XV de Novembro, 303', '(31) 94433-2211', '2000-12-05'),
('Gustavo Ribeiro', '777.888.999-00', 'Alameda dos Anjos, 404', '(85) 93322-1100', '1989-09-18'),
('Helena Azevedo', '888.999.000-11', 'Travessa da Sé, 505', '(92) 92211-0099', '1995-02-25'),
('Igor Santos', '999.000.111-22', 'Rua da Consolação, 606', '(71) 91100-9988', '1982-08-01'),
('Juliana Oliveira', '000.111.222-33', 'Avenida Paulista, 707', '(61) 90099-8877', '1999-06-12');

INSERT INTO conta (idBanco, idClientes, agencia, numero, saldo, tipoConta) VALUES
(1, 1, '0001', '12345-6', 1500.75, 'corrente'),

INSERT INTO parametro_sistema (chave, valor) VALUES ('taxa_ted', '0.05');
SELECT
    c.nome AS nome_cliente,
    cta.agencia,
    cta.numero,
    cta.tipoConta,
    cta.saldo,
    b.nome AS nome_banco
FROM
    conta cta
JOIN
    clientes c ON cta.idClientes = c.id
JOIN
    banco b ON cta.idBanco = b.id;

SELECT
    tipoConta,
    COUNT(id) AS quantidade
FROM
    conta
GROUP BY
    tipoConta;

(2, 2, '0002', '54321-0', 8500.00, 'poupanca'),
(1, 3, '0001', '98765-4', 0.00, 'salario'),
(3, 4, '1020', '34567-8', 12350.50, 'corrente'),
(5, 5, '3001', '11223-3', 750.25, 'poupanca'),
(1, 1, '0001', '12346-7', 25000.00, 'poupanca'),
(7, 6, '5010', '44556-6', 3200.00, 'corrente'),
(8, 7, '6030', '77889-9', 980.90, 'salario'),
(10, 8, '0001', '88990-0', 18000.40, 'poupanca'),
(10, 9, '0001', '11100-2', 50.00, 'corrente');

SELECT
    c.nome AS nome_cliente,
    cta.agencia,
    cta.numero,
    cta.tipoConta,
    cta.saldo,
    b.nome AS nome_banco
FROM
    conta cta
JOIN
    clientes c ON cta.idClientes = c.id
JOIN
    banco b ON cta.idBanco = b.id;
SELECT
    tipoConta,
    COUNT(id) AS quantidade
FROM
    conta
GROUP BY
    tipoConta;

	CREATE INDEX idx_clientes_documento ON clientes(documento);
CREATE INDEX idx_conta_idBanco ON conta(idBanco);
CREATE INDEX idx_conta_idClientes ON conta(idClientes);

