# Executive Summary: Late Deliveries and Customer Satisfaction at Olist

**Prepared for:** Head of Logistics and Customer Experience  
**Prepared by:** Alice Mungai, junior data analyst (PLP Data Analytics Capstone)  
**Data:** Olist Brazilian E-Commerce Public Dataset, 99,441 orders, September 2016 to October 2018

## 1. Big Idea

Delivering late is the single clearest way Olist loses customer goodwill, and the problem is concentrated: a few states and a few peak months account for a disproportionate share of late orders. Fixing those places first is the cheapest way to lift customer satisfaction.

## 2. Key Findings

- **Most orders arrive on time.** Of 96,478 delivered orders, **6.77%** arrive after the promised date; the average delivery takes **12.56 days**. The average review score is **4.09 out of 5**.
- **Late delivery sharply lowers ratings.** Late orders average **2.27** stars against **4.29** for on-time orders. A Mann-Whitney U test confirms the difference is not chance (p < 0.001) and the effect is **large** (rank-biserial correlation -0.64): a random late review beats a random on-time review only about 18% of the time. In addition, **62.4%** of late orders get 1 or 2 stars, against **9.3%** of on-time orders.
- **Lateness is concentrated by place.** The three worst states, **AL, MA, SE**, have a combined late rate of **18.0%**, against **6.77%** nationally.
- **Lateness is concentrated in time.** The late rate peaked in **March 2018 (19.0% late)**, against a national average of 6.77%.
- **Context.** Item revenue is about R$13.59 million; health and beauty is the top category (R$1.26 million) and credit cards are the main payment method.

## 3. Recommendations

1. **Run a delivery-reliability programme in AL, MA, SE first.** Target: bring their late rate down to the national rate (6.77%) within two quarters. In this dataset that would have avoided about **162** late orders.
2. **Protect peak periods.** Before the next peak, add buffer days to delivery estimates and agree extra carrier capacity for the weeks that matched March 2018 (19.0% late). Target: peak-month late rate no higher than the annual average.
3. **Send proactive delay notifications.** When an order is projected to miss its date, tell the customer early and give a new date. Target: reduce the share of 1 and 2 star reviews among late orders from 62.4%.
4. **Monitor late rate and review score together** on one dashboard, by state and month, with an alert when a state's late rate passes twice the national rate.

## 4. Business Impact

If the link between lateness and low ratings were fully causal, recommendation 1 alone would raise Olist's average review score by up to **0.003 points** and remove roughly 162 low-rated experiences. This is an **upper bound**, not a forecast: some of the low ratings would come from other causes. The analysis contains no cost data, so the programme itself is not costed and its return on investment still has to be estimated.

## 5. Limitations

- **Association, not proof of cause.** The data is observational; late orders may also differ in product, seller or size. The test shows a strong link, not that lateness alone causes the low scores.
- **Review bias.** Only customers who chose to review are included, and unhappy customers may be more likely to write one.
- **Missing data.** Orders with no delivery date are excluded from delivery measures; states with fewer than 200 delivered orders are excluded from state comparisons.
- **Old data.** The data covers 2016 to 2018 in Brazil and may not reflect Olist today or other markets, including Kenya.
- **No cost or carrier data.** We cannot say whether delays come from sellers, carriers or the promised dates being too tight, so recommendation 1 starts with diagnosis in the worst states.
- **Privacy.** Customer and seller IDs were pseudonymised and sensitive fields removed; all results are aggregates (see `data/README.md`).
