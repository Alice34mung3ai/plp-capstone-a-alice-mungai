# Olist E-Commerce Business Performance and Delivery Analytics

**Author:** Alice Mungai  
**Programme:** Power Learn Project (PLP) — Data Analytics  
**Dataset:** Brazilian E-Commerce Public Dataset by Olist

## 1. Business Problem

E-commerce businesses need reliable information about sales performance, delivery efficiency, customer satisfaction, payment behaviour and seller operations.

This project analyses Olist's Brazilian e-commerce data to identify operational challenges, uncover business opportunities and develop evidence-based recommendations.

**Main business question:**

How can an e-commerce business improve sales performance, delivery efficiency and seller operations using data?

## 2. Project Objectives

- Analyse order volume and revenue trends.
- Evaluate delivery performance and identify delays.
- Identify high-performing product categories and sellers.
- Examine customer reviews and payment behaviour.
- Develop business KPIs and recommendations.
- Use Python and SQL to transform data into actionable insights.

## 3. Key Findings

The preliminary exploratory analysis identified the following:

| Business metric | Finding |
|---|---:|
| Total orders | 99,441 |
| Delivered orders | 96,478 |
| Average delivery time | 12.09 days |
| Late delivery rate | 6.77% |
| Average review score | 4.09/5 |
| Highest-revenue category | Health & Beauty |
| Leading payment method | Credit card |
| Credit card payment revenue | R$12.54 million |

Additional findings:
- November 2017 recorded the highest order volume.
- Delivery times varied considerably across Brazilian states.
- Higher review scores were associated with deliveries arriving further ahead of estimated dates.

*These are preliminary findings from the exploratory analysis. Final KPI definitions and SQL results will be documented in the completed analysis.*

## 4. Tools and Technologies

- Python
- Pandas
- NumPy
- Matplotlib
- SQLite
- SQL
- Jupyter Notebook
- Excel
- Git and GitHub

## 5. Repository Structure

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
│   ├── 02_eda.ipynb
│   └── 03_analysis.ipynb
│
├── src/
│   └── cleaning.py
│
├── sql/
│   └── queries.sql
│
├── reports/
│   ├── executive_summary.pdf
│   ├── visual_report.pdf
│   ├── slides.pdf
│   └── stakeholder_summary.xlsx
│
├── outputs/
├── README.md
├── requirements.txt
└── .gitignore
```

## 6. How to Run the Project

### Prerequisites

- Python 3.10 or later
- Git
- Jupyter Notebook

### Installation

Clone the repository:

```bash
git clone https://github.com/Alice34mung3ai/plp-capstone-A-alice-mungai.git
cd plp-capstone-A-alice-mungai
```

Create and activate a virtual environment:

```bash
python -m venv .venv
```

On Windows PowerShell:

```powershell
.venv\Scripts\Activate.ps1
```

Install dependencies:

```bash
pip install -r requirements.txt
```

Launch Jupyter Notebook:

```bash
jupyter notebook
```

Open the notebooks in sequence:

1. `01_cleaning.ipynb`
2. `02_eda.ipynb`
3. `03_analysis.ipynb`

Follow the dataset download instructions in `data/README.md` before running the notebooks.

## 7. Dashboard

**Dashboard link:** To be added after dashboard development and publication.

## 8. Dataset and Attribution

Source: Brazilian E-Commerce Public Dataset by Olist.

Kaggle dataset:

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The dataset contains nine CSV files covering customers, orders, order items, payments, reviews, products, sellers, geolocation and product category translations.

The dataset is distributed under the CC BY-NC-SA 4.0 licence. Its attribution, non-commercial and share-alike requirements must be respected.

**Geographical scope:** The dataset represents Brazilian e-commerce activity and does not represent Kenyan transactions.

## 9. Author

**Alice Mungai**  
Power Learn Project (PLP) — Data Analytics

GitHub: https://github.com/Alice34mung3ai
