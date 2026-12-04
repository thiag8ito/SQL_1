/* WITH por_cliente AS (
    SELECT cliente_id, sum(valor) AS total
    FROM exames
    GROUP BY cliente_id
)

SELECT * FROM por_cliente
WHERE total > 220; */

WITH uniao_tudo AS (
    SELECT *
    FROM exames
    UNION ALL
    SELECT *
    FROM mensalidades
)

SELECT cliente_id,
       date_trunc('month', data) AS mes
FROM uniao_tudo
WHERE pago = false
GROUP BY cliente_id, mes