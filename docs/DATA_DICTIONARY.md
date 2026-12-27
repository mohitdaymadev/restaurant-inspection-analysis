# Data dictionary

## dim_restaurant

| Column | Type | Example |
|---|---|---|
| camis | Number | 50039667 |
| restaurant_name | Text / date | WIDDI HALL |
| borough | Text / date | BROOKLYN |
| cuisine_full | Text / date | Middle Eastern |
| cuisine | Text / date | Other |

## fact_inspections

| Column | Type | Example |
|---|---|---|
| camis | Number | 30075445 |
| inspection_date | Text / date | 2016-02-18 |
| year | Number | 2016 |
| month | Number | 2 |
| score | Number | 10 |
| violations | Number | 2 |
| critical_violations | Number | 1 |
| failed_a | Number | 0 |
| visit_type | Text / date | Initial |
| programme | Text / date | Cycle |
| previous_result | Text / date | 3. No earlier visit |
| visit_band | Text / date | 1st |

## fact_violations

| Column | Type | Example |
|---|---|---|
| camis | Number | 50039667 |
| inspection_date | Text / date | 2016-06-02 |
| inspection_type | Text / date | Pre-permit (Operational) / Re-inspection |
| violation_code | Text / date | 10F |
| critical | Number | 0 |

## dim_violation

| Column | Type | Example |
|---|---|---|
| violation_code | Text / date | 10F |
| violation_description | Text / date | Non-food contact surface improperly constructed. Unacceptable material used. Non-food contact surface or equipment improperly maintained and/or not properly sealed, raised, spaced or movable to allow accessibility for cleaning on all sides, above and underneath the unit. |
