# Dashboard Specification: Olist Delivery Reliability

**Tool:** Looker Studio (free)  
**Audience:** Head of Logistics and Customer Experience  
**One-line purpose:** show where and when deliveries are late and what that costs in customer satisfaction.  
**Screenshot:** save the finished dashboard as `reports/dashboard.png` (placeholder, to be added after building).

## 1. Data source setup

1. Open `reports/stakeholder_summary.xlsx` in Excel and upload it to Google Drive, then **open with Google Sheets** (File > Save as Google Sheets).
2. In Looker Studio choose **Create > Report > Google Sheets** and add these tabs as separate data sources:

| Data source | Sheet tab | Grain | Fields |
|---|---|---|---|
| `kpis` | KPI Scorecard | One row per KPI | KPI, Value, Definition |
| `monthly` | Late Rate by Month | One row per purchase month | `month`, `month_date` (set type to **Date**), `delivered_orders`, `late_orders`, `late_rate_pct`, `late_rate_3m_avg` |
| `states` | Late Rate by State | One row per state (200+ orders) | `customer_state`, `delivered_orders`, `late_orders`, `late_rate_pct`, `avg_delivery_days` |
| `reviews` | Review by Delivery | One row per delivery group | `delivery_group`, `reviews`, `avg_review_score`, `pct_low_scores_1_2` |
| `sales` | Monthly Sales | One row per month | `month`, `total_orders`, `total_revenue` |

If a number in a text KPI cell cannot be used as a metric, build the scorecards from the `monthly`, `states` and `reviews` sources using the calculated fields below.

## 2. Metric definitions

| Metric | Definition | Where |
|---|---|---|
| **Late delivery** | A delivered order whose delivery date is after its estimated delivery date (dates compared, not times) | all |
| **Late rate (%)** | late orders / delivered orders with valid dates x 100 | calculated field: `SUM(late_orders) / SUM(delivered_orders)` |
| **Average delivery days** | mean days from purchase to delivery, delivered orders only | `states.avg_delivery_days` |
| **Average review score** | mean review score (1 to 5) | `reviews.avg_review_score` |
| **Low-score share (%)** | share of reviews scoring 1 or 2 | `reviews.pct_low_scores_1_2` |
| **Item revenue (R$)** | sum of item prices, excluding freight | `sales.total_revenue` |

Calculated fields in Looker Studio (use these instead of averaging the pre-computed percentages, which gives wrong results when filtered):

- Late rate (%) = `SUM(late_orders) / SUM(delivered_orders)` formatted as percent
- Orders above national rate = `late_orders - delivered_orders * 0.0677` (replace 0.0677 with the national late rate from the scorecard)

## 3. Layout (1 page, 16:9, top-to-bottom reading order)

```
+---------------------------------------------------------------------------+
| TITLE: Where and when are Olist deliveries late?        [Month range] [State] |
+---------------------------------------------------------------------------+
| KPI 1        | KPI 2          | KPI 3           | KPI 4        | KPI 5     |
| Delivered    | Late rate      | Avg delivery    | Avg review   | Low-score |
| orders       |                | days            | score        | share     |
+---------------------------------------------------------------------------+
| TREND (wide)                          | BREAKDOWN 1                       |
| Late rate by month + 3-month average  | Late rate by state (top 10 bars)  |
+---------------------------------------+-----------------------------------+
| BREAKDOWN 2                           | BREAKDOWN 3                       |
| Avg review score: late vs on time     | Item revenue by month (context)   |
+---------------------------------------------------------------------------+
| Footer: definitions, data source, "2016-2018, Brazil, aggregated data"     |
+---------------------------------------------------------------------------+
```

## 4. Chart specifications

| # | Chart | Type | Dimension | Metric(s) | Sort | One message (use as the chart title) |
|---|---|---|---|---|---|---|
| 1 to 5 | Scorecards | Scorecard | none | Delivered orders; Late rate (%); Average delivery days; Average review score; Low-score share (%) | n/a | KPI label in sentence case, unit shown (%, days, /5) |
| 6 | Trend | Time series (line) | `month_date` | Late rate (%) and `late_rate_3m_avg` | date ascending | "The late rate spikes in peak months" |
| 7 | Breakdown 1 | Horizontal bar | `customer_state` | Late rate (%) | metric descending, 10 rows | "Three states carry the highest late rates" |
| 8 | Breakdown 2 | Bar (2 bars) | `delivery_group` | `avg_review_score` | late first | "Late orders score about two stars lower" |
| 9 | Breakdown 3 | Bar or area | `month_date` | Item revenue (R$) | date ascending | "Revenue grew while reliability lagged" (context) |

## 5. Controls (filters)

- **Date range control** on `month_date`, default: all dates. Applies to the trend, scorecards and revenue chart.
- **Drop-down list** on `customer_state`, multi-select. Applies to the state-level scorecards and the bar chart.

Note: the review-by-delivery data is not split by state or month, so chart 8 does not respond to the filters. Say this in a small caption under the chart.

## 6. Design rules

- **Hierarchy:** headline KPIs first, then the trend, then breakdowns; most important chart (trend) is the largest.
- **One message per chart:** each chart title states its conclusion in plain words.
- **Colour:** one neutral blue (`#9ecae1`) for normal values and one orange (`#d95f02`) only for what needs attention (late, worst states, peak months). Do not use colour for decoration. The same colours are used in the notebook charts.
- **Labels:** every axis titled with its unit (for example "Late deliveries (% of delivered orders)"); data labels on bars; percent and day units on scorecards.
- **Reference line:** add a constant line at the national late rate to charts 6 and 7.
- **Text:** one font, sentence case, minimum 11 pt; no 3D, no pie charts.
- **Privacy:** only aggregated data is loaded; no order, customer or review-text fields.

## 7. Build checklist

- [ ] All five data sources connected and field types set (dates as Date, rates as Number/Percent)
- [ ] Late rate calculated field used for every late-rate chart
- [ ] Filters tested: selecting one state changes the scorecards and the bar chart
- [ ] Axis titles, chart titles and units checked
- [ ] Screenshot saved as `reports/dashboard.png`; link added to the README
