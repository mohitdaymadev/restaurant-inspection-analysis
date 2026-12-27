![Restaurant Inspection Analysis](images/banner.png)

**Where do New York City restaurants fall short of an A score?**

[Problem](#business-problem) · [Insights](#key-insights) · [Dashboards](#dashboards) · [SQL](#sql-highlight) · [Actions](#recommendations) · [Run it](#how-to-reproduce)

## Business problem
- Which areas and cuisines score worst?
- How do repeat visits compare?
- Which violations are cited most?

## Results at a glance
| Inspections analyzed | Inspections scoring 14+ | Share scoring 14+ |
|---|---|---|
| 122,818 | 43,671 | 35.6% |

## Dataset
NYC restaurant inspections from NYC Open Data, a 300,000-row extract published by TidyTuesday (December 2018). https://github.com/rfordatascience/tidytuesday

| Table | Rows | Contents |
|---|---|---|
| `violations` | 300,000 | One row per violation cited |
| `restaurants` | 26,541 | Name, borough, cuisine |
| `violation_codes` | 100 | Code descriptions |

Lower scores are better. Rows with no score or no inspection date are excluded. See the [data dictionary](docs/DATA_DICTIONARY.md).

## Workflow
![Workflow](images/workflow.png)

## Data model
![Data model](images/data_model.png)

## Key insights
![Key insights](images/key_insights.png)

## Where risk combines
![Heatmap](images/risk_heatmap.png)

## Dashboards
> The dashboard images are design previews generated from the project data.

### 1. Inspection Overview
![Inspection Overview](images/dashboard_1.png)

### 2. Cuisine and Area
![Cuisine and Area](images/dashboard_2.png)

### 3. Visits and Timing
![Visits and Timing](images/dashboard_3.png)

### 4. Violations
![Violations](images/dashboard_4.png)

## SQL highlight
```sql
SELECT violation_code, SUM(1) AS citations, SUM(critical) AS critical_citations,
  RANK() OVER (ORDER BY COUNT(*) DESC) AS citation_rank FROM fact_violations GROUP BY violation_code ORDER BY citations DESC LIMIT 10;
```

## Recommendations
![Action plan](images/action_plan.png)

1. **Prepare first:** Give a self-check list before initial inspections.
2. **Target pests:** Focus guidance on mice and pest-proofing.
3. **Plan summer:** Run extra hygiene reminders before July to October.
4. **Support groups:** Offer translated material to higher-scoring cuisine groups.

## Excel workbook
`excel/restaurant-inspection-analysis.xlsx` holds a summary of rate gaps, factor breakdowns with charts, a risk matrix and a what-if scenario with editable assumptions.

## Limitations
- An extract, not the full inspection history.
- Visits after a 14+ score are often re-inspections, which likely explains their lower rate.
- A higher score after many visits can reflect who gets revisited.
- Associations only; cuisine differences are not causes.

## How to reproduce
1. In [DB Browser for SQLite](https://sqlitebrowser.org), import every CSV in `data/` as a table with the same name (column names in first line).
2. Run the files in `sql/` in order, writing changes after script 02.
3. Follow [the Power BI guide](powerbi/BUILD_GUIDE.md) and [the Tableau guide](tableau/BUILD_GUIDE.md).

## Repository structure
```
├── data/        source tables
├── sql/         quality checks, data model, analysis
├── excel/       KPI workbook and scenario
├── powerbi/     model tables, DAX, theme, guide
├── tableau/     extract and guide
├── images/      banner, diagrams, previews
└── docs/        data dictionary
```

## Data credit
New York City Department of Health and Mental Hygiene, via NYC Open Data and TidyTuesday.
