# DAX measures

## Calls (UAE and Iraq)
```dax
Conversions = SUM(FactDailyCalls[Conversions])
Retentions = SUM(FactDailyCalls[Retentions])

Conversion Target =
CALCULATE(SUM(FactTargets[Target]), FactTargets[KPI] = "Conversion")

Retention Target =
CALCULATE(SUM(FactTargets[Target]), FactTargets[KPI] = "Retention")

Conversion Achievement % = DIVIDE([Conversions], [Conversion Target])
Retention Achievement % = DIVIDE([Retentions], [Retention Target])
Conversion Variance = [Conversions] - [Conversion Target]
Retention Variance = [Retentions] - [Retention Target]

Line Issue Days =
CALCULATE(COUNTROWS(FactDailyCalls), FactDailyCalls[LineIssueFlag] = TRUE())
```

## Sales (Kuwait)
```dax
Delivered Sales USD =
CALCULATE(SUM(FactKuwaitOrders[Sales_USD]), FactKuwaitOrders[Status] = "Delivered")

Sales Target USD =
CALCULATE(SUM(FactTargets[Target]), FactTargets[KPI] = "Sales USD")

Sales Achievement % = DIVIDE([Delivered Sales USD], [Sales Target USD])
Sales Variance USD = [Delivered Sales USD] - [Sales Target USD]

Total Orders = COUNTROWS(FactKuwaitOrders)
Cancelled Orders =
CALCULATE(COUNTROWS(FactKuwaitOrders), FactKuwaitOrders[Status] = "Cancelled")
Cancellation Rate = DIVIDE([Cancelled Orders], [Total Orders])
```

## Calculated table
```dax
DimMonth =
SELECTCOLUMNS(
    GENERATESERIES(1, 12, 1),
    "MonthNo", [Value],
    "Month", FORMAT(DATE(2026, [Value], 1), "MMM")
)
```

## Where the measures are used
- **Page 1:** the five KPI cards and the achievement matrix use the achievement, cancellation-rate and line-issue measures. The month chart plots Conversion Achievement % and Retention Achievement % by DimMonth[Month] for UAE and Iraq combined.
- **Page 2:** Conversions, targets and Line Issue Days by month, with the Country slicer set to one country at a time.
- **Page 3:** Delivered Sales USD, Sales Target USD, Cancellation Rate and Delivered Sales USD by product.
- On pages 2 and 3, the weakest months are highlighted with a contrasting bar colour.

## Design notes
- `DIVIDE` returns blank instead of an error when the target is zero.
- Targets are stored monthly while actuals are daily, so a shared month table connects them.
- Targets run for 12 months but actuals stop at October, so the report filters on MonthNo of 10 or less.
- Kuwait has targets only at country and month level, so Sales Achievement % is not shown by product.
- Colour rules on the overview matrix: green at 100% or more, amber from 90% to under 100%, red below 90%.
