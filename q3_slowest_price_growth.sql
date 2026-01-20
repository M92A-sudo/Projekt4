-- Q3: Kategorie potravin s nejpomalejším meziročním zdražováním

WITH price_only AS (
    SELECT
        food_category,
        year,
        ROUND(avg_price::numeric, 2) AS avg_price
    FROM t_martin_mares_project_sql_primary_final
    WHERE food_category IS NOT NULL
),
price_growth AS (
    SELECT
        food_category,
        year,
        avg_price,
        LAG(avg_price) OVER (PARTITION BY food_category ORDER BY year) AS prev_price
    FROM price_only
)
SELECT
    food_category,
    ROUND(AVG((avg_price - prev_price) / prev_price * 100)::numeric, 2) AS avg_percent_growth
FROM price_growth
WHERE prev_price IS NOT NULL
GROUP BY food_category
ORDER BY avg_percent_growth ASC;