# Retail Sales Analytics

An end-to-end data analytics project analyzing the **Sample Superstore** dataset. Demonstrates the full analytics pipeline: data cleaning, feature engineering, exploratory data analysis, SQL queries, and dashboarding (Power BI).

![Total profit by category: Technology $145.5K, Office Supplies $122.4K, Furniture $18.4K](reports/profit_by_category.png)

![Profit as a share of sales at each discount level: positive up to 20%, negative above it](reports/discount_vs_profit.png)

## Dataset

- **Source**: Sample Superstore (9,994 rows, 13 columns)
- **Cleaned**: 9,977 rows, 20 columns (17 duplicates removed, 7 engineered features added)

## Project Structure

```
Retail-Sales-Analytics/
├── data/
│   ├── raw/               # SampleSuperstore.csv (original)
│   └── cleaned/           # cleaned_sales.csv (processed)
├── notebooks/
│   ├── 01_data_understanding.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_feature_engineering.ipynb
│   └── 04_eda.ipynb
├── sql/
│   ├── create_tables.sql      # PostgreSQL schema
│   ├── import_data.sql        # Data import scripts
│   └── business_queries.sql   # 40 business queries
├── powerbi/
│   └── Sales.pbix             # Power BI dashboard
├── reports/
│   └── business_report.pdf    # Exported PDF report
├── requirements.txt
└── .gitignore
```

## Tools & Libraries

- **Python**: pandas, numpy, matplotlib, seaborn
- **SQL**: PostgreSQL (40 queries: basic → window functions → views)
- **Power BI**: Interactive dashboard with DAX measures

## Key Insights

- **80.6%** of order lines make a profit; **18.7%** lose money
- **Technology** has the highest profit margin (17.4%); **Furniture** the lowest (2.5%), as total profit ÷ total sales
- **West region** leads in sales; **Central region** has the highest loss rate (31.9% of order lines)
- Discounts >20% almost always result in losses
- 10 states are net loss-making

## Getting Started

1. Clone the repo
2. Install dependencies: `pip install -r requirements.txt`
3. Open notebooks in `notebooks/` with Jupyter
4. For SQL: set up PostgreSQL and run scripts in `sql/`
5. Open `powerbi/Sales.pbix` in Power BI Desktop
