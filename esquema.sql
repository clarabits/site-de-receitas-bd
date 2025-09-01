-- criando o banco de dados
CREATE DATABASE site_receitas;

-- criando a tabela usuário 
CREATE TABLE Usuario(
	email VARCHAR(100) PRIMARY KEY,
	senha VARCHAR(100) NOT NULL,
	foto VARCHAR(100),
	nome VARCHAR(100) NOT NULL
);
-- criando um tipo para as dificuldades da receita 
CREATE TYPE dificuldade_tipo AS ENUM ('fácil', 'médio', 'difícil');

-- criando a tabela RECEITA 
CREATE TABLE Receita (
	cod SERIAL PRIMARY KEY, 
	descricao TEXT NOT NULL,
	t_preparo INTEGER NOT NULL, 
	dificuldade dificuldade_tipo NOT NULL,
	rendimento INTEGER NOT NULL,
	data_pub DATE DEFAULT CURRENT_DATE, 
	titulo VARCHAR(255) NOT NULL,
	media_avaliacoes DECIMAL(3,2) DEFAULT 0 CHECK (media_avaliacoes <= 5.00),
	qtd_avaliacoes FLOAT DEFAULT 0 CHECK (qtd_avaliacoes >= 0),
	total_estrelas FLOAT DEFAULT 0 CHECK (total_estrelas >= 0), 
	proprietario VARCHAR(100) NOT NULL,
	FOREIGN KEY (proprietario) REFERENCES Usuario(email) ON DELETE CASCADE
);

-- criando tipo das unidades de medida
CREATE TYPE medidas_tipo AS ENUM ('gramas', 'litros', 'unidade');

-- criando a tabela INGREDIENTE
CREATE TABLE Ingrediente (
	nome varchar(100) PRIMARY KEY,
	uni_medida medidas_tipo NOT NULL,
	descricao TEXT
);

-- Criando a tabela Requer (relação entre Receita e Ingrediente)
CREATE TABLE Requer (
	nome_ingrediente VARCHAR(100),
	cod_receita INTEGER, 
	val_medida DECIMAL(5,2) NOT NULL, 
	PRIMARY KEY (nome_ingrediente, cod_receita),
	FOREIGN KEY (nome_ingrediente) REFERENCES Ingrediente(nome) ON DELETE CASCADE,
	FOREIGN KEY (cod_receita) REFERENCES Receita(cod) ON DELETE CASCADE
);

-- criando os tipos para as categorias
CREATE TYPE categoria_tipo AS ENUM ('Entrada', 'Prato Principal', 'Sobremesa', 'Preparo Rápido', 'Preparo Normal', 'Preparo Longo', 'Vegano', 'Sem Glúten');

-- criando a tabela categoria receita
CREATE TABLE Categoria_Receita(
	cod_receita INTEGER, 
	categoria categoria_tipo,
	PRIMARY KEY (cod_receita, categoria),
	FOREIGN KEY (cod_receita) REFERENCES receita(cod) ON DELETE CASCADE
);

-- criando a tabela Avalia 
CREATE TABLE Avalia (
	cod_receita INTEGER,
	email_usuario VARCHAR(100),
	qtd_estrelas INTEGER CHECK (qtd_estrelas BETWEEN 1 AND 5),
	PRIMARY KEY (cod_receita, email_usuario),
	FOREIGN KEY (cod_receita) REFERENCES Receita(cod) ON DELETE CASCADE,
	FOREIGN KEY (email_usuario) REFERENCES Usuario (email) ON DELETE CASCADE
);

-- criando a tabela Comenta
CREATE TABLE Comenta(
	email_usuario VARCHAR(100),
	cod_receita INTEGER, 
	data DATE DEFAULT CURRENT_DATE,
	hora TIME DEFAULT CURRENT_TIME,
	texto TEXT,
	PRIMARY KEY (cod_receita, email_usuario, data, hora),
	FOREIGN KEY (cod_receita) REFERENCES Receita(cod) ON DELETE CASCADE,
	FOREIGN KEY (email_usuario) REFERENCES Usuario(email) ON DELETE CASCADE
);


