CREATE DATABASE IF NOT EXISTS gestao_negocios
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE gestao_negocios;

CREATE TABLE clientes (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  documento VARCHAR(20) UNIQUE,
  ativo TINYINT(1) NOT NULL DEFAULT 1,
  criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE produtos_servicos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nome VARCHAR(120) NOT NULL,
  tipo ENUM('PRODUTO', 'SERVICO') NOT NULL,
  preco_base DECIMAL(12,2) NOT NULL CHECK (preco_base >= 0),
  ativo TINYINT(1) NOT NULL DEFAULT 1
);

CREATE TABLE lancamentos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  cliente_id INT NOT NULL,
  produto_servico_id INT NULL,
  tipo ENUM('ENTRADA', 'SAIDA') NOT NULL,
  status ENUM('PREVISTO', 'CONCILIADO', 'ESTORNADO') NOT NULL DEFAULT 'PREVISTO',
  valor_previsto DECIMAL(12,2) NOT NULL CHECK (valor_previsto > 0),
  valor_realizado DECIMAL(12,2) NULL CHECK (valor_realizado >= 0),
  data_vencimento DATE NOT NULL,
  data_pagamento DATE NULL,
  referencia_externa VARCHAR(80) NULL,
  criado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_lanc_cliente FOREIGN KEY (cliente_id) REFERENCES clientes(id),
  CONSTRAINT fk_lanc_item FOREIGN KEY (produto_servico_id) REFERENCES produtos_servicos(id)
);

CREATE INDEX idx_lanc_status_venc ON lancamentos (status, data_vencimento);
CREATE INDEX idx_lanc_ref ON lancamentos (referencia_externa);

