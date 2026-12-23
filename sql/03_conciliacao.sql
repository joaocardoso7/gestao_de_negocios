USE gestao_negocios;

-- Divergencias entre previsto e realizado (ignora estornados)
SELECT
  l.id AS lancamento_id,
  c.nome AS cliente,
  l.tipo,
  l.status,
  l.referencia_externa,
  l.valor_previsto,
  COALESCE(l.valor_realizado, 0.00) AS valor_realizado,
  (COALESCE(l.valor_realizado, 0.00) - l.valor_previsto) AS diferenca,
  l.data_vencimento,
  l.data_pagamento,
  CASE
    WHEN l.valor_realizado IS NULL THEN 'EM ABERTO'
    WHEN l.valor_realizado < l.valor_previsto THEN 'PAGO A MENOR'
    WHEN l.valor_realizado > l.valor_previsto THEN 'PAGO A MAIOR'
    ELSE 'OK'
  END AS diagnostico
FROM lancamentos l
INNER JOIN clientes c ON c.id = l.cliente_id
WHERE l.status <> 'ESTORNADO'
  AND ABS(COALESCE(l.valor_realizado, 0.00) - l.valor_previsto) > 0
ORDER BY l.data_vencimento ASC;

-- Duplicidade por referencia externa
SELECT
  referencia_externa,
  COUNT(*) AS qtd_ocorrencias,
  SUM(valor_previsto) AS total_previsto,
  SUM(COALESCE(valor_realizado, 0.00)) AS total_realizado,
  GROUP_CONCAT(id ORDER BY id ASC) AS ids_lancamentos
FROM lancamentos
WHERE referencia_externa IS NOT NULL
GROUP BY referencia_externa
HAVING COUNT(*) > 1;

-- Fluxo liquido conciliado por cliente
SELECT
  c.id AS cliente_id,
  c.nome AS cliente,
  SUM(CASE WHEN l.tipo = 'ENTRADA' THEN l.valor_realizado ELSE 0.00 END) AS total_entradas,
  SUM(CASE WHEN l.tipo = 'SAIDA'   THEN l.valor_realizado ELSE 0.00 END) AS total_saidas,
  SUM(
    CASE
      WHEN l.tipo = 'ENTRADA' THEN l.valor_realizado
      WHEN l.tipo = 'SAIDA'   THEN -l.valor_realizado
      ELSE 0.00
    END
  ) AS saldo_liquido
FROM clientes c
LEFT JOIN lancamentos l
  ON l.cliente_id = c.id
 AND l.status = 'CONCILIADO'
GROUP BY c.id, c.nome
ORDER BY saldo_liquido DESC;

-- Em aberto / vencidos sem baixa
SELECT
  l.id AS lancamento_id,
  c.nome AS cliente,
  ps.nome AS item,
  l.tipo,
  l.valor_previsto,
  l.data_vencimento,
  DATEDIFF(CURDATE(), l.data_vencimento) AS dias_atraso
FROM lancamentos l
INNER JOIN clientes c ON c.id = l.cliente_id
LEFT JOIN produtos_servicos ps ON ps.id = l.produto_servico_id
WHERE l.status = 'PREVISTO'
  AND l.data_pagamento IS NULL
ORDER BY l.data_vencimento ASC;

