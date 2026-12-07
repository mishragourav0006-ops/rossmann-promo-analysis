# Rossmann Promotions: Where Do They Pay Off?

**An end-to-end sales analytics project on 1,115 German Rossmann stores (2013–2015), using PostgreSQL, Python and Power BI.**

![Dashboard](images/dashboard.png.png)

---

## Executive summary

Rossmann runs daily promotions across its stores. This project asks a commercial question rather than a forecasting one: **do promotions actually pay off, and where should the promotion budget go?**

**Key findings**

1. **Promotions lift weekday sales by about 39%**, but the effect fades through the week: **+57% on Monday down to +22% on Friday**.
2. The lift comes from two sources: **~20% more customers** and **~16% higher spend per customer**.
3. **The payoff varies enormously between stores.** A typical store gains **~€2,200 extra per promo day** (median), the best gains **€7,216**, and the weakest only **€67** (+2%).
4. **44 of 1,115 stores (4%) gain less than €1,000 per promo day.** Store type b is heavily over-represented: **5 of its 17 stores** are in this group, versus about 1 in 20 stores of type a.
5. **Competitor distance does not matter.** Promo lift is 36–40% whether the nearest competitor is under 500 m or over 10 km away.

**Recommendations**

- **Prioritise promotion budget by extra euros gained, not by % lift.** The two rankings produce very different store lists; large stores with moderate % lift generate the most additional revenue.
- **Review promotions in the 44 weak stores**, starting with type b. Run a controlled pilot (reduce promos in some weak stores, keep them in comparable ones) before cutting budget permanently.
- **Test front-loading promotions earlier in the week**, where the response is strongest.
- **Do not target promotions based on competitor proximity**; the data shows no effect.

---

## Business questions and approach

| # | Question | Method | Answer |
|---|---|---|---|
| 1 | Are the raw averages trustworthy? | Compared averages with and without closed days | Closed days (€0 sales) understate store performance by **17%** (€5,774 vs €6,956). All analysis uses open days only. |
| 2 | Do promo days sell more? | Promo vs non-promo averages | +39% overall, **but misleading**: promos only run Mon–Fri, while the non-promo group includes weekends. |
| 3 | What is the fair promo effect? | Same-weekday comparison | Lift falls from **+57% (Mon)** to **+22% (Fri)**. |
| 4 | Where does the lift come from? | Decomposed sales into customers × spend per customer | **+20% customers** and **+16% spend per customer**, which multiply to roughly +39%. |
| 5 | Does store type matter? | Joined sales with store data | d +42%, c +40%, a +38%, **b only +20%** (only 17 stores, treated with caution). |
| 6 | Which individual stores respond best and worst? | Store-level lift in € and % | Rankings by € and by % differ; top store +€7,216/day, weakest +€67/day. |
| 7 | Does a nearby competitor change the promo effect? | Grouped stores by competitor distance | **No.** 36–40% in every distance group (hypothesis not supported). |
| 8 | Do stores in the long-running Promo2 programme sell more? | Promo2 vs non-Promo2 stores | Promo2 stores sell **11% less** (19% fewer customers, 11% higher spend). This is **correlation, not causation**: stores were not randomly assigned, so weaker stores may have been chosen for Promo2. |

![Promo lift by weekday](images/promo_lift_by_weekday.png)

![Promo lift drivers](images/promo_lift_drivers.png)

![Top vs bottom stores](images/top_bottom_stores.png)

---

## Data quality and analytical decisions

- **Closed days excluded** (`open = 1`): including them distorts averages by 17%.
- **Weekday-only comparisons** for promo effects, because promotions never run on weekends.
- **Group sizes checked before drawing conclusions** (e.g. store type b has only 17 stores; the "unknown competitor distance" group only 3).
- **Base-rate check** applied when a group appears often in a ranking: type a dominates the top 10 simply because it is 54% of all stores, while type b's presence among weak stores is ~25× higher than chance.
- **Two hypotheses tested and rejected** (competitor proximity, Promo2 uplift), and reported as such.

## Limitations

- The data contains **sales, not profit**. Promotions cost money (discounts, marketing), so higher sales do not automatically mean higher profit. A full ROI analysis would need promotion cost data.
- The data covers **2013–2015**; the method applies directly to current data.
- The analysis is **observational**. Store-level differences show where promotions are associated with larger gains; a controlled test would confirm causality.

---

## Tools and skills

- **PostgreSQL** (pgAdmin): data storage, `JOIN`s, `GROUP BY`, conditional aggregation with `CASE WHEN`, subqueries, views
- **Python** (pandas, SQLAlchemy, matplotlib): data loading and cleaning, querying the database, summary statistics, charts
- **Power BI**: interactive dashboard with KPI cards, Top N / Bottom N filters and a store type slicer, built on SQL views

## Repository structure

```
├── 01_load_data.ipynb              # Load Kaggle CSVs into PostgreSQL
├── 02_analysis_charts.ipynb        # Query results, summary stats, charts
├── sql/
│   ├── 01_exploration.sql          # Data quality: closed days
│   ├── 02_promo_analysis.sql       # Promo effect overall, by weekday, decomposition
│   ├── 03_store_type_analysis.sql  # Promo effect by store type (JOIN)
│   ├── 04_store_level_promo.sql    # Best and worst stores (% vs €)
│   ├── 05_competition_analysis.sql # Competitor distance hypothesis
│   ├── 06_promo2_analysis.sql      # Promo2 and correlation vs causation
│   └── 07_powerbi_views.sql        # Views feeding the dashboard
├── images/                         # Charts and dashboard screenshot
├── rossmann_promo_dashboard.pbix   # Power BI dashboard
└── README.md
```

## How to reproduce

1. Download `train.csv` and `store.csv` from the Kaggle competition [Rossmann Store Sales](https://www.kaggle.com/c/rossmann-store-sales/data) into a `data/` folder. (The data is not included here, in line with Kaggle's competition rules.)
2. Create a PostgreSQL database called `rossman`.
3. Run `01_load_data.ipynb` (you will be prompted for your database password).
4. Run the SQL files in `sql/` in order; `07_powerbi_views.sql` creates the views used by the dashboard.
5. Run `02_analysis_charts.ipynb` to reproduce the charts.
6. Open `rossmann_promo_dashboard.pbix` in Power BI Desktop and refresh the data source.

---

**Author:** Gourav Mishra, Munich · MSc Data Science and Business Analytics · 3.5+ Years experience of Finance analyst, now focused on complete Business analytics.
