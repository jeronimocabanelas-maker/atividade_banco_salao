CREATE DATABASE Salaobeleza;


USE Salaobeleza;




CREATE TABLE Cliente (
    codigo_cliente INT PRIMARY KEY IDENTITY (1,1),
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(15),
    data_nascimento DATE,
    email VARCHAR(20)
);

CREATE TABLE servico (
    codigo_servico INT PRIMARY KEY IDENTITY (1,1),
    nome_servico VARCHAR(100) NOT NULL,
    descricao VARCHAR(100),
    valor FLOAT NOT NULL,
    duracao TIME NOT NULL
);

CREATE TABLE profissional (
    codigo_profissional INT PRIMARY KEY IDENTITY (1,1),
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(15), 
    especialidade VARCHAR(100),
    data_contratacao DATE
);

CREATE TABLE agendamento (
    numero_agendamento INT PRIMARY KEY IDENTITY (1,1),
    data DATE NOT NULL,
    hora TIME NOT NULL,
    status VARCHAR(20) NOT NULL,
    
    
    id_cliente INT NOT NULL,
    id_servico INT,
    id_profissional INT,
    
    FOREIGN KEY (id_cliente) REFERENCES Cliente(codigo_cliente),
    FOREIGN KEY (id_servico) REFERENCES servico(codigo_servico),
    FOREIGN KEY (id_profissional) REFERENCES profissional(codigo_profissional)
);




INSERT INTO Cliente (nome, cpf, telefone, data_nascimento, email) 
VALUES ('thalisson', '12345678901', '(68) 99999-1190', '2006-05-15', 'thalisson@email.com');

INSERT INTO servico (nome_servico, descricao, valor, duracao) 
VALUES ('Consulta Geral', 'Atendimento inicial para avaliação', 150.00, '00:30:00');

INSERT INTO profissional (nome, telefone, especialidade, data_contratacao) 
VALUES ('jeronimo', '(68) 98888-2222', 'Fisioterapia', '2022-10-09');


INSERT INTO agendamento (data, hora, status, id_cliente, id_servico, id_profissional) 
VALUES ('2026-07-01', '14:00:00', 'Confirmado', 1, 1, 1);




SELECT 
    Cliente.nome AS 'Nome do Cliente',
    Cliente.cpf AS 'CPF',
    * FROM Cliente;

SELECT 
    servico.nome_servico AS 'Serviço',
    servico.valor AS 'Preço',
    * FROM servico;

SELECT 
    profissional.nome AS 'Nome do Profissional',
    profissional.especialidade AS 'Especialidade',
    * FROM profissional;

SELECT 
    agendamento.numero_agendamento AS 'Nº Agendamento',
    agendamento.data AS 'Data',
    agendamento.hora AS 'Horário',
    agendamento.status AS 'Status',
    * FROM agendamento;