import pandas as pd

df = pd.read_excel(
    r"C:\Users\mahes\Downloads\Ecommerce_Sales_Analysis.xlsx.xlsx",
    sheet_name="Sheet1"
)

# Total Sales
print("Total Sales:", df["Sales"].sum())

# Total Profit
print("Total Profit:", df["Profit"].sum())

# Total Orders
print("Total Orders:", df["Order_ID"].count())

# Sales by Category
print("\nSales by Category")
print(df.groupby("Category")["Sales"].sum())

# Profit by Region
print("\nProfit by Region")
print(df.groupby("Region")["Profit"].sum())