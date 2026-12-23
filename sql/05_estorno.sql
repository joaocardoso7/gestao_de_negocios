USE gestao_negocios;

DELIMITER $$

CREATE PROCEDURE sp_estornar_lancamento(
  IN p_id INT
)
BEGIN
  DECLARE v_linhas INT DEFAULT 0;

  START TRANSACTION;

  -- So estorna se ainda nao estiver estornado
  UPDATE lancamentos
  SET status = 'ESTORNADO'
  WHERE id = p_id
    AND status IN ('PREVISTO', 'CONCILIADO');

  SET v_linhas = ROW_COUNT();

  IF v_linhas = 1 THEN
    COMMIT;
  ELSE
    ROLLBACK;
    SIGNAL SQLSTATE '45000'
      SET MESSAGE_TEXT = 'Estorno nao realizado: lancamento inexistente ou ja estornado.';
  END IF;
END$$

DELIMITER ;
