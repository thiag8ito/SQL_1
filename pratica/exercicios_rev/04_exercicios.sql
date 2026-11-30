WITH por_cliente AS (
    SELECT cliente_id, sum(valor) AS total
    FROM exames
    GROUP BY cliente_id
)

SELECT * FROM por_cliente
WHERE total > 220