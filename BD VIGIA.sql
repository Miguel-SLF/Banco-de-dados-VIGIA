CREATE TABLE Cidadaos (
    id_cidadao SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE Motoristas (
    id_motorista SERIAL PRIMARY KEY,
	id_motorista VARCHAR(20) UNIQUE NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cnh VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(15)
);

CREATE TABLE Ambulancias (
    id_ambulancia VARCHAR(20) PRIMARY KEY, 
    placa VARCHAR(10) UNIQUE NOT NULL, 
    modelo VARCHAR(50),
    status_disponibilidade BOOLEAN DEFAULT true
);

CREATE TABLE Atendentes_Hospital (
    id_atendente SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    usuario VARCHAR(50) UNIQUE NOT NULL,
    senha_hash VARCHAR(255) NOT NULL
);

CREATE TABLE Agendamentos (
    id_agendamento SERIAL PRIMARY KEY,
    id_cidadao INT REFERENCES Cidadaos(id_cidadao),
    data_hora_solicitada TIMESTAMP NOT NULL,
    data_hora_solicitada TIMESTAMP NOT NULL,
    endereco_origem VARCHAR(255) NOT NULL,
    endereco_destino VARCHAR(255) NOT NULL,
    
    prioridade_sugerida INT DEFAULT 0, 
    prioridade_confirmada INT, -- NULL até o atendente revisar e confirmar
    id_atendente_aprovador INT REFERENCES Atendentes_Hospital(id_atendente), 
    data_hora_aprovacao TIMESTAMP,

    
    id_motorista INT REFERENCES Motoristas(id_motorista),
    id_ambulancia VARCHAR(20) REFERENCES Ambulancias(id_ambulancia),
    data_hora_inicio TIMESTAMP,
    data_hora_fim TIMESTAMP,  
    
    status INT DEFAULT 0  -- 0 = pendente de aprovação, 1 = aprovado/fila, 2 = em andamento, 3 = finalizado, 4 = cancelado
);
