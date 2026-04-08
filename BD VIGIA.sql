CREATE TABLE Cidadaos (
    id_cidadao SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100)
);

CREATE TABLE Motoristas (
    id_motorista SERIAL PRIMARY KEY,
	id_medico VARCHAR(20) UNIQUE NOT NULL,
    nome VARCHAR(100) NOT NULL,
    cnh VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(15)
);

CREATE TABLE Ambulancias (
    id_ambulancia VARCHAR(20) PRIMARY KEY, 
    placa VARCHAR(10) UNIQUE NOT NULL, 
    modelo VARCHAR(50),
    status_disponibilidade BOOLEAN DEFAULT true -- true = disponivel, false = indisponovel
);

CREATE TABLE Agendamentos (
    id_agendamento SERIAL PRIMARY KEY,
    id_cidadao INT REFERENCES Cidadaos(id_cidadao),
    data_hora_solicitada TIMESTAMP NOT NULL,
    endereco_origem VARCHAR(255) NOT NULL,
    endereco_destino VARCHAR(255) NOT NULL,
    nivel_prioridade INT DEFAULT 0, -- 0 = diario, 1 = comun, 2 = emergencial - mudança*
    status INT DEFAULT 0  -- 0 = pendente, 1 = atribuido,  2 = finalizado
);

CREATE TABLE Percursos (
    id_percurso SERIAL PRIMARY KEY,
    id_agendamento INT REFERENCES Agendamentos(id_agendamento),
    id_motorista INT REFERENCES Motoristas(id_motorista),
    id_ambulancia VARCHAR(20) REFERENCES Ambulancias(id_ambulancia),
    status INT DEFAULT 0, -- 0 = a iniciar, 1 = em andamento, 2 = concluido, 3 = cancelado 
    data_hora_inicio TIMESTAMP,
    data_hora_fim TIMESTAMP
);