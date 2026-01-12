import pandas as pd
import matplotlib.pyplot as plt

# Read cleaned sales data
df = pd.read_csv("data/sales_cleaned.csv")

# Show top 5 rows
print(df.head())

# Check rows, columns, and data info
print(df.shape)
print(df.info())

# Check missing values
print(df.isnull().sum())

# Convert ORDERDATE to datetime
df['ORDERDATE'] = pd.to_datetime(df['ORDERDATE'], dayfirst=True, errors='coerce')
print(df['ORDERDATE'].head())
print(df['ORDERDATE'].isnull().sum())

# Monthly sales aggregation
monthly_sales = (
    df.groupby(df['ORDERDATE'].dt.to_period('M'))['SALES']
    .sum()
    .reset_index()
)
print(monthly_sales.head())

# Plot monthly sales trend
plt.figure()
plt.plot(monthly_sales['ORDERDATE'].astype(str), monthly_sales['SALES'])
plt.xticks(rotation=45)
plt.title("Monthly Sales Trend")
plt.xlabel("Month")
plt.ylabel("Sales")
plt.tight_layout()
plt.show()

# Top 5 product lines by sales
top_products = (
    df.groupby('PRODUCTLINE')['SALES']
    .sum()
    .sort_values(ascending=False)
    .head(5)
)

# Plot top product lines
top_products.plot(kind='bar')
plt.title("Top 5 Product Lines by Sales")
plt.ylabel("Sales")
plt.show()
