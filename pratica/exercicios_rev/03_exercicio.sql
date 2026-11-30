SELECT t1.nome,
       coalesce(sum(t2.valor), 0) as soma_pendencias
FROM clientes AS t1
LEFT JOIN exames as t2
    ON t1.id = t2.cliente_id
    AND t2.pago = false
GROUP BY t1.id, t1.nome
