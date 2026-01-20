-- Q4: Porovnání meziročního růstu mezd a cen potravin
-- Cílem je zjistit, zda existuje rok,
-- kdy ceny potravin rostly výrazně rychleji než mzdy (> 10 %)

WITH wage_growth AS (
    SELECT
        year,
        AVG(avg_wage) AS avg_wage,
        LAG(AVG(avg_wage)) OVER (ORDER BY year) AS prev_wage
    FROM t_martin_mares_project_sql_primary_final
    GROUP BY year
),
price_growth AS (
    SELECT
        year,
        AVG(avg_price) AS avg_price,
        LAG(AVG(avg_price)) OVER (ORDER BY year) AS prev_price
    FROM t_martin_mares_project_sql_primary_final
    GROUP BY year
)
SELECT
    w.year,
    ROUND(
        ((p.avg_price - p.prev_price) / p.prev_price * 100)::numeric,
        2
    ) AS price_growth_pct,
    ROUND(
        ((w.avg_wage - w.prev_wage) / w.prev_wage * 100)::numeric,
        2
    ) AS wage_growth_pct,
    ROUND(
        (
            ((p.avg_price - p.prev_price) / p.prev_price * 100)
          - ((w.avg_wage - w.prev_wage) / w.prev_wage * 100)
        )::numeric,
        2
    ) AS difference_pct
FROM wage_growth w
JOIN price_growth p
    ON w.year = p.year
WHERE w.prev_wage IS NOT NULL
  AND p.prev_price IS NOT NULL
ORDER BY w.year;
