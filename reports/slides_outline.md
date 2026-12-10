# Slides Outline, Presentation Script and Panel Q&A

Deck: `reports/slides.pdf` (9 slides; source text in `reports/slides.md`).
Structure: **7-minute story (slides 1 to 8)** + **3-minute code walk-through (slide 9)**.

## 1. One-line outline per slide

| # | Slide | One-line message | Time |
|---|---|---|---|
| 1 | The question | Where and when do late deliveries happen, and what do they cost in satisfaction? | 0:45 |
| 2 | Why it matters | Most orders are fine, so a concentrated problem is easy to miss; five questions guided the work. | 0:45 |
| 3 | Data and preparation | Nine tables, six-dimension audit, logged cleaning, privacy controls, SQLite. | 0:45 |
| 4 | The big picture | 6.77% late, 12.56 days, 4.09 stars: sales are healthy, satisfaction is the risk. | 0:45 |
| 5 | Where and when | A few states and peak months carry the late deliveries. | 1:15 |
| 6 | Effect on reviews | Late orders score about two stars lower; the effect is large, not just significant. | 1:15 |
| 7 | Recommendations | Fix the worst states, protect peaks, warn customers, monitor on a dashboard. | 1:00 |
| 8 | Impact and limits | Up to +0.003 review points (upper bound); association, not proof of cause. | 0:30 |
| 9 | Code walk-through | Cleaning function, SQL, statistics: reproducible from a fresh clone. | 3:00 |

## 2. Seven-minute story (speaker script)

**Slide 1 (0:45).** "Olist is a Brazilian marketplace. The head of logistics has limited budget and asked me one thing: where and when do late deliveries happen, and what do they cost in customer satisfaction? The decision is which states and periods to fix first."

**Slide 2 (0:45).** "Only 6.77% of orders arrive late, so on average everything looks fine. I asked five questions: how late, how much late hurts reviews, which states, which months, and how much we could recover."

**Slide 3 (0:45).** "I audited nine tables on six quality dimensions and logged every cleaning step. Customer and seller IDs are pseudonymised; ZIP codes, coordinates and review text were removed, and I publish only aggregates."

**Slide 4 (0:45).** "Of 96,478 delivered orders, 6.77% are late; delivery averages 12.56 days; the average review is 4.09. Revenue is R$13.59 million. Sales are not the issue; satisfaction is the risk."

**Slide 5 (1:15).** "Lateness is concentrated. AL, MA, SE have a combined late rate of 18.0%, against 6.77% nationally, and the rate peaked in March 2018 (19.0% late). So the problem is *where* and *when*, not everywhere."

**Slide 6 (1:15).** "Late orders average 2.27 stars against 4.29 for on-time orders, and 62.4% of late orders get one or two stars versus 9.3%. A Mann-Whitney test gives p below 0.001, but with 96,000 reviews that is expected, so I also report effect size: rank-biserial -0.64, a large effect. This is an association; I cannot prove lateness is the only cause."

**Slide 7 (1:00).** "First, bring AL, MA, SE to the national rate within two quarters, about 162 fewer late orders. Second, add buffers and carrier capacity before peaks. Third, tell customers early when an order will be late. Fourth, track late rate and review score together on one dashboard."

**Slide 8 (0:30).** "If the link were fully causal, recommendation one adds up to 0.003 review points. That is an upper bound. Limits: observational data, self-selected reviewers, 2016 to 2018, and no cost data. Next step: split delays by seller and carrier and cost the fix."

## 3. Three-minute code walk-through (slide 9)

Have the repository open in the browser or editor.

1. **(0:45) `src/cleaning.py`.** Show `clean_dataframe()`: it returns the clean table and a log row for every step (duplicates, date conversion, invalid values, with counts). Then `apply_privacy_controls()`: salted hashes, dropped columns, removed table, all logged. "Reusable, so any table goes through the same logged steps."
2. **(0:30) `notebooks/01_cleaning.ipynb`.** Scroll the six audit sections, each with its decision, then the cleaning log table and the SQLite load.
3. **(0:45) `sql/queries.sql`.** Show Q5 (JOIN, CTE, GROUP BY with HAVING: late rate by state) and Q6 (window function `RANK() OVER`). Point to the comment above each query stating the question it answers.
4. **(0:45) `notebooks/03_analysis.ipynb`.** Show `pd.read_sql` running Q5, the KPI scorecard definitions, then the hypotheses, the Mann-Whitney result and the effect-size cell.
5. **(0:15) Reproducibility.** "Clone, `pip install -r requirements.txt`, put the Kaggle CSVs in `data/olist/`, run notebooks 01, 02, 03 in order. No absolute paths."

## 4. Likely panel questions and short answers

1. **Why Mann-Whitney and not a t-test?** Review scores are ordinal (1 to 5) and skewed, so ranks are more appropriate than means; the t-test assumes interval data and roughly normal distributions.
2. **Why report an effect size as well as a p-value?** With about 96,000 reviews almost any difference is significant. The rank-biserial correlation (-0.64) shows the difference is also large in practice.
3. **Does late delivery cause the low ratings?** Not proven. This is observational data; late orders may differ in product, seller or size. I call it a strong association and give the upper-bound impact as such.
4. **How did you define "late"?** Delivered order whose delivery *date* is after the estimated delivery *date*. I compare dates because estimates have no time of day; comparing timestamps would wrongly mark same-day afternoon deliveries as late.
5. **What did you do with missing delivery dates?** I kept the orders but excluded them from delivery measures, because inventing a date would bias the late rate. Cleaning decisions are in the cleaning log.
6. **Why exclude states with fewer than 200 orders?** Their rates swing widely on small counts, so ranking them would be misleading, and small groups raise privacy risk.
7. **You kept repeated review IDs. Why?** They belong to different orders, so they are valid reviews, not duplicates; removing them would have deleted real feedback.
8. **Is pseudonymised data anonymous?** No. The salt is public, so the mapping could be rebuilt by someone with the raw data. The protection is that no real IDs, ZIP codes, coordinates or review text are in the repo or outputs, and only aggregates are published.
9. **Why does a 6.77% late rate matter?** Because those orders produce most of the low ratings and the lateness is concentrated in specific states and months, so a targeted fix is cheap compared with a nationwide one.
10. **What would you do next?** Split delays by seller versus carrier, control for product type and freight in a regression, add cost data to estimate return, and test notifications in an A/B trial.
11. **How can I reproduce your results?** Clone the repo, install `requirements.txt`, download the Kaggle CSVs into `data/olist/`, run notebooks 01 to 03 in order; all paths are relative to the project root.
