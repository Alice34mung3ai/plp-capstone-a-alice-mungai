# Brazilian E-Commerce Performance Analysis
### PLP Data Analytics Capstone
**Presented by:** Alice Mungai

---

## Slide 1: Introduction

**Project:** Brazilian E-Commerce Performance Analysis

**Dataset:** Brazilian E-Commerce Public Dataset by Olist.

**Objective:** Analyse sales performance, delivery efficiency and customer satisfaction to identify business improvement opportunities.

**Tools:** Python, Pandas, SQL, SQLite, Matplotlib and SciPy.

---

## Slide 2: Business Problem

E-commerce businesses need to understand:

- Which product categories generate the most revenue?
- Which payment methods contribute most to payment value?
- How efficiently are orders delivered?
- How does delivery performance relate to customer satisfaction?

**Goal:** Turn historical transaction data into practical business recommendations.

---

## Slide 3: Data Preparation

The project used nine related datasets covering customers, orders, products, sellers, payments, reviews and other information.

Data preparation included:

- Auditing six data-quality dimensions.
- Handling missing and invalid values.
- Removing exact duplicate records where appropriate.
- Preserving repeated review IDs linked to different orders.
- Saving cleaned datasets and a cleaning log in SQLite.

---

## Slide 4: Overall Business Performance

| KPI | Result |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Item revenue | R$13.59 million |
| Average review score | 4.09/5 |

**Finding:** The dataset contains substantial order activity and generally positive customer ratings.

---

## Slide 5: Product and Payment Insights

**Product performance**
- Health and beauty was the highest-revenue category.
- Category item revenue was approximately R$1.26 million.

**Payment performance**
- Credit cards were the most frequently recorded payment method.
- Credit card payment value was approximately R$12.54 million.

**Business implication:** Category and payment trends can support sales planning and payment-service decisions.

---

## Slide 6: Delivery Performance

- Average delivery time: 12.56 days.
- Late delivery rate: 6.77%.
- Delivery times varied across customer states.

**Recommendation:** Investigate delivery delays by region and improve logistics planning and customer communication.

---

## Slide 7: Delivery and Customer Satisfaction

| Delivery group | Average review |
|---|---:|
| Late | 2.27/5 |
| On time or early | 4.29/5 |

A Mann–Whitney U test found a statistically significant difference in review-score distributions (p < 0.001).

**Key insight:** Late deliveries are strongly associated with lower customer ratings.

---

## Slide 8: Recommendations and Conclusion

**Recommended actions**
1. Investigate the causes of late deliveries.
2. Improve logistics in slower regions.
3. Notify customers proactively about delays.
4. Monitor delivery and review KPIs.
5. Use category performance to guide business decisions.

**Conclusion:** Delivery reliability is an important area for improvement, while sales and payment insights can support better business decisions.

**Limitation:** This is historical observational data from 2016–2018. Statistical association does not prove causation.

**Thank you.**

