-- t_martin_mares_project_SQL_secondary_final
-- HDP, GINI, populace evropských států pro stejné roky jako primární tabulka

CREATE TABLE t_martin_mares_project_SQL_secondary_final AS
SELECT
    e.year,
    c.country,
    e.gdp,
    e.gini,
    e.population
FROM economies e
JOIN countries c
    ON e.country = c.country
WHERE c.continent = 'Europe'
  AND e.year IN (
      SELECT DISTINCT year
      FROM t_martin_mares_project_SQL_primary_final
  )
ORDER BY e.year, c.country;
