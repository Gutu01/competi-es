DROP DATABASE IF EXISTS senac;

CREATE DATABASE IF NOT EXISTS senac;

USE senac;

CREATE TABLE PARTICIPANTES_EVENTO(
	id_participantes_evento INTEGER auto_increment PRIMARY KEY,
    nome VARCHAR(100) NOT NULL CHECK (TRIM(nome) <> ''),
    cpf char(11) UNIQUE NOT NULL
);

CREATE TABLE EVENTO(
	id_evento INTEGER auto_increment PRIMARY KEY,
    nome VARCHAR(100) NOT NULL UNIQUE CHECK (TRIM(nome) <> ''),
    capacidade_maxima smallint NOT NULL CHECK (capacidade_maxima > 0),
    data date NOT NULL
);

CREATE TABLE SETOR(
	id_setor INTEGER auto_increment PRIMARY KEY,
    nome VARCHAR(100) NOT NULL CHECK (TRIM(nome) <> ''),
    capacidade_maxima smallint NOT NULL CHECK (capacidade_maxima > 0),
    id_evento INTEGER NOT NULL CHECK (id_evento > 0),
    
    foreign key (id_evento) references EVENTO(id_evento) ON delete cascade
);

CREATE TABLE VENDA(
	id_venda INTEGER auto_increment PRIMARY KEY,
    quantidade_ingresso smallint NOT NULL CHECK (quantidade_ingresso > 0)
);

CREATE TABLE INGRESSO(
	id_ingresso INTEGER auto_increment PRIMARY KEY,
    codigo char(8) NOT NULL UNIQUE CHECK (TRIM(codigo) <> ''),
    status bit default 0,
    id_venda INTEGER NOT NULL CHECK (id_venda > 0),
    id_setor INTEGER NOT NULL CHECK (id_setor > 0),
    id_participantes_evento INTEGER NOT NULL CHECK (id_participantes_evento > 0),
    
    foreign key (id_venda) references VENDA(id_venda) ON delete cascade,
    foreign key (id_setor) references SETOR(id_setor) ON delete restrict,
    foreign key (id_participantes_evento) references PARTICIPANTES_EVENTO(id_participantes_evento) on delete restrict
);

CREATE TABLE PERFIL(
	id_perfil INTEGER auto_increment PRIMARY KEY,
    nome VARCHAR(100) UNIQUE NOT NULL CHECK (TRIM(nome) <> '')
);

CREATE TABLE USUARIO(
	id_usuario INTEGER auto_increment PRIMARY KEY,
    nome VARCHAR(100) NOT NULL CHECK (TRIM(nome) <> ''),
    cpf char(11) UNIQUE NOT NULL CHECK (TRIM(cpf) <> ''),
    email varchar(100) UNIQUE NOT NULL CHECK (TRIM(email) <> ''),
    senha_hash VARCHAR(255) NOT NULL CHECK (TRIM(senha_hash) <> ''),
    id_perfil INTEGER NOT NULL CHECK (id_perfil > 0),
    
    foreign key (id_perfil) references PERFIL(id_perfil) ON delete restrict
);

INSERT INTO PARTICIPANTES_EVENTO(nome,cpf) VALUES("Jean Zapata", "47815474856");
INSERT INTO PARTICIPANTES_EVENTO(nome,cpf) VALUES("Rodrigo Garas", "14574859836");
INSERT INTO PARTICIPANTES_EVENTO(nome,cpf) VALUES("Julia Reis", "14574815426");
INSERT INTO PARTICIPANTES_EVENTO(nome,cpf) VALUES("Juliana Maiorchini", "14578456298");
INSERT INTO PARTICIPANTES_EVENTO(nome,cpf) VALUES("Mateus Santos", "14574815986");

INSERT INTO EVENTO(nome, capacidade_maxima, data) VALUES("O grande show", 5000, '2026-12-31');

INSERT INTO SETOR(nome, capacidade_maxima, id_evento) VALUES ("Público geral", 10, 1);
INSERT INTO SETOR(nome, capacidade_maxima, id_evento) VALUES ("VIP", 10, 1);
INSERT INTO SETOR(nome, capacidade_maxima, id_evento) VALUES ("Imprensa", 1, 1);

INSERT INTO VENDA(quantidade_ingresso) VALUES (1);
INSERT INTO VENDA(quantidade_ingresso) VALUES (6);
INSERT INTO VENDA(quantidade_ingresso) VALUES (1);
INSERT INTO VENDA(quantidade_ingresso) VALUES (2);
INSERT INTO VENDA(quantidade_ingresso) VALUES (1);

INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("A7X9K2P4", 1, 1, 1);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("M3N8V5Q1", 2, 2, 2);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("T6R2W9L4", 2, 2, 2);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("H5J8C3Z7", 2, 2, 2);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("P9D4F2Y6", 2, 2, 2);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("G1B7S5X8", 2, 2, 2);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("G2B7S5X8", 2, 2, 2);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("W8V3N6T1", 3, 2, 3);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("C2Z7R5H9", 4, 2, 4);
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("F6Y1D8P3", 4, 2, 4); 
INSERT INTO INGRESSO(codigo, id_venda, id_setor, id_participantes_evento) VALUES ("J9S4B2G7", 5, 3, 5);

INSERT INTO perfil(nome) VALUES ("ADMINISTRADOR");
INSERT INTO perfil(nome) VALUES ("VALIDADOR");
INSERT INTO perfil(nome) VALUES ("VENDEDOR");

INSERT INTO usuario(nome,cpf,email,senha_hash,id_perfil) VALUES ("Fernanda Rafaela", "47815478459", "fernanda@gmail.com", SHA2('123456', 256), 1);
INSERT INTO usuario(nome,cpf,email,senha_hash,id_perfil) VALUES ("Cauã Castro", "14578459863","caua@gmail.com", SHA2('145715', 256), 2);
INSERT INTO usuario(nome,cpf,email,senha_hash,id_perfil) VALUES ("Geraldo Mendes", "47815936859","geraldo@gmail.com", SHA2('14527', 256), 3);
INSERT INTO usuario(nome,cpf,email,senha_hash,id_perfil) VALUES ("Roberto Silva", "14578459868","roberto@outlook.com", SHA2('14587415', 256), 1);
INSERT INTO usuario(nome,cpf,email,senha_hash,id_perfil) VALUES ("Luan Gabriel", "14578458965","luan@hotmail.com", SHA2('126526', 256), 2);
INSERT INTO usuario(nome,cpf,email,senha_hash,id_perfil) VALUES ("Marilia Natô Moura", "14523658962","marilia@hotmail.com", SHA2('155414596', 256), 2);

CREATE INDEX idx_cpf_participante ON PARTICIPANTES_EVENTO(cpf);
CREATE INDEX idx_cpf_usuario ON USUARIO(cpf);
CREATE INDEX idx_codigo ON INGRESSO(codigo);
CREATE INDEX idx_id_evento ON EVENTO(id_evento);