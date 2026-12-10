# Visual Report: Brazilian E-Commerce Performance Analysis

**PLP Data Analytics Capstone**  
**Author:** Alice Mungai  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist

---

## 1. Business Performance at a Glance

This analysis examines order volume, revenue, delivery efficiency and customer satisfaction using historical Brazilian e-commerce data.

| KPI | Result |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Total item revenue | R$13,591,643.70 |
| Average review score | 4.09 / 5 |
| Average delivery time | 12.56 days |
| Late delivery rate | 6.77% |

**Key finding:** The dataset contains 99,441 orders, with 96,478 recorded as delivered. Total item revenue was approximately R$13.59 million.

## 2. Product Category Performance

**Top revenue category: Health and Beauty**

Health and beauty generated approximately R$1.26 million in item revenue.

The five highest-revenue categories were:

| Product category | Item revenue |
|---|---:|
| Health and beauty | R$1,258,681.34 |
| Watches and gifts | R$1,205,005.68 |
| Bed, bath and table | R$1,036,988.68 |
| Sports and leisure | R$988,048.97 |
| Computers and accessories | R$911,954.32 |

**Business interpretation:**

These categories are important contributors to sales performance. The business could use this information when planning inventory, promotions and category-specific marketing.

## 3. Payment Method Performance

**Leading payment method: Credit card**

| Payment method | Payment records | Payment value |
|---|---:|---:|
| Credit card | 76,795 | R$12,542,084.19 |
| Boleto | 19,784 | R$2,869,361.27 |
| Voucher | 5,775 | R$379,436.87 |
| Debit card | 1,529 | R$217,989.79 |
| Not defined | 3 | R$0.00 |

Credit cards accounted for the largest number of payment records and the highest recorded payment value.

**Business interpretation:**

Credit cards were the dominant payment method in the dataset. The business should continue monitoring payment preferences and ensure that customers have convenient payment options.

**Data note:** Payment records are not necessarily unique orders because one order can have multiple payment records.

## 4. Delivery Performance

The delivery analysis identified the following results:

- Average delivery time: 12.56 days.
- Late deliveries: 6,534.
- Eligible delivered orders: 96,470.
- Late delivery rate: 6.77%.
- On-time or early delivery rate: 93.23%.

Late delivery is calculated by comparing the calendar date of actual delivery with the estimated delivery date.

**Business interpretation:**

Although most eligible delivered orders arrived on time or early, late deliveries remain an operational concern. Delivery performance also varied across customer states.

The business should investigate the causes of delays and identify regions that need improved logistics planning.

## 5. Delivery Performance and Customer Satisfaction

The analysis compared customer review scores between late deliveries and on-time or early deliveries.

| Delivery group | Number of reviews | Average review score |
|---|---:|---:|
| Late | 6,409 | 2.27 / 5 |
| On time or early | 89,944 | 4.29 / 5 |

**Key finding:**

Customers whose orders arrived on time or early gave substantially higher average ratings than customers whose orders arrived late.

A Mann–Whitney U test was conducted to examine the difference between the review-score distributions.

- U statistic: 104,406,954.
- P-value: below 0.001.
- Significance level: 0.05.

Since the p-value is below 0.05, the null hypothesis was rejected.

**Business interpretation:**

There is a statistically significant difference in review-score distributions between the two delivery groups. Late deliveries are strongly associated with lower customer ratings.

However, this statistical result does not prove that late delivery alone causes lower customer satisfaction. Other factors may also influence reviews.

## 6. Recommendations

Based on the findings, the following actions are recommended:

1. **Improve delivery reliability:** Investigate the causes of late deliveries and identify operational bottlenecks.
2. **Focus on slower regions:** Monitor delivery performance by customer state and improve logistics planning where delivery times are longer.
3. **Improve customer communication:** Notify customers proactively when orders are expected to arrive late.
4. **Monitor customer satisfaction:** Track review scores alongside delivery performance to identify service problems early.
5. **Support strong product categories:** Use category revenue information to inform inventory and marketing decisions.
6. **Monitor business performance:** Maintain a regular KPI scorecard covering revenue, order volume, delivery efficiency and customer satisfaction.

## 7. Expected Business Impact

Implementing these recommendations could help the business:

- Reduce delivery-related customer dissatisfaction.
- Improve delivery planning and operational efficiency.
- Identify regional delivery challenges.
- Make better-informed inventory and marketing decisions.
- Improve customer experience and support customer retention.

These are potential benefits, not measured outcomes of implemented changes.

## 8. Limitations

The analysis has several limitations:

- The dataset contains historical transactions from 2016 to 2018 and may not represent current e-commerce conditions.
- Some recent months are incomplete and should not be interpreted as evidence of declining business performance.
- Missing delivery timestamps affect some calculations.
- The statistical test identifies an association between delivery performance and customer review scores, not proof of causation.
- Payment records may include multiple records for the same order.
- The analysis uses observational data and does not establish the actual impact of implementing the recommendations.

## 9. Tools and Technologies

The project used:

- Python
- Pandas
- NumPy
- Matplotlib
- SciPy
- SQLite
- SQL
- Jupyter Notebook
- Microsoft Excel

## 10. Dataset and Attribution

**Dataset:** Brazilian E-Commerce Public Dataset by Olist  
**Source:** Kaggle  
**Licence:** CC BY-NC-SA 4.0  
**Project:** PLP Data Analytics Capstone  
**Author:** Alice Mungai

The analysis was conducted for educational purposes. Findings are based on the available historical dataset and should be interpreted within its limitations.
