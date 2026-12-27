# Tableau Public build guide

Connect to `tableau_extract.csv`.

Calculated field **Share scoring 14+**: `SUM([failed_a]) / COUNT([failed_a])`

## Dashboard 1: Overview

- Bar sheet: `borough` against Share scoring 14+. Title it "Borough".
- Bar sheet: `cuisine` against Share scoring 14+. Title it "Cuisine".
- Bar sheet: `previous_result` against Share scoring 14+. Title it "Previous inspection result".
- KPI sheet: record count, event count and the rate.

## Dashboard 2: Risk drivers

- Highlight table: the two factors in `images/risk_heatmap.png`, colored by Share scoring 14+.
- Bar sheet: Visit type.
- Bar sheet: Inspection programme.
- Bar sheet: Visit number in this data.

Add filter actions between sheets, then File > Save to Tableau Public and put the link in the main README.
