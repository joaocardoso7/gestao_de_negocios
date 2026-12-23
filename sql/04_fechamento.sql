USE gestao_negocios;

DELIMITER $$

CREATE PROCEDURE sp_baixar_lancamento(
  IN p_id INT,
  IN p_valor_realizado DECIMAL(12,2),
  IN p_data_pagamento DATE
)
BEGIN
  DECLARE v_linhas INT DEFAULT 0;

  START TRANSACTION;

  UPDATE lancamentos
  SET
    valor_realizado = p_valor_realizado,
    data_pagamento = COALESCE(p_data_pagamento, CURDATE()),
    status = 'CONCILIADO'
  WHERE id = p_id
    AND status = 'PREVISTO'
    AND p_valor_realizado > 0;

  SET v_linhas = ROW_COUNT();

  IF v_linhas = 1 THEN
    COMMIT;
  ELSE
    ROLLBACK;
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Baixa nao realizada: lancamento invalido, ja conciliado ou estornado.';
  END IF;
END$$

DELIMITER ;

