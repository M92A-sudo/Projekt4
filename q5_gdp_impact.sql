-- Q5: Vliv vývoje HDP na mzdy a ceny v České republice
-- Cílem je porovnat vývoj HDP s vývojem průměrných mezd a cen potravin

SELECT
    p.year,
    ROUND(AVG(p.avg_wage)::numeric, 2) AS avg_wage,
    ROUND(AVG(p.avg_price)::numeric, 2) AS avg_price,
    ROUND(e.gdp::numeric / 1e9, 2) AS gdp_billion_usd
FROM t_martin_mares_project_sql_primary_final p
JOIN t_martin_mares_project_sql_secondary_final e
    ON p.year = e.year
   AND e.country = 'Czech Republic'
GROUP BY
    p.year,
    e.gdp
ORDER BY
    p.year;