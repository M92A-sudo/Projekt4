-- Q5: Vliv vývoje HDP na mzdy a ceny v České republice
-- Cílem je porovnat vývoj HDP s vývojem průměrných mezd a cen potravin

SELECT
    p.year,
    AVG(p.avg_wage)  AS avg_wage,
    AVG(p.avg_price) AS avg_price,
    e.gdp
FROM t_martin_mares_project_sql_primary_final p
JOIN t_martin_mares_project_sql_secondary_final e
    ON p.year = e.year
   AND e.country = 'Czech Republic'
GROUP BY
    p.year,
    e.gdp
ORDER BY
    p.year;