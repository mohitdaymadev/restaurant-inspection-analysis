SELECT COUNT(*) AS violation_rows, COUNT(DISTINCT camis) AS restaurants FROM violations;
SELECT SUM(inspection_date='01/01/1900') AS not_yet_inspected_rows, SUM(score IN ('','NA')) AS missing_score FROM violations;
SELECT COUNT(*) AS duplicate_restaurants FROM (SELECT camis FROM restaurants GROUP BY camis HAVING COUNT(*)>1);
