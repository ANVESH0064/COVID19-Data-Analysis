# covid_analysis.py
import pandas as pd
import matplotlib.pyplot as plt
import seaborn as sns

# Load COVID-19 dataset
url = "https://raw.githubusercontent.com/CSSEGISandData/COVID-19/master/csse_covid_19_data/csse_covid_19_time_series/time_series_covid19_confirmed_global.csv"
data = pd.read_csv(url)

# Clean data
data = data.drop(['Province/State', 'Lat', 'Long'], axis=1)
data_grouped = data.groupby('Country/Region').sum()

# Select top 5 affected countries
top_countries = data_grouped.iloc[:, -1].sort_values(ascending=False).head(5).index

# Plot trends
plt.figure(figsize=(12,6))
for country in top_countries:
    plt.plot(data_grouped.columns[1:], data_grouped.loc[country].values[1:], label=country)
plt.xticks(rotation=45)
plt.title("COVID-19 Cases Over Time")
plt.xlabel("Date")
plt.ylabel("Number of Cases")
plt.legend()
plt.show()
