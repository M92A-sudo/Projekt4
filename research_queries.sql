-- Trend mezd podle odvětví
SELECT
    industry,
    MIN(avg_wage) AS min_wage,
    MAX(avg_wage) AS max_wage,
    CASE
        WHEN MAX(avg_wage) > MIN(avg_wage) THEN 'Roste'
        ELSE 'Klesá / stagnuje'
    END AS trend
FROM t_martin_mares_project_sql_primary_final
GROUP BY industry;

-- Kolik litrů mléka a kg chleba lze koupit za průměrnou mzdu
SELECT
    year,
    industry,
    avg_wage / AVG(CASE WHEN food_category LIKE '%Mléko%' THEN avg_price END) AS liters_milk,
    avg_wage / AVG(CASE WHEN food_category LIKE '%Chléb%' THEN avg_price END) AS kg_bread
FROM t_martin_mares_project_sql_primary_final
GROUP BY year, industry
ORDER BY year;

-- Meziroční růst cen potravin a nejpomaleji zdražující kategorie
WITH price_growth AS (
    SELECT
        food_category,
        year,
        avg_price,
        LAG(avg_price) OVER (PARTITION BY food_category ORDER BY year) AS prev_price
    FROM t_martin_mares_project_sql_primary_final
)
SELECT
    food_category,
    AVG((avg_price - prev_price) / prev_price * 100) AS avg_percent_growth
FROM price_growth
WHERE prev_price IS NOT NULL
GROUP BY food_category
ORDER BY avg_percent_growth ASC;

-- Rok, kdy ceny rostly rychleji než mzdy (>10 %)
WITH wage_growth AS (
    SELECT
        year,
        AVG(avg_wage) AS wage,
        LAG(AVG(avg_wage)) OVER (ORDER BY year) AS prev_wage
    FROM t_martin_mares_project_sql_primary_final
    GROUP BY year
),
price_growth AS (
    SELECT
        year,
        AVG(avg_price) AS price,
        LAG(AVG(avg_price)) OVER (ORDER BY year) AS prev_price
    FROM t_martin_mares_project_sql_primary_final
    GROUP BY year
)
SELECT
    w.year,
    ((p.price - p.prev_price) / p.prev_price) * 100 AS price_growth_pct,
    ((w.wage - w.prev_wage) / w.prev_wage) * 100 AS wage_growth_pct
FROM wage_growth w
JOIN price_growth p ON w.year = p.year
WHERE ((p.price - p.prev_price) / p.prev_price) * 100
      > ((w.wage - w.prev_wage) / w.prev_wage) * 100 + 10;

-- Vliv HDP na mzdy a ceny v ČR
SELECT
    p.year,
    AVG(p.avg_wage) AS avg_wage,
    AVG(p.avg_price) AS avg_price,
    e.gdp
FROM t_martin_mares_project_sql_primary_final p
JOIN t_martin_mares_project_sql_secondary_final e
    ON p.year = e.year AND e.country = 'Czech Republic'
GROUP BY p.year, e.gdp
ORDER BY p.year;