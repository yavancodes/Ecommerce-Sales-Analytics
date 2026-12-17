<div align="center">

# E-Commerce Sales & Customer Analytics

### Turning Sales Data into Business Insights with Excel, Python, SQL & Power BI

<p>
  <img src="https://img.shields.io/badge/Excel-Analysis-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white" alt="Excel">
  <img src="https://img.shields.io/badge/Python-Pandas%20%7C%20Matplotlib-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python">
  <img src="https://img.shields.io/badge/SQL-MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white" alt="SQL">
  <img src="https://img.shields.io/badge/Power_BI-Dashboard-F2C811?style=for-the-badge&logo=powerbi&logoColor=black" alt="Power BI">
</p>

</div>

---

## Project Overview

This project explores e-commerce sales and customer data to understand business performance. It covers data checking, cleaning, KPI calculations, sales analysis, customer analysis, SQL queries, and interactive Power BI dashboards.

The goal is to answer practical business questions:

- How much revenue did the business generate?
- Which cities and product categories contribute the most sales?
- How are sales changing month by month?
- Who are the top customers by revenue?
- What is the order-status distribution?
- How do discounts and payment methods relate to sales?

## Power BI Dashboards

### 1. Main Dashboard

![E-Commerce Main Dashboard](Main_Dashboard.png)

### 2. Product & Customer Analysis

![Product and Customer Analysis Dashboard](Analysis_Dashboard.png)

---

## Key Business Metrics

| KPI | Result |
|---|---:|
| Total Revenue | ₹1,956,847.50 |
| Total Orders | 120 |
| Total Quantity Sold | 282 |
| Unique Customers | 48 |
| Average Order Value | ₹16,307.06 |
| Average Discount | 7.00% |
| Cities Covered | 6 |
| Product Categories | 4 |
| Products | 10 |

> **Profit calculation note:** The original dataset does not contain a Profit column. The dashboard's profit figure is estimated using an assumed 30% profit margin on Sales. It is labelled as **Assumed Profit**, not actual business profit. The ₹2,500,000 sales target used in the dashboard is an illustrative target, not a value from the source dataset.

## Dataset Details

- **Records:** 120 rows
- **Columns:** 12
- **Date range:** 2025
- **Missing values:** 0 in the supplied CSV

### Dataset Columns

`Order_ID`, `Order_Date`, `Customer_ID`, `City`, `Product`, `Category`, `Quantity`, `Unit_Price`, `Discount_Percent`, `Sales`, `Payment_Method`, `Order_Status`

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Microsoft Excel | Data review, KPI summary and analysis |
| Python | Data analysis and chart generation |
| Pandas | Data loading, grouping and calculations |
| Matplotlib | Data visualization |
| MySQL | SQL queries and business analysis |
| Power BI | Interactive dashboards and DAX measures |

## Analysis Performed

1. **Sales Performance** – Total revenue, order quantity and average order value.
2. **City Analysis** – Revenue and order performance across cities.
3. **Category Analysis** – Sales and average discount by product category.
4. **Monthly Trend** – Month-wise revenue and estimated profit trend.
5. **Customer Analysis** – Unique customers and top 10 customers by revenue.
6. **Order Analysis** – Delivered, shipped, cancelled and returned orders.
7. **Payment Analysis** – Orders and revenue by payment method.
8. **Product Analysis** – Quantity sold and revenue by product.

## Repository Files

| File | Description |
|---|---|
| `ecommerce_sales (1).csv` | Original dataset |
| `ecommerce_sales_cleaned.csv` | Cleaned dataset with derived analysis fields |
| `Ecommerce_Sales_Analysis.xlsx` | Excel workbook with raw data, cleaned data, KPI summary and analysis sheets |
| `ecommerce_sales_analysis.py` | Python analysis script |
| `ecommerce_sales_analysis.sql` | MySQL table structure and analysis queries |
| `DAX_Measures.txt` | DAX measures used in Power BI |
| `Power_BI_Dashboard_Guide.md` | Dashboard layout and visual guide |
| `Main_Dashboard.png` | Main dashboard screenshot |
| `Analysis_Dashboard.png` | Analysis dashboard screenshot |
| `requirements.txt` | Required Python libraries |
| `Ecommerce-Sales-Dashboard.pbix` | Power BI report file, if included in the repository |

## Run the Python Analysis

**1. Clone the repository**

```bash
git clone https://github.com/yavancodes/E-Commerce-Sales-Customer-Analytics.git
```

**2. Open the project folder**

```bash
cd E-Commerce-Sales-Customer-Analytics
```

**3. Install the required libraries**

```bash
pip install -r requirements.txt
```

**4. Run the Python file**

```bash
python ecommerce_sales_analysis.py
```

The script prints key metrics and analysis results, saves summary CSV files, and creates charts.

## Run the SQL Analysis

1. Open MySQL Workbench.
2. Run `ecommerce_sales_analysis.sql` to create the database and table.
3. Import the original CSV into the `ecommerce_sales` table.
4. Execute the analysis queries to explore sales, cities, categories, customers, products, order status and payment methods.

## Excel Workbook Sheets

- **Raw Data** – Original source records.
- **Cleaned Data** – Prepared data with derived fields.
- **KPI Summary** – Main business metrics.
- **City Analysis** – City-wise performance.
- **Category Analysis** – Category-wise performance.
- **Monthly Analysis** – Month-wise sales and assumed profit.
- **Customer Analysis** – Customer revenue and order count.

## Key Learning Outcomes

- Working with a real-world style sales dataset.
- Checking data quality and preparing data for analysis.
- Using Excel formulas, summaries and charts.
- Performing data analysis with Python and Pandas.
- Writing SQL queries with `GROUP BY`, aggregate functions, filtering and sorting.
- Creating Power BI dashboards and DAX measures.
- Presenting business metrics in a clear and understandable way.

---

## Author

**Yavan Sakhare**

- GitHub: [@yavancodes](https://github.com/yavancodes)
- LinkedIn: [Yavan Sakhare](https://www.linkedin.com/in/yavansakhare620/)

---

<div align="center">

**Thanks for visiting this project!**

</div>
