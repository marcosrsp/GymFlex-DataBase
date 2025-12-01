-- Script de Criação das Tabelas (DDL) - Projeto GymFlex

-- 1. Tabelas Independentes (Sem Chaves Estrangeiras)
CREATE TABLE Grupo_Muscular (
    ID_Grupo INT PRIMARY KEY AUTO_INCREMENT,
    Nome_Grupo VARCHAR(50) NOT NULL
);

CREATE TABLE Plano (
    ID_Plano INT PRIMARY KEY AUTO_INCREMENT,
    Nome_Plano VARCHAR(50) NOT NULL,
    Preco DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Instrutor (
    ID_Instrutor INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL
);

CREATE TABLE Aluno (
    ID_Aluno INT PRIMARY KEY AUTO_INCREMENT,
    Nome VARCHAR(100) NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    Data_Nascimento DATE NOT NULL,
    Telefone VARCHAR(20),
    Email VARCHAR(100)
);

-- 2. Tabelas Dependentes (Com Chaves Estrangeiras)
CREATE TABLE Exercicio (
    ID_Exercicio INT PRIMARY KEY AUTO_INCREMENT,
    ID_Grupo_Muscular INT,
    Nome_Exercicio VARCHAR(100) NOT NULL,
    Link_Video_Demo VARCHAR(255),
    FOREIGN KEY (ID_Grupo_Muscular) REFERENCES Grupo_Muscular(ID_Grupo)
);

CREATE TABLE Matricula (
    ID_Matricula INT PRIMARY KEY AUTO_INCREMENT,
    ID_Aluno INT NOT NULL,
    ID_Plano INT NOT NULL,
    Data_Inicio DATE NOT NULL,
    Data_Vencimento DATE NOT NULL,
    Status_Matricula VARCHAR(20) DEFAULT 'Ativo',
    FOREIGN KEY (ID_Aluno) REFERENCES Aluno(ID_Aluno),
    FOREIGN KEY (ID_Plano) REFERENCES Plano(ID_Plano)
);

CREATE TABLE Acesso (
    ID_Acesso INT PRIMARY KEY AUTO_INCREMENT,
    ID_Aluno INT NOT NULL,
    Data_Hora_Acesso DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (ID_Aluno) REFERENCES Aluno(ID_Aluno)
);

CREATE TABLE Ficha_Treino (
    ID_Ficha INT PRIMARY KEY AUTO_INCREMENT,
    ID_Aluno INT NOT NULL,
    ID_Instrutor INT NOT NULL,
    Nome_Ficha VARCHAR(50) NOT NULL,
    Data_Criacao DATE NOT NULL,
    Observacoes TEXT,
    FOREIGN KEY (ID_Aluno) REFERENCES Aluno(ID_Aluno),
    FOREIGN KEY (ID_Instrutor) REFERENCES Instrutor(ID_Instrutor)
);

CREATE TABLE Itens_Treino (
    ID_Item_Treino INT PRIMARY KEY AUTO_INCREMENT,
    ID_Ficha INT NOT NULL,
    ID_Exercicio INT NOT NULL,
    Series INT NOT NULL,
    Repeticoes VARCHAR(20) NOT NULL,
    Carga_Inicial DECIMAL(5, 2),
    Ordem INT,
    FOREIGN KEY (ID_Ficha) REFERENCES Ficha_Treino(ID_Ficha),
    FOREIGN KEY (ID_Exercicio) REFERENCES Exercicio(ID_Exercicio)
);