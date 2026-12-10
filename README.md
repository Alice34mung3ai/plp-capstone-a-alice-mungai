# Brazilian E-Commerce Performance Analysis

**Author:** Alice Mungai  
**Programme:** Power Learn Project (PLP) — Data Analytics  
**Project Type:** Data Analytics Capstone  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist

---

## 1. Project Overview

This project analyses the Brazilian E-Commerce Public Dataset by Olist to evaluate business performance, delivery efficiency, product category performance, payment behaviour and customer satisfaction.

The objective is to transform historical e-commerce data into meaningful business insights and practical recommendations using Python, SQL and statistical analysis.

**Main business question:**

How can an e-commerce business improve sales performance, delivery efficiency and customer satisfaction through data-driven decisions?

## 2. Project Objectives

- Analyse order volume and revenue trends.
- Evaluate delivery performance and identify delays.
- Identify high-revenue product categories and sellers.
- Examine customer reviews and payment behaviour.
- Develop business KPIs and recommendations.
- Apply data cleaning, exploratory analysis, SQL and statistical testing.

## 3. Key Business Findings

| Business Metric | Result |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Total item revenue | R$13,591,643.70 |
| Average delivery time | 12.56 days |
| Late delivery rate | 6.77% |
| Average review score | 4.09/5 |
| Highest-revenue category | Health & Beauty |
| Highest-revenue category sales | R$1,258,681.34 |
| Leading payment method | Credit card |
| Credit card payment value | R$12,542,084.19 |

### Additional Insights

- November 2017 recorded the highest order volume, with 7,544 orders.
- Delivery times varied considerably across Brazilian states.
- Late deliveries had an average customer review score of 2.27/5, compared with 4.29/5 for orders delivered on time or early.
- A Mann–Whitney U test found a statistically significant difference in review-score distributions between delivery groups (p < 0.001).
- Credit cards accounted for the largest recorded payment value.

**Important interpretation:** The statistical result indicates an association between delivery performance and customer satisfaction. It does not establish causation.

## 4. Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- SciPy
- SQLite
- SQL
- Jupyter Notebook
- Excel
- Git and GitHub

## 5. Data Preparation

The project uses nine related datasets covering:

- Customers
- Geolocation
- Orders
- Order items
- Payments
- Reviews
- Products
- Sellers
- Product category translations

Data quality was evaluated across six dimensions:

1. Completeness
2. Uniqueness
3. Validity
4. Consistency
5. Accuracy
6. Timeliness

The cleaning process included date conversion, duplicate handling, invalid value treatment and documentation through a reusable cleaning function and cleaning log.

Repeated review IDs associated with different orders were preserved rather than incorrectly removed.

Cleaned datasets and the cleaning log were loaded into an SQLite database for analysis.

## 6. Repository Structure

```text
plp-capstone-A-alice-mungai/
│
├── data/
│   ├── olist/
│   ├── processed/
│   └── README.md
│
├── notebooks/
│   ├── 01_cleaning.ipynb
│   ├── 01_olist_data_understanding.ipynb
│   ├── 02_eda.ipynb
│   ├── 02_olist_data_cleaning.ipynb
│   └── 03_analysis.ipynb
│
├── src/
│   └── cleaning.py
│
├── sql/
│   └── queries.sql
│
├── reports/
│   ├── executive_summary.md
│   ├── executive_summary.pdf
│   ├── visual_report.md
│   ├── visual_report.pdf
│   ├── slides.md
│   ├── slides.pdf
│   └── stakeholder_summary.xlsx
│
├── outputs/
├── .gitignore
├── README.md
└── requirements.txt
```

**Note:** Raw and processed datasets are excluded from GitHub. Follow `data/README.md` to obtain the dataset and prepare the project locally.

## 7. How to Run the Project

### Prerequisites

- Python 3.10 or later
- Git
- Jupyter Notebook or JupyterLab

### Step 1: Clone the repository

```bash
git clone https://github.com/Alice34mung3ai/plp-capstone-a-alice-mungai.git
cd plp-capstone-a-alice-mungai
```

### Step 2: Create a virtual environment

```bash
python -m venv .venv
```

Activate it on Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

### Step 3: Install dependencies

```bash
pip install -r requirements.txt
```

### Step 4: Download the dataset

Follow the instructions in `data/README.md` to download the Olist dataset and place the original CSV files in:

```text
data/olist/
```

### Step 5: Run the notebooks

Launch Jupyter:

```bash
jupyter notebook
```

Run the notebooks in this order:

1. `01_cleaning.ipynb` — data quality audit, cleaning and SQLite database creation.
2. `02_eda.ipynb` — exploratory data analysis and visualisations.
3. `03_analysis.ipynb` — SQL analysis, KPI scorecard and statistical testing.

## 8. Project Reports and Deliverables

The following reports are available in the `reports/` folder:

- **Executive Summary:** `executive_summary.pdf` — business problem, key findings, recommendations and limitations.
- **Visual Report:** `visual_report.pdf` — key performance indicators and analytical visualisations.
- **Presentation:** `slides.pdf` — eight-slide capstone presentation.
- **Stakeholder Workbook:** `stakeholder_summary.xlsx` — filterable KPI and business analysis tables.

Editable Markdown versions of the executive summary, visual report and presentation are also included.

## 9. Business Recommendations

Based on the analysis, the following actions are recommended:

1. Investigate the operational causes of late deliveries.
2. Improve logistics planning in regions with longer delivery times.
3. Notify customers proactively when orders experience delays.
4. Monitor delivery performance and customer review KPIs together.
5. Use product category revenue trends to guide sales and inventory planning.
6. Continue monitoring payment method performance to support payment-service decisions.

## 10. Limitations

- The dataset represents historical Brazilian e-commerce activity from 2016–2018.
- The results may not reflect current e-commerce conditions.
- Some records contain missing information and were excluded from calculations where necessary.
- Payment records are not equivalent to unique orders because an order can have multiple payment records.
- The analysis is observational; statistical association does not prove causation.
- Findings should not be interpreted as representing the Kenyan e-commerce market.

## 11. Dataset Source and Attribution

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

**Source:** Kaggle  
https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

**Licence:** CC BY-NC-SA 4.0

The dataset is used for educational and non-commercial analysis. Attribution and the applicable licence conditions must be respected.

The geographical scope of this project is Brazil, not Kenya.

For further information about data access, licensing and privacy considerations, see `data/README.md`.

## 12. Author

**Alice Mungai**  
Power Learn Project (PLP) — Data Analytics

GitHub: https://github.com/Alice34mung3ai

**Project Repository:**  
https://github.com/Alice34mung3ai/plp-capstone-a-alice-mungai
