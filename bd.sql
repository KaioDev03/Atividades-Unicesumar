-- =========================
-- CRIAÇÃO DAS TABELAS
-- =========================

-- Tabela: Membros
CREATE TABLE membros (
    id_membro SERIAL PRIMARY KEY,
    nome_completo VARCHAR(100),
    cpf VARCHAR(14),
    data_nascimento DATE,
    telefone VARCHAR(15),
    email VARCHAR(100),
    data_cadastro DATE
);

-- Tabela: Planos
CREATE TABLE planos (
    id_plano SERIAL PRIMARY KEY,
    nome_plano VARCHAR(50),
    duracao_meses INTEGER,
    preco NUMERIC(10,2),
    descricao VARCHAR(300)
);

-- Tabela: Matrículas
CREATE TABLE matriculas (
    id_matricula SERIAL PRIMARY KEY,
    id_membro INTEGER,
    id_plano INTEGER,
    data_inicio DATE,
    data_termino DATE,
    status VARCHAR(20),
    FOREIGN KEY (id_membro) REFERENCES membros(id_membro),
    FOREIGN KEY (id_plano) REFERENCES planos(id_plano)
);

-- =========================
-- INSERÇÃO DE DADOS
-- =========================

-- Inserindo membros
INSERT INTO membros (id_membro, nome_completo, cpf, data_nascimento, telefone, email, data_cadastro) VALUES
(1, 'Carlos Ferreira', '123.456.789-01', '1990-05-15', '(11) 9999-8888', 'carlos@email.com', '2025-05-14'),
(2, 'Ana Beatriz', '987.654.321-09', '1985-08-22', '(11) 9777-6666', 'ana@email.com', '2025-05-14'),
(3, 'Roberto Almeida', '456.123.789-05', '1995-03-10', '(11) 9555-4444', 'roberto@email.com', '2025-05-14');

-- Inserindo planos
INSERT INTO planos (id_plano, nome_plano, duracao_meses, preco, descricao) VALUES
(1, 'Plano Bronze', 1, 99.90, 'Acesso à academia em horário comercial'),
(2, 'Plano Prata', 3, 249.90, 'Acesso ilimitado + 2 aulas semanais'),
(3, 'Plano Ouro', 12, 899.90, 'Acesso ilimitado + todas as aulas + personal trainer');

-- Inserindo matrículas
INSERT INTO matriculas (id_matricula, id_membro, id_plano, data_inicio, data_termino, status) VALUES
(1, 1, 3, '2023-01-10', '2024-01-09', 'ATIVO'),
(2, 2, 2, '2023-03-15', '2023-06-14', 'ATIVO'),
(3, 3, 1, '2023-04-01', '2023-04-30', 'INATIVO');
