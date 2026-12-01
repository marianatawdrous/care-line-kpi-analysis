# Data dictionary

All data is synthetic. Date range: 1 January to 31 October 2026 (actuals); targets cover 12 months.

| Table | Type | Rows | Columns | Description |
|---|---|---|---|---|
| DimDate | Dimension | 365 | Date, Year, MonthNo, Month, Weekday, IsWeekend | One row per day of 2026. Marked as the date table. |
| DimCountry | Dimension | 3 | Country, Currency, KPI_Type | UAE, Iraq and Kuwait. UAE and Iraq track conversion and retention; Kuwait tracks home-delivery sales. |
| DimAgent | Dimension | 5 | Agent, Team | Agents 1 to 3 in the Gulf team; Agents 4 and 5 in the Iraq team. |
| DimProduct | Dimension | 8 | ProductID, Product, Category, ASP_USD, Price_KWD | Product list with invented average selling price in USD and price in KWD. |
| DimMonth | Calculated dimension (Power BI) | 12 | MonthNo, Month | Created with DAX. Links monthly targets to daily data. Month sorts by MonthNo. |
| FactDailyCalls | Fact | 520 | Date, Country, Agent, Conversions, Retentions, LineIssueFlag | Daily call results by country and agent. LineIssueFlag marks days with a line problem. |
| FactKuwaitOrders | Fact | 517 | OrderID, Date, Agent, ProductID, Quantity, Sales_USD, Sales_KWD, Status | One row per order. Status is Delivered or Cancelled. |
| FactTargets | Fact | 60 | Country, MonthNo, KPI, Target | Monthly targets: Conversion and Retention for UAE and Iraq, Sales USD for Kuwait. |

## Relationships
| From (many side) | To (one side) |
|---|---|
| FactDailyCalls[Date] | DimDate[Date] |
| FactDailyCalls[Country] | DimCountry[Country] |
| FactDailyCalls[Agent] | DimAgent[Agent] |
| FactKuwaitOrders[Date] | DimDate[Date] |
| FactKuwaitOrders[Agent] | DimAgent[Agent] |
| FactKuwaitOrders[ProductID] | DimProduct[ProductID] |
| FactTargets[Country] | DimCountry[Country] |
| FactTargets[MonthNo] | DimMonth[MonthNo] |
| DimDate[MonthNo] | DimMonth[MonthNo] |

All relationships are many-to-one with a single filter direction, from the one side to the many side.
