-- Q2: Kolik si lidí mohlo koupit potravin podle mzdy
-- Tento dotaz spočítá, kolik litrů mléka a kilogramů chleba (a dalších potravin)
-- si lidé mohli koupit za průměrnou, nejnižší a nejvyšší mzdu v daném roce


WITH wages_by_year AS (
    SELECT
        year,
        ROUND(AVG(avg_wage)::numeric, 2) AS avg_wage,
        ROUND(MIN(avg_wage)::numeric, 2) AS min_wage,
        ROUND(MAX(avg_wage)::numeric, 2) AS max_wage
    FROM t_martin_mares_project_SQL_primary_final
    GROUP BY year
),
prices_by_year AS (
    SELECT
        EXTRACT(YEAR FROM p.date_from)::INT AS year,
        pc.name AS food_category,
        ROUND(AVG(p.value / pc.price_value)::numeric, 2) AS avg_price
    FROM czechia_price p
    JOIN czechia_price_category pc
        ON p.category_code = pc.code
    WHERE pc.name IN ('Mléko polotučné pasterované', 'Chléb konzumní kmínový')
      AND (p.region_code IS NULL OR p.region_code = '')
    GROUP BY EXTRACT(YEAR FROM p.date_from), pc.name
)
SELECT
    w.year,
    p.food_category,
    ROUND((w.avg_wage / p.avg_price)::numeric, 2) AS approx_qty_avg,
    ROUND((w.min_wage / p.avg_price)::numeric, 2) AS approx_qty_min,
    ROUND((w.max_wage / p.avg_price)::numeric, 2) AS approx_qty_max
FROM wages_by_year w
JOIN prices_by_year p
    ON w.year = p.year
ORDER BY w.year, p.food_category;
