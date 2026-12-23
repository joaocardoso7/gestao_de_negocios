USE gestao_negocios;

INSERT INTO clientes (nome, documento) VALUES
  ('Mercado Boa Vista', '12345678000101'),
  ('Oficina Central', '98765432000199');

INSERT INTO produtos_servicos (nome, tipo, preco_base) VALUES
  ('Plano Mensal ERP', 'SERVICO', 350.00),
  ('Sensor de Monitoramento', 'PRODUTO', 180.00);

-- Dados de teste cobrindo conciliado, divergencia, estorno e aberto
INSERT INTO lancamentos
  (cliente_id, produto_servico_id, tipo, status, valor_previsto, valor_realizado, data_vencimento, data_pagamento, referencia_externa)
VALUES
  (1, 1, 'ENTRADA', 'CONCILIADO', 350.00, 350.00, '2026-12-05', '2026-12-05', 'PIX-001'),
  (1, 2, 'ENTRADA', 'PREVISTO',   180.00, 150.00, '2026-12-15', '2026-12-16', 'PIX-002'),
  (2, 1, 'ENTRADA', 'ESTORNADO',  350.00, 350.00, '2026-12-10', '2026-12-10', 'PIX-003'),
  (2, 2, 'SAIDA',   'PREVISTO',   180.00, NULL,   '2026-12-28', NULL,         NULL);

