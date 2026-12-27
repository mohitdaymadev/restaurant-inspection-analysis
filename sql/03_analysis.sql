-- name: kpi
SELECT COUNT(failed_a) AS total, SUM(failed_a) AS events, ROUND(100.0*AVG(failed_a),2) AS rate_pct FROM fact_inspections;

-- name: borough
-- Borough
SELECT borough AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections JOIN dim_restaurant USING (camis)
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: cuisine
-- Cuisine
SELECT cuisine AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections JOIN dim_restaurant USING (camis)
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: previous
-- Previous inspection result
SELECT previous_result AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections 
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: visit_type
-- Visit type
SELECT visit_type AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections 
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: programme
-- Inspection programme
SELECT programme AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections 
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: visit_band
-- Visit number in this data
SELECT visit_band AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections 
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: year
-- Year
SELECT year AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections 
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: month
-- Month
SELECT month AS label, COUNT(failed_a) AS total, SUM(failed_a) AS events,
  ROUND(100.0*AVG(failed_a),1) AS rate_pct
FROM fact_inspections 
GROUP BY 1 HAVING COUNT(failed_a) > 0 ORDER BY 1;

-- name: top_violations
SELECT violation_code, SUM(1) AS citations, SUM(critical) AS critical_citations,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS citation_rank FROM fact_violations GROUP BY violation_code ORDER BY citations DESC LIMIT 10;

-- name: restaurants
SELECT COUNT(DISTINCT camis) AS restaurants, ROUND(AVG(score),1) AS avg_score FROM fact_inspections;

-- name: risk_combo
SELECT borough, previous_result, COUNT(failed_a) AS total, SUM(failed_a) AS events, ROUND(100.0*AVG(failed_a),1) AS rate_pct FROM fact_inspections JOIN dim_restaurant USING (camis) WHERE borough <> 'Unknown' GROUP BY 1,2 ORDER BY 1,2;
