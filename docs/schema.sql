-- =====================================================================
-- Sistema Web de Planejamento Financeiro - schema do banco de dados (MySQL)
--
-- Como usar (local no WAMP ou na nuvem no InfinityFree):
--   1. Crie o banco vazio (no WAMP: phpMyAdmin > Novo > "planejamento_financeiro";
--      no InfinityFree: painel > MySQL Databases).
--   2. Abra o banco no phpMyAdmin, aba "Importar", selecione este arquivo e execute.
--
-- O script NAO cria o banco (CREATE DATABASE), porque hospedagens como o
-- InfinityFree nao permitem; ele cria so as tabelas dentro do banco aberto.
-- ATENCAO: as tabelas existentes sao apagadas e recriadas (perde os dados).
-- =====================================================================

SET NAMES utf8mb4;
SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS aportes_meta;
DROP TABLE IF EXISTS orcamentos;
DROP TABLE IF EXISTS lancamentos;
DROP TABLE IF EXISTS metas;
DROP TABLE IF EXISTS categorias;
DROP TABLE IF EXISTS usuarios;

SET FOREIGN_KEY_CHECKS = 1;

-- Contas de usuario (RF01-RF03). A senha e guardada com password_hash (bcrypt).
CREATE TABLE usuarios (
    id         INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    nome       VARCHAR(100)  NOT NULL,
    email      VARCHAR(150)  NOT NULL,
    senha      VARCHAR(255)  NOT NULL,
    salario    DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    moeda      VARCHAR(3)    NOT NULL DEFAULT 'BRL',
    criado_em  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_usuarios_email (email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Categorias de receita/despesa de cada usuario (RF08).
-- As categorias padrao sao criadas pelo sistema no cadastro (CategoriaModel::criarPadrao).
CREATE TABLE categorias (
    id          INT UNSIGNED NOT NULL AUTO_INCREMENT,
    usuario_id  INT UNSIGNED NOT NULL,
    nome        VARCHAR(60)  NOT NULL,
    tipo        ENUM('receita','despesa') NOT NULL,
    PRIMARY KEY (id),
    KEY idx_categorias_usuario_tipo (usuario_id, tipo),
    CONSTRAINT fk_categorias_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Receitas e despesas (RF04-RF10)
CREATE TABLE lancamentos (
    id            INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    usuario_id    INT UNSIGNED  NOT NULL,
    categoria_id  INT UNSIGNED  NULL,
    descricao     VARCHAR(150)  NOT NULL,
    valor         DECIMAL(12,2) NOT NULL,
    data          DATE          NOT NULL,
    tipo          ENUM('receita','despesa') NOT NULL,
    criado_em     DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_lancamentos_usuario_data (usuario_id, data),
    KEY idx_lancamentos_categoria (categoria_id),
    CONSTRAINT fk_lancamentos_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id) ON DELETE CASCADE,
    CONSTRAINT fk_lancamentos_categoria FOREIGN KEY (categoria_id)
        REFERENCES categorias (id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Metas financeiras (RF14-RF18)
CREATE TABLE metas (
    id              INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    usuario_id      INT UNSIGNED  NOT NULL,
    nome            VARCHAR(100)  NOT NULL,
    valor_objetivo  DECIMAL(12,2) NOT NULL,
    valor_inicial   DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    data_inicio     DATE          NOT NULL,
    data_limite     DATE          NOT NULL,
    criado_em       DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_metas_usuario (usuario_id),
    CONSTRAINT fk_metas_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Valores guardados em cada meta (RF16)
CREATE TABLE aportes_meta (
    id       INT UNSIGNED  NOT NULL AUTO_INCREMENT,
    meta_id  INT UNSIGNED  NOT NULL,
    valor    DECIMAL(12,2) NOT NULL,
    data       DATE          NOT NULL,
    criado_em  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_aportes_meta (meta_id),
    CONSTRAINT fk_aportes_meta FOREIGN KEY (meta_id)
        REFERENCES metas (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Limite de gasto por categoria em cada mes (RF19). Um por categoria/mes:
-- a chave unica gera o erro 1062 que o OrcamentoModel transforma em "ja existe".
CREATE TABLE orcamentos (
    id            INT UNSIGNED      NOT NULL AUTO_INCREMENT,
    usuario_id    INT UNSIGNED      NOT NULL,
    categoria_id  INT UNSIGNED      NOT NULL,
    mes           TINYINT UNSIGNED  NOT NULL,
    ano           SMALLINT UNSIGNED NOT NULL,
    limite        DECIMAL(12,2)     NOT NULL,
    criado_em     DATETIME          NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_orcamentos_categoria_mes (usuario_id, categoria_id, mes, ano),
    KEY idx_orcamentos_categoria (categoria_id),
    CONSTRAINT fk_orcamentos_usuario FOREIGN KEY (usuario_id)
        REFERENCES usuarios (id) ON DELETE CASCADE,
    CONSTRAINT fk_orcamentos_categoria FOREIGN KEY (categoria_id)
        REFERENCES categorias (id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
