# Late Deliveries and Customer Satisfaction at Olist
### PLP Data Analytics Capstone
**Presented by:** Alice Mungai

---

## Slide 1: The question

**Where and when do late deliveries happen, and what do they cost in customer satisfaction?**

- Stakeholder: Head of Logistics and Customer Experience
- Decision: which states and periods to fix first
- Data: Olist Brazilian E-Commerce dataset, 99,441 orders, 2016 to 2018

---

## Slide 2: Why it matters

- Most orders arrive on time, so the problem is easy to overlook.
- Five questions guided the work: how late, how much it hurts reviews, which states, which months, how much could be recovered.
- Success = specific states and months named, with a quantified target for each.

---

## Slide 3: Data and preparation

- 9 related tables, audited on 6 quality dimensions (completeness, validity, accuracy, consistency, uniqueness, timeliness).
- Every cleaning step recorded in a cleaning log; clean tables loaded into SQLite.
- Privacy: IDs pseudonymised; ZIP codes, coordinates and review text removed; only aggregates published.

---

## Slide 4: The big picture

| KPI | Result |
|---|---:|
| Delivered orders | 96,478 |
| Late delivery rate | 6.77% |
| Average delivery time | 12.56 days |
| Average review score | 4.09 / 5 |

Revenue (R$13.59M) is healthy; the risk is in satisfaction, not sales.

---

## Slide 5: Where and when deliveries are late

- Worst three states: **AL, MA, SE**, combined late rate **18.0%** vs **6.77%** nationally.
- Peak: **March 2018 (19.0% late)**.
- Chart: late rate by state (worst three highlighted) and by month with 3-month average.

---

## Slide 6: What lateness does to reviews

| Delivery group | Average review | Share of 1 to 2 star reviews |
|---|---:|---:|
| Late | 2.27 | 62.4% |
| On time or early | 4.29 | 9.3% |

Mann-Whitney U: p < 0.001; effect size (rank-biserial) **-0.64**, a **large** effect. A random late review beats a random on-time review only about 18% of the time.

---

## Slide 7: Recommendations

1. **Fix AL, MA, SE first:** bring their late rate to the national 6.77% within two quarters (about 162 fewer late orders).
2. **Protect peaks:** extra buffer days and carrier capacity before periods like March 2018 (19.0% late).
3. **Warn customers early** when an order will miss its date.
4. **One dashboard** tracking late rate and review score by state and month.

---

## Slide 8: Impact and limits

- Upper-bound impact: up to **+0.003** points on the average review score from recommendation 1.
- Association, not proof of cause; reviewers are self-selected.
- 2016 to 2018 Brazil data; no cost data, so the programme is not yet costed.
- Next step: split delays by seller and carrier, then cost the fix.

---

## Slide 9: Code walk-through (3 minutes)

- `src/cleaning.py`: reusable cleaning function, cleaning log, privacy controls.
- `notebooks/01`: six-dimension audit, SQLite load.
- `sql/queries.sql`: nine commented queries (JOIN, HAVING, window functions).
- `notebooks/03`: `pd.read_sql`, KPI scorecard, Mann-Whitney test with effect size.

**Thank you. Questions?**
