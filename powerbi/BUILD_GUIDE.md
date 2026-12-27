# Power BI report build guide

1. Get data > Text/CSV and load every file in `data/`. Apply `theme.json` (View > Themes > Browse).
2. Create the relationships below (one to many, single direction).
   - `dim_restaurant` to `fact_inspections` on camis
   - `dim_restaurant` to `fact_violations` on camis
   - `dim_violation` to `fact_violations` on violation_code
3. Create each measure in `measures.dax`. Format % measures as percentages.
4. Build four pages to match `../images/dashboard_1.png` to `dashboard_4.png`.

## Page 1: Inspection Overview

Cards: Inspections, Inspections scoring 14+, Share scoring 14+, Restaurants

| Visual | Type | Field |
|---|---|---|
| Share scoring 14+ by borough | Clustered column | borough |
| Inspections by borough | Donut | borough |
| By year | Clustered column | year |
| Inspections by year | Clustered column | year |

## Page 2: Cuisine and Area

Cards: Spanish, Indian, American, Cafés

| Visual | Type | Field |
|---|---|---|
| Share scoring 14+ by cuisine | Clustered bar | cuisine |
| Inspections by cuisine | Clustered bar | cuisine |
| Borough x previous result (%) | Matrix | the two bands in the title |
| By programme | Clustered column | programme |

## Page 3: Visits and Timing

Cards: Initial visits, Re-inspections, August, February

| Visual | Type | Field |
|---|---|---|
| By visit type | Clustered column | visit_type |
| By previous result | Clustered column | previous_result |
| By month | Clustered column | month |
| By visit number | Clustered column | visit_band |

## Page 4: Violations

Cards: Most cited code, Top critical code, 10F citations, Top 10 citations

| Visual | Type | Field |
|---|---|---|
| Ten most cited violation codes | Clustered bar | fact_violations[violation_code] |
| Critical citations within top ten | Clustered bar | fact_violations[violation_code] |
| Inspections by month | Clustered column | month |
| Visit mix | Donut | visit_type |

Where a field is written as a SQL expression, create it as a column first. Save as `restaurant-inspection-analysis.pbix`.
