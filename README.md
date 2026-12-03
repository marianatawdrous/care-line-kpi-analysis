# Care Line KPI Analysis: Power BI Dashboard and SQL

An end-to-end analytics project: data model, DAX measures, a 3-page Power BI report and SQL checks, built to answer a question that call-centre and sales managers ask every month: **are we hitting our targets, and where are we falling short?**

> **All data in this repository is synthetic.** It was generated for portfolio purposes. Targets, prices and volumes are invented and do not represent any real company.

## Dashboard preview

**Page 1: Executive overview.** KPI cards, a colour-coded achievement matrix, and a month-by-month chart of conversion and retention achievement (UAE + Iraq).
![Page 1 - Executive overview](Page%201.png)

**Page 2: UAE and Iraq calls.** Conversions and retentions against target, line-issue days (weakest months highlighted) and conversions by agent.
![Page 2 - UAE and Iraq calls](Page%202.png)

**Page 3: Kuwait sales.** Delivered sales against target, cancellation rate by month (peak month highlighted) and sales by product.
![Page 3 - Kuwait sales](Page%203.png)

A PDF version is in [`Care_Line_KPI_Dashboard.pdf`](Care_Line_KPI_Dashboard.pdf).

## Business questions answered
1. How is each country performing against its monthly targets (conversion, retention, sales)?
2. In which months did Iraq fall furthest short, and did line issues play a part?
3. How do Kuwait's delivered sales and cancellations move over the year, and which products drive sales?

## Key findings and next steps (synthetic data, January to October 2026)
Each dashboard page ends with a short finding and a next step. The table below combines them.

| Finding | Evidence | Next step shown on the dashboard |
|---|---|---|
| No market reached its target | UAE conversion 90.0% and retention 88.2%; Iraq 87.0% and 85.1%; Kuwait sales 89.4%. Iraq retention is furthest below target. | Review Iraq retention first and check the target is realistic |
| Iraq's weakest conversion months coincide with line problems | Lowest in June (74.7%) and January (74.8%); June had 6 line-issue days and January 5. May also had 5. | Investigate line reliability and measure the conversions lost on line-issue days |
| Kuwait sales swing around a rising target | April lowest at 71.9% of target; May 114.7% and August 103.4% above it | Find what drove May and August |
| Cancellations spike in some months | 8.7% overall; March peaked at 15.4% and August was lowest at 1.8% | Record cancellation reasons |
| Two products drive nearly half of Kuwait sales | Paediatric powder 900g and Diabetes-care liquid 200ml: about 47% of delivered sales | Check stock availability of these two products |

These findings describe associations in synthetic data. They do not prove causes.

## Data model
Star schema: **4 dimension tables** (date, country, agent, product) plus a **calculated month table**, and **3 fact tables** (daily calls, Kuwait orders, monthly targets). Relationships are many-to-one, single direction. The month table connects the monthly targets to the daily actuals. See [`Data_Dictionary.md`](Data_Dictionary.md).

## DAX measures
Achievement %, variance, delivered sales, cancellation rate and line-issue days. Full list with formulas and explanations in [`DAX_Measures.md`](DAX_Measures.md).

## SQL analysis
[`Care_Line_KPI_SQL_Queries.sql`](Care_Line_KPI_SQL_Queries.sql) has nine queries: joins, aggregation, CTEs, conditional counts (`CASE WHEN`) and window functions (`LAG`, `RANK`). Queries 1 to 6 and 9 reproduce the dashboard figures to check the Power BI measures, so the two tools reconcile. Queries 7 and 8 use window functions for extra analysis.

## Files
| File | Purpose |
|---|---|
| `Care_Line_KPI_Dashboard.pbix` | Power BI report with data model and measures |
| `Care_Line_KPI_Dashboard.pdf` | PDF export of the three pages |
| `Page 1.png`, `Page 2.png`, `Page 3.png` | Page previews |
| `Care_Line_KPI_Mock_Data.xlsx` | Synthetic source data (7 sheets) |
| `Care_Line_KPI_SQL_Queries.sql` | SQL queries |
| `Data_Dictionary.md` | Tables and columns |
| `DAX_Measures.md` | Measures and formulas |

## How to reproduce
1. Open the `.pbix` in Power BI Desktop. If asked, point the data source at `Care_Line_KPI_Mock_Data.xlsx`.
2. For SQL, load the seven Excel sheets into any SQL database (tested in SQLite) and run the queries.

## Assumptions and limitations
- The dataset is small (520 daily call records and 517 orders) and generated, so findings illustrate the method rather than real performance.
- Actuals run to 31 October 2026, so the report filters out November and December targets.
- Kuwait targets exist only at monthly country level, so sales achievement % is not split by product or agent.
- No cancellation reasons or line-issue causes are included, so those findings are descriptive only.

## Tools
Power BI Desktop, DAX, SQL, Excel (as the source data file).
