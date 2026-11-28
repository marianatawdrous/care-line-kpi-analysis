Care Line KPI Analysis
A Power BI dashboard and SQL analysis built on a synthetic dataset. It is not real company data. All targets, prices and volumes are invented.
Dataset
Daily care-line data for January–October 2026: 3 countries (UAE, Iraq, Kuwait), 5 agents and 8 products. The Excel file has 7 sheets (4 dimension tables and 3 fact tables). The Power BI model adds a calculated month table.
Power BI dashboard (3 pages)
Executive overview: target achievement by country and KPI, colour-coded (green 100% or more, amber 90–99%, red below 90%).
UAE and Iraq calls: conversion and retention against monthly targets, line-issue days and conversions by agent.
Kuwait sales: delivered sales against target, cancellation rate by month and sales by product.
Techniques: star schema, DAX measures, a calculated month table, conditional formatting, slicers.
SQL analysis
Six queries in `Care_Line_KPI_SQL_Queries.sql`: achievement by country, Iraq monthly performance, line-issue days, Kuwait sales against target, cancellation rate and sales by product. They use joins, aggregation, CTEs and conditional counts. The results reconcile with the dashboard.
Files
`Care_Line_KPI_Dashboard.pbix` – Power BI report
`Care_Line_KPI_Dashboard.pdf` – PDF export of the report
`Care_Line_KPI_SQL_Queries.sql` – SQL queries
`Care_Line_KPI_Mock_Data.xlsx` – synthetic dataset
Tools
Power BI, DAX, SQL, Excel.
