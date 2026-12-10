# Dataset Documentation

## 1. Data Source

**Dataset:** Brazilian E-Commerce Public Dataset by Olist

**Source:** Kaggle

**Download link:** https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

**Publisher:** Olist

**Date accessed:** 9 December 2026

The dataset contains nine CSV files covering customers, orders, order items, payments, reviews, products, sellers, geolocation and product category translations.

## 2. Licence and Usage

The dataset is distributed under the Creative Commons Attribution-NonCommercial-ShareAlike 4.0 International licence (CC BY-NC-SA 4.0).

This project uses the dataset for educational and non-commercial purposes.

Any redistribution or adaptation must comply with the licence requirements, including attribution, non-commercial use and share-alike conditions.

## 3. Data Storage

The project separates original datasets from cleaned datasets:

- `data/olist/` — original downloaded CSV files.
- `data/processed/olist/` — cleaned datasets used for analysis.

Original datasets are preserved without modification.

## 4. Download Instructions

The original dataset can be downloaded from:

https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

Download and extract the nine CSV files into:

`data/olist/`

The notebooks use the cleaned copies stored in `data/processed/olist/`.

Large raw files may be excluded from GitHub. Users should download them directly from the original Kaggle source.

## 5. Ethics and Privacy Statement

The dataset contains customer and seller identifiers, geographic information and transaction-related records.

### Personal and potentially sensitive fields

Examples include:

- `customer_id` and `customer_unique_id`
- `seller_id`
- Customer and seller ZIP/postcode prefixes
- Latitude and longitude coordinates
- Order identifiers and transaction details
- Customer review text

These fields can create privacy risks if combined or published without care.

### Data protection measures

- Original customer and seller identifiers are retained only where needed for internal analysis and joins.
- Raw personal identifiers are not intentionally displayed in published reports.
- Seller and customer identifiers are excluded from public visualisations unless necessary and appropriately anonymised.
- Precise geographic coordinates are not published in reports or dashboards.
- Review text is not reproduced publicly.
- Published results focus on aggregated business metrics rather than individual transactions.

### Ethical limitations

Although the dataset is publicly available, public availability does not remove privacy responsibilities.

The project does not attempt to identify customers or sellers.

The dataset represents historical Brazilian e-commerce activity. Findings should not automatically be generalised to other countries or current business conditions.

