import pandas as pd
import matplotlib.pyplot as plt

# load data
df = pd.read_csv("sales_data.csv")

print("\nDataset:\n", df)

# total sales
total = df["Sales"].sum()
print("\nTotal Sales:", total)

# group by product
group = df.groupby("Product")["Sales"].sum()
print("\nSales by Product:\n", group)

# plot chart
group.plot(kind="bar")
plt.xlabel("Product")
plt.ylabel("Sales")
plt.title("Sales by Product")
plt.show()
