-- t_martin_mares_project_SQL_primary_final
-- Sjednocení průměrných mezd a cen potravin za společné roky pro ČR

CREATE TABLE t_martin_mares_project_SQL_primary_final AS
WITH payroll AS (
    SELECT
        cp.payroll_year AS year,
        ib.name AS industry,
        AVG(cp.value) AS avg_wage
    FROM czechia_payroll cp
    JOIN czechia_payroll_industry_branch ib
        ON cp.industry_branch_code = ib.code
    WHERE cp.value_type_code = 5958    -- průměrná hrubá mzda
      AND cp.unit_code = 200           -- Kč
      AND cp.calculation_code = 200    -- přepočtený počet zaměstnanců
    GROUP BY cp.payroll_year, ib.name
),
prices AS (
    SELECT
        EXTRACT(YEAR FROM p.date_from) AS year,
        pc.name AS food_category,
        AVG(p.value / pc.price_value) AS avg_price
    FROM czechia_price p
    JOIN czechia_price_category pc
        ON p.category_code = pc.code
    WHERE p.region_code IS NULL OR p.region_code = ''
    GROUP BY EXTRACT(YEAR FROM p.date_from), pc.name
),
common_years AS (
    SELECT DISTINCT year FROM payroll
    INTERSECT
    SELECT DISTINCT year FROM prices
)
SELECT
    p.year,
    p.industry,
    p.avg_wage,
    pr.food_category,
    pr.avg_price
FROM payroll p
JOIN prices pr ON p.year = pr.year
JOIN common_years cy ON p.year = cy.year;