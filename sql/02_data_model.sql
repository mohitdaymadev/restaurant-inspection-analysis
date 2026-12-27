-- One row per restaurant visit. A score of 14 or more falls outside the A range (lower is better).
DROP TABLE IF EXISTS dim_restaurant;
CREATE TABLE dim_restaurant AS
SELECT CAST(camis AS INTEGER) AS camis, dba AS restaurant_name,
  CASE WHEN boro IN ('Missing','0') THEN 'Unknown' ELSE boro END AS borough,
  cuisine_description AS cuisine_full,
  CASE WHEN cuisine_description IN ('American','Chinese','Café/Coffee/Tea','Pizza','Italian','Mexican','Japanese','Caribbean','Bakery','Chicken','Spanish','Indian') THEN cuisine_description
       WHEN cuisine_description LIKE 'Latin%' THEN 'Latin American' WHEN cuisine_description LIKE 'CafÃ%' THEN 'Café/Coffee/Tea' ELSE 'Other' END AS cuisine
FROM restaurants;

DROP TABLE IF EXISTS fact_violations;
CREATE TABLE fact_violations AS
SELECT CAST(camis AS INTEGER) AS camis,
  substr(inspection_date,7,4)||'-'||substr(inspection_date,1,2)||'-'||substr(inspection_date,4,2) AS inspection_date,
  inspection_type, violation_code, CASE critical_flag WHEN 'Critical' THEN 1 ELSE 0 END AS critical
FROM violations WHERE inspection_date <> '01/01/1900' AND violation_code NOT IN ('','NA');

DROP TABLE IF EXISTS dim_violation;
CREATE TABLE dim_violation AS SELECT violation_code, violation_description FROM violation_codes WHERE violation_code NOT IN ('','NA');

DROP TABLE IF EXISTS fact_inspections;
CREATE TABLE fact_inspections AS
WITH v AS (
  SELECT CAST(camis AS INTEGER) AS camis,
    substr(inspection_date,7,4)||'-'||substr(inspection_date,1,2)||'-'||substr(inspection_date,4,2) AS inspection_date,
    inspection_type, MAX(CAST(score AS INTEGER)) AS score, COUNT(*) AS violations,
    SUM(critical_flag='Critical') AS critical_violations
  FROM violations
  WHERE inspection_date <> '01/01/1900' AND score NOT IN ('','NA')
  GROUP BY 1,2,3),
s AS (SELECT *, CASE WHEN score >= 14 THEN 1 ELSE 0 END AS failed_a,
  LAG(score) OVER (PARTITION BY camis ORDER BY inspection_date, inspection_type) AS previous_score,
  ROW_NUMBER() OVER (PARTITION BY camis ORDER BY inspection_date, inspection_type) AS visit_number FROM v)
SELECT camis, inspection_date, substr(inspection_date,1,4) AS year, substr(inspection_date,6,2) AS month, score, violations, critical_violations, failed_a,
  CASE WHEN inspection_type LIKE '%Re-inspection%' THEN 'Re-inspection' WHEN inspection_type LIKE '%Initial Inspection%' THEN 'Initial' ELSE 'Other' END AS visit_type,
  CASE WHEN inspection_type LIKE 'Cycle%' THEN 'Cycle' WHEN inspection_type LIKE 'Pre-permit%' THEN 'Pre-permit' ELSE 'Other' END AS programme,
  CASE WHEN previous_score IS NULL THEN '3. No earlier visit' WHEN previous_score >= 14 THEN '2. Scored 14+' ELSE '1. Scored under 14' END AS previous_result,
  CASE WHEN visit_number = 1 THEN '1st' WHEN visit_number <= 3 THEN '2nd-3rd' WHEN visit_number <= 6 THEN '4th-6th' ELSE '7th+' END AS visit_band
FROM s;
