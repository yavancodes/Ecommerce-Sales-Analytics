# E-Commerce Sales & Customer Analytics
# Simple analysis using pandas and matplotlib

import pandas as pd
import matplotlib.pyplot as plt

# 1. Load the dataset
df = pd.read_csv("ecommerce_sales (1).csv")
df["Order_Date"] = pd.to_datetime(df["Order_Date"])

# 2. Basic data check
print("Dataset shape:", df.shape)
print("\nMissing values:\n", df.isnull().sum())
print("\nTotal orders:", df["Order_ID"].nunique())
print("Unique customers:", df["Customer_ID"].nunique())

# 3. Create assumed profit (30% margin)
# The original CSV does not contain a Profit column.
df["Profit"] = df["Sales"] * 0.30

# 4. KPI calculations
total_sales = df["Sales"].sum()
total_profit = df["Profit"].sum()
total_orders = df["Order_ID"].nunique()
total_quantity = df["Quantity"].sum()
unique_customers = df["Customer_ID"].nunique()
average_order_value = total_sales / total_orders
average_discount = df["Discount_Percent"].mean()

print("\n--- KEY PERFORMANCE INDICATORS ---")
print(f"Total Sales: Rs. {total_sales:,.2f}")
print(f"Assumed Profit (30%): Rs. {total_profit:,.2f}")
print(f"Total Orders: {total_orders}")
print(f"Total Quantity: {total_quantity}")
print(f"Unique Customers: {unique_customers}")
print(f"Average Order Value: Rs. {average_order_value:,.2f}")
print(f"Average Discount: {average_discount:.2f}%")

# 5. Sales by city
city_sales = df.groupby("City")["Sales"].sum().sort_values(ascending=False)
print("\nSales by City:\n", city_sales)

# 6. Sales by category
category_sales = df.groupby("Category")["Sales"].sum().sort_values(ascending=False)
print("\nSales by Category:\n", category_sales)

# 7. Monthly sales
df["Month"] = df["Order_Date"].dt.to_period("M").astype(str)
monthly_sales = df.groupby("Month")["Sales"].sum()
print("\nMonthly Sales:\n", monthly_sales)

# 8. Top 10 customers
top_customers = df.groupby("Customer_ID")["Sales"].sum().sort_values(ascending=False).head(10)
print("\nTop 10 Customers:\n", top_customers)

# 9. Save analysis results
city_sales.to_csv("sales_by_city.csv")
category_sales.to_csv("sales_by_category.csv")
monthly_sales.to_csv("monthly_sales.csv")
top_customers.to_csv("top_10_customers.csv")

# 10. Create charts
plt.figure(figsize=(8, 5))
city_sales.plot(kind="bar")
plt.title("Sales by City")
plt.xlabel("City")
plt.ylabel("Sales (INR)")
plt.tight_layout()
plt.savefig("sales_by_city.png")
plt.show()

plt.figure(figsize=(8, 5))
monthly_sales.plot(kind="line", marker="o")
plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Sales (INR)")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig("monthly_sales_trend.png")
plt.show()

plt.figure(figsize=(8, 5))
category_sales.plot(kind="bar")
plt.title("Sales by Product Category")
plt.xlabel("Category")
plt.ylabel("Sales (INR)")
plt.tight_layout()
plt.savefig("sales_by_category.png")
plt.show()
