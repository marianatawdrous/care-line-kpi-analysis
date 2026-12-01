-- Care Line KPI analysis (synthetic data, Jan-Oct 2026). Standard SQL; tested in SQLite.
-- Tables: DimDate, DimCountry, DimAgent, DimProduct, FactTargets, FactDailyCalls, FactKuwaitOrders

-- Q1 Conversion achievement by country (Jan-Oct)
SELECT c.Country, a.Actual, t.Target, ROUND(100.0*a.Actual/t.Target,1) AS AchievementPct
FROM (SELECT Country, SUM(Conversions) AS Actual FROM FactDailyCalls GROUP BY Country) a
JOIN (SELECT Country, SUM(Target) AS Target FROM FactTargets
      WHERE KPI='Conversion' AND MonthNo<=10 GROUP BY Country) t ON a.Country=t.Country
JOIN DimCountry c ON c.Country=a.Country;
-- Q2 Iraq monthly conversion vs target
SELECT d.MonthNo, SUM(f.Conversions) AS Actual, t.Target,
       ROUND(100.0*SUM(f.Conversions)/t.Target,1) AS AchievementPct
FROM FactDailyCalls f
JOIN DimDate d ON d.Date=f.Date
JOIN FactTargets t ON t.Country=f.Country AND t.MonthNo=d.MonthNo AND t.KPI='Conversion'
WHERE f.Country='Iraq'
GROUP BY d.MonthNo, t.Target ORDER BY AchievementPct;
-- Q3 Line-issue days by month vs achievement (Iraq)
SELECT d.MonthNo, SUM(f.LineIssueFlag) AS LineIssueDays, SUM(f.Conversions) AS Conversions
FROM FactDailyCalls f JOIN DimDate d ON d.Date=f.Date
WHERE f.Country='Iraq' GROUP BY d.MonthNo ORDER BY LineIssueDays DESC, d.MonthNo;
-- Q4 Kuwait delivered sales vs target
WITH s AS (SELECT d.MonthNo, SUM(o.Sales_USD) AS Delivered
           FROM FactKuwaitOrders o JOIN DimDate d ON d.Date=o.Date
           WHERE o.Status='Delivered' GROUP BY d.MonthNo)
SELECT s.MonthNo, ROUND(s.Delivered,0) AS Delivered, t.Target,
       ROUND(100.0*s.Delivered/t.Target,1) AS AchievementPct
FROM s JOIN FactTargets t ON t.MonthNo=s.MonthNo AND t.Country='Kuwait' AND t.KPI='Sales USD'
WHERE s.MonthNo<=10 ORDER BY s.MonthNo;
-- Q5 Cancellation rate by month
SELECT d.MonthNo, COUNT(*) AS Orders,
       SUM(CASE WHEN o.Status='Cancelled' THEN 1 ELSE 0 END) AS Cancelled,
       ROUND(100.0*SUM(CASE WHEN o.Status='Cancelled' THEN 1 ELSE 0 END)/COUNT(*),1) AS CancelPct
FROM FactKuwaitOrders o JOIN DimDate d ON d.Date=o.Date
GROUP BY d.MonthNo ORDER BY d.MonthNo;
-- Q6 Top products by delivered sales
SELECT p.Product, ROUND(SUM(o.Sales_USD),0) AS Delivered
FROM FactKuwaitOrders o JOIN DimProduct p ON p.ProductID=o.ProductID
WHERE o.Status='Delivered' GROUP BY p.Product ORDER BY Delivered DESC;

-- Q7 Month-on-month change in Kuwait delivered sales (window function: LAG)
WITH m AS (SELECT d.MonthNo, SUM(o.Sales_USD) AS Delivered
           FROM FactKuwaitOrders o JOIN DimDate d ON d.Date=o.Date
           WHERE o.Status='Delivered' GROUP BY d.MonthNo)
SELECT MonthNo, ROUND(Delivered,0) AS Delivered,
       ROUND(Delivered - LAG(Delivered) OVER (ORDER BY MonthNo),0) AS ChangeVsPrevMonth,
       ROUND(100.0*(Delivered - LAG(Delivered) OVER (ORDER BY MonthNo))
             / LAG(Delivered) OVER (ORDER BY MonthNo),1) AS ChangePct
FROM m WHERE MonthNo<=10 ORDER BY MonthNo;
-- Q8 Agent ranking by conversions within each country and month (window function: RANK)
WITH a AS (SELECT f.Country, d.MonthNo, f.Agent, SUM(f.Conversions) AS Conversions
           FROM FactDailyCalls f JOIN DimDate d ON d.Date=f.Date
           GROUP BY f.Country, d.MonthNo, f.Agent)
SELECT Country, MonthNo, Agent, Conversions,
       RANK() OVER (PARTITION BY Country, MonthNo ORDER BY Conversions DESC) AS RankInCountry
FROM a WHERE MonthNo<=3 ORDER BY Country, MonthNo, RankInCountry;

-- Q9 Conversion and retention achievement by month, UAE and Iraq combined (reproduces the page 1 chart)
SELECT d.MonthNo,
       ROUND(100.0*SUM(f.Conversions)/(SELECT SUM(t.Target) FROM FactTargets t
             WHERE t.KPI='Conversion' AND t.MonthNo=d.MonthNo),1) AS ConversionAchievementPct,
       ROUND(100.0*SUM(f.Retentions)/(SELECT SUM(t.Target) FROM FactTargets t
             WHERE t.KPI='Retention' AND t.MonthNo=d.MonthNo),1) AS RetentionAchievementPct
FROM FactDailyCalls f JOIN DimDate d ON d.Date=f.Date
GROUP BY d.MonthNo ORDER BY d.MonthNo;
