SELECT cliente_id,
       SUM(valor)
FROM exames
WHERE pago = false
GROUP BY cliente_id