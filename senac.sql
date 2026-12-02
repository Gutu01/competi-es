DROP DATABASE IF exists senac;

CREATE DATABASE IF NOT EXISTS senac;

USE senac;

CREATE TABLE PARTICIPANTES_EVENTO(
	id_participantes_evento INTEGER auto_increment PRIMARY KEY,
    nome_participante_evento varchar(100) NOT NULL CHECK (TRIM(nome_participante_evento) <> ''),
    cpf_participantes_evento char(11) UNIQUE NOT NULL CHECK (TRIM(cpf_participantes_evento) <> '')
);

CREATE TABLE VENDA(
	id_venda INTEGER auto_increment PRIMARY KEY,
    quantidade_ingressos INTEGER NOT NULL CHECK (quantidade_ingressos > 0)
);

CREATE TABLE EVENTO(
	id_evento INTEGER auto_increment PRIMARY KEY,
    nome_evento varchar(100) NOT NULL CHECK (TRIM(nome_evento) <> ''),
    capacidade_maxima_evento INTEGER NOT NULL CHECK (capacidade_maxima_evento > 0),
    data date NOT NULL
);

CREATE TABLE PERFIL(
	id_perfil INTEGER auto_increment PRIMARY KEY,
    nome_perfil varchar(100) UNIQUE NOT NULL CHECK (TRIM(nome_perfil) <> '')
);
 
CREATE TABLE USUARIO(
	id_usuario INTEGER auto_increment PRIMARY KEY,
    nome_usuario varchar(100) NOT NULL CHECK (TRIM(nome_usuario) <> ''),
    email_usuario varchar(100) UNIQUE NOT NULL CHECK (TRIM(email_usuario) <> ''),
    cpf_usuario char(11) UNIQUE NOT NULL CHECK (TRIM(cpf_usuario) <> ''),
    senha_hash varchar(255) NOT NULL CHECK (TRIM(senha_hash) <> ''),
    id_perfil INTEGER NOT NULL CHECK (id_perfil > 0),
    
    foreign key (id_perfil) references PERFIL(id_perfil)
);

CREATE TABLE SETOR(
	id_setor INTEGER auto_increment PRIMARY KEY,
    nome_setor varchar(100) NOT NULL CHECK (TRIM(nome_setor) <> ''),
    capacidade_maxima_setor INTEGER NOT NULL CHECK (capacidade_maxima_setor > 0),
    id_evento INTEGER NOT NULL CHECK (id_evento > 0),
    
    foreign key (id_evento) references EVENTO(id_evento)
);

CREATE TABLE INGRESSO(
	id_ingresso INTEGER auto_increment PRIMARY KEY,
    codigo_ingresso char(8) NOT NULL CHECK (TRIM(codigo_ingresso) <> ''),
    status bit default 0,
    id_participantes_evento INTEGER NOT NULL CHECK (id_participantes_evento > 0),
    id_setor INTEGER NOT NULL CHECK (id_setor > 0),
    id_venda INTEGER NOT NULL CHECK (id_venda > 0),
    
    foreign key (id_participantes_evento) references PARTICIPANTES_EVENTO(id_participantes_evento),
    foreign key (id_setor) references SETOR(id_setor),
    foreign key (id_venda) references VENDA(id_venda)
);

INSERT INTO PARTICIPANTES_EVENTO(nome_participante_evento, cpf_participantes_evento) VALUES ("Rodrigo Costa Neto", "19587458959");
INSERT INTO PARTICIPANTES_EVENTO(nome_participante_evento, cpf_participantes_evento) VALUES ("Marilia Rosa", "14574858968");
INSERT INTO PARTICIPANTES_EVENTO(nome_participante_evento, cpf_participantes_evento) VALUES ("Fernanda Menendes", "14526585695");
INSERT INTO PARTICIPANTES_EVENTO(nome_participante_evento, cpf_participantes_evento) VALUES ("Cauã Meireles", "58748595863");
INSERT INTO PARTICIPANTES_EVENTO(nome_participante_evento, cpf_participantes_evento) VALUES ("Gustavo Martins Villa", "14502147854");

INSERT INTO VENDA(quantidade_ingressos) VALUES (1);
INSERT INTO VENDA(quantidade_ingressos) VALUES (1);
INSERT INTO VENDA(quantidade_ingressos) VALUES (1);
INSERT INTO VENDA(quantidade_ingressos) VALUES (1);
INSERT INTO VENDA(quantidade_ingressos) VALUES (1);

INSERT INTO EVENTO(nome_evento, capacidade_maxima_evento, data) VALUES ("O grande show", 5000, '2026-02-02');

INSERT INTO PERFIL(nome_perfil) VALUES ("ADMINISTRADOR");
INSERT INTO PERFIL(nome_perfil) VALUES ("VENDEDOR");
INSERT INTO PERFIL(nome_perfil) VALUES ("VALIDADOR");

INSERT INTO USUARIO(nome_usuario, email_usuario, cpf_usuario, senha_hash, id_perfil) VALUES ("Mauricio Resend", "mauricio@gmail.com", 15947851485, sha2("1568465", 256), 1);
INSERT INTO USUARIO(nome_usuario, email_usuario, cpf_usuario, senha_hash, id_perfil) VALUES ("Beatriz Mouse", "beatriz@hotmail.com", 15874589652, sha2("156485", 256), 2);
INSERT INTO USUARIO(nome_usuario, email_usuario, cpf_usuario, senha_hash, id_perfil) VALUES ("Kamila Dos Santos", "kamila@outlook.com", 14526852415, sha2("145562652", 256), 3);
INSERT INTO USUARIO(nome_usuario, email_usuario, cpf_usuario, senha_hash, id_perfil) VALUES ("Mayver Moura Da Silva", "mayver@gmail.com", 15975302680, sha2("18545", 256), 2);
INSERT INTO USUARIO(nome_usuario, email_usuario, cpf_usuario, senha_hash, id_perfil) VALUES ("Fabrício Castro", "fabricio@gmail.com", 01212415968, sha2("48564896548", 256), 1);

INSERT INTO SETOR(nome_setor, capacidade_maxima_setor, id_evento) VALUES ("Público geral", 1, 1);
INSERT INTO SETOR(nome_setor, capacidade_maxima_setor, id_evento) VALUES ("VIP", 10, 1);
INSERT INTO SETOR(nome_setor, capacidade_maxima_setor, id_evento) VALUES ("IMPRENSA", 2, 1);

INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("AB21CD34", 1, 1, 1);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("BA21DC43", 2, 2, 2);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("DFAC32DE", 2, 2, 2);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("BC2123DA", 2, 2, 2);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("DA2123AC", 2, 2, 2);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("DB123123", 2, 2, 2);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("FA21CDA2", 2, 2, 2);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("FV1231AD", 3, 2, 3);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("123AC21A", 4, 2, 4);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("ADC1221A", 4, 2, 4);
INSERT INTO INGRESSO(codigo_ingresso, id_participantes_evento, id_setor, id_venda) VALUES ("AF21111A", 5, 3, 5);

CREATE INDEX idx_cpf_participante ON PARTICIPANTES_EVENTO(cpf_participantes_evento);
CREATE INDEX idx_cpf_usuario ON USUARIO(cpf_usuario);
CREATE INDEX idx_codigo_ingresso ON INGRESSO(codigo_ingresso);
CREATE INDEX idx_id_evento ON EVENTO(id_evento);