-- Q1: Meziroční vývoj mezd podle odvětví
-- Tento dotaz ukáže, v jakém roce mzdy rostly, klesaly nebo stagnovaly

WITH wages_by_year AS (
    -- Spočítáme průměrnou mzdu za každé odvětví a rok
    SELECT
        year,
        industry,
        ROUND(AVG(avg_wage), 2) AS avg_wage
    FROM t_martin_mares_project_SQL_primary_final
    GROUP BY year, industry
),
wages_lag AS (
    -- Porovnáme každý rok s předchozím rokem v rámci stejného odvětví
    SELECT
        year,
        industry,
        avg_wage,
        LAG(avg_wage) OVER (PARTITION BY industry ORDER BY year) AS prev_year_wage
    FROM wages_by_year
)
SELECT
    industry,
    year,
    avg_wage,
    prev_year_wage,
    ROUND(avg_wage - prev_year_wage, 2) AS wage_diff,
    CASE
        WHEN prev_year_wage IS NULL THEN 'Bez srovnání'
        WHEN avg_wage > prev_year_wage THEN 'Roste'
        WHEN avg_wage < prev_year_wage THEN 'Klesá'
        ELSE 'Beze změny'
    END AS trend
FROM wages_lag
ORDER BY industry, year;
