import pandas as pd
import random

rng = random.Random(42)
genres = ["Comedy", "Drama", "Action", "Thriller", "Family"]
cities = ["Hyderabad", "Pune", "Mumbai", "Delhi", "Chennai", "Kochi", "Jaipur", "Kolkata", "Bengaluru", "Surat"]
slots = ["MORNING", "AFTERNOON", "EVENING", "NIGHT"]
capacity = pd.Series({"A": 150, "B": 120, "C": 90, "D": 60})

films = pd.DataFrame({
    "FilmID": [f"F{i:04d}" for i in range(1, 2001)],
    "Title": [f"Film {i:04d}" for i in range(1, 2001)],
    "Genre": rng.choices(genres, k=2000),
    "Minutes": [rng.randint(80, 165) for _ in range(2000)]
})

rows = []
for i in range(10000):
    screen = "ABCD"[(i // 4) % 4]
    rows.append([
        i + 1, f"2026-01-{1 + i // 400:02d}",
        f"F{rng.randint(1, 1800):04d}", cities[(i // 40) % 10],
        screen, slots[i % 4], rng.randint(0, int(capacity[screen])),
        rng.choice([120, 150, 180, 200, 250]),
        rng.choice(["GOOD", "FAIR", "EXCELLENT", None])
    ])

columns = ["ShowID", "Date", "FilmID", "City", "Screen", "Slot", "Tickets", "Price", "Rating"]
jan = pd.DataFrame(rows, columns=columns)

types = {name: "string" for name in columns}
types["ShowID"] = "int32"
raw = pd.read_csv("Screenings.csv", dtype=types, na_values=["?", "-"])

print("Films and January data:", films.shape, jan.shape)


# 1. Print films.shape and jan.shape. Use loc to find the capacity of screen C.
# Use iloc to display the last five January screenings.

print("\nScreen C capacity:")
print(capacity.loc["C"])
print("\nLast five January screenings:")
print(jan.iloc[-5:])


# 2. Find all comedies under 100 minutes. Sort by Minutes and display the shortest ten.

comedy = films[(films["Genre"] == "Comedy") & (films["Minutes"] < 100)]
print("\nShortest ten comedies:")
print(comedy.sort_values("Minutes").head(10))


# 3. Use apply() to add a Length column to films. Label films of 120 minutes or longer
# Long and the rest Standard.

films["Length"] = films["Minutes"].apply(lambda x: "Long" if x >= 120 else "Standard")
print("\nFilm length:")
print(films[["Title", "Minutes", "Length"]].head())


# 1. Display the first and last five rows. Use info() and dtypes to inspect the columns.

print("\nFirst five rows:")
print(raw.head())
print("\nLast five rows:")
print(raw.tail())
raw.info()
print(raw.dtypes)


# 2. Count missing values by column. Which column has the most? Check how Pandas reads
# blank cells, NULL, N/A and NaN.

print("\nMissing values:")
print(raw.isna().sum())
print("Column with most missing values:", raw.isna().sum().idxmax())


# 3. Use unique() to inspect Screen, Slot and Rating. Find at least three formatting issues.

print("\nScreen values:", raw["Screen"].unique())
print("Slot values:", raw["Slot"].unique())
print("Rating values:", raw["Rating"].unique())


# 4. Find exact duplicate rows. Use duplicated(keep=False) to inspect both copies.
# Keep one copy of each row using drop_duplicates().

duplicates = raw[raw.duplicated(keep=False)]
print("\nDuplicate rows:")
print(duplicates.head(10))
print("Duplicate rows found:", len(duplicates))
raw = raw.drop_duplicates()
print("Rows after removing duplicates:", len(raw))


# 5. Combine jan and the deduplicated CSV with pd.concat() and ignore_index=True.
# Name the result shows. Check that ShowID is unique.

shows = pd.concat([jan, raw], ignore_index=True)
print("\nCombined shape:", shows.shape)
print("ShowID is unique:", shows["ShowID"].is_unique)


# 1. Strip surrounding spaces from FilmID, City, Screen, Slot and Rating.
# Use title case for City and uppercase for the other four columns.

for col in ["FilmID", "City", "Screen", "Slot", "Rating"]:
    shows[col] = shows[col].str.strip()
shows["City"] = shows["City"].str.title()
for col in ["FilmID", "Screen", "Slot", "Rating"]:
    shows[col] = shows[col].str.upper()


# 2. Replace AM with MORNING, PM with AFTERNOON and EVE with EVENING in Slot.

shows["Slot"] = shows["Slot"].replace({"AM": "MORNING", "PM": "AFTERNOON", "EVE": "EVENING"})


# 3. Replace empty ratings with pd.NA after trimming. Use fillna() to mark all missing
# ratings UNKNOWN. Keep these screenings.

shows["Rating"] = shows["Rating"].replace("", pd.NA).fillna("UNKNOWN")


# 4. Use the conversion pattern below for Tickets and Price. Convert Date as shown.

print("\nMissing values before conversion:")
print(shows[["Tickets", "Price"]].isna().sum())
shows["Tickets"] = pd.to_numeric(shows["Tickets"], errors="coerce")
shows["Price"] = pd.to_numeric(shows["Price"], errors="coerce")
shows["Date"] = pd.to_datetime(shows["Date"], errors="coerce")
print("Missing values after conversion:")
print(shows[["Tickets", "Price"]].isna().sum())


# Step 1. Drop rows missing FilmID, Date, Tickets or Price. Expect 105,700 rows.

shows = shows.dropna(subset=["FilmID", "Date", "Tickets", "Price"])
print("Rows after dropping missing values:", len(shows))


# Step 2. Use astype() to convert Tickets and Price to integers.

shows["Tickets"] = shows["Tickets"].astype(int)
shows["Price"] = shows["Price"].astype(int)


# Step 3. Map Screen to the capacity Series to create a Capacity column.

shows["Capacity"] = shows["Screen"].map(capacity)


# Step 4. Keep Tickets from 0 to Capacity inclusive. Keep only positive prices.

shows = shows[(shows["Tickets"] >= 0) & (shows["Tickets"] <= shows["Capacity"])]
shows = shows[shows["Price"] > 0]


# Step 5. Reset the index. Save the 104,800 remaining rows in a DataFrame called clean.

clean = shows.reset_index(drop=True)
print("Rows in clean:", len(clean))


# 1. Left join clean to films on FilmID with indicator=True. Find unknown film codes
# and count how many screenings use each unknown code.

left_join = clean.merge(films, on="FilmID", how="left", indicator=True)
unknown = left_join[left_join["_merge"] == "left_only"]
print("\nUnknown film codes:")
print(unknown["FilmID"].value_counts())


# 2. Repeat with a right join. List the titles that have no screenings.

right_join = clean.merge(films, on="FilmID", how="right", indicator=True)
print("\nFilms without screenings:")
print(right_join.loc[right_join["_merge"] == "right_only", "Title"])


# 3. Use an outer join and count each value of _merge. Check your counts below.

outer_join = clean.merge(films, on="FilmID", how="outer", indicator=True)
print("\nJoin counts:")
print(outer_join["_merge"].value_counts())


# 4. Create report with an inner join. Use this matched dataset for all remaining exercises.

report = clean.merge(films, on="FilmID", how="inner")
print("Matched screenings:", len(report))


# 1. Calculate Revenue as Tickets multiplied by Price. Calculate OccupancyPct as Tickets
# divided by Capacity multiplied by 100.

report["Revenue"] = report["Tickets"] * report["Price"]
report["OccupancyPct"] = report["Tickets"] / report["Capacity"] * 100


# 2. Filter for evening screenings in Hyderabad with at least 90% occupancy.
# Show the ten highest earning screenings with their dates and titles.

evening = report[(report["Slot"] == "EVENING") & (report["City"] == "Hyderabad") &
                 (report["OccupancyPct"] >= 90)]
print("\nTop ten evening screenings in Hyderabad:")
print(evening.sort_values("Revenue", ascending=False)[
    ["Date", "Title", "Tickets", "Price", "Revenue", "OccupancyPct"]
].head(10))


# 3. Use groupby() and agg() to calculate the number of shows, total tickets and total
# revenue for each film. Display the top five films by revenue.

film_report = report.groupby(["FilmID", "Title"]).agg(
    ShowCount=("ShowID", "count"),
    TotalTickets=("Tickets", "sum"),
    TotalRevenue=("Revenue", "sum")
).reset_index()
print("\nTop five films by revenue:")
print(film_report.sort_values("TotalRevenue", ascending=False).head(5))


# 4. Group by City and Genre. Show the total revenue and average OccupancyPct for each
# combination. Round the average to two decimal places.

city_genre = report.groupby(["City", "Genre"]).agg(
    TotalRevenue=("Revenue", "sum"),
    AverageOccupancy=("OccupancyPct", "mean")
).reset_index()
city_genre["AverageOccupancy"] = city_genre["AverageOccupancy"].round(2)
print("\nRevenue by city and genre:")
print(city_genre)


# 5. Use transform("sum") to show each city's total revenue alongside every screening.
# Keep the original number of rows.

report["CityTotalRevenue"] = report.groupby("City")["Revenue"].transform("sum")
print("\nCity revenue for each screening:")
print(report[["City", "Title", "Revenue", "CityTotalRevenue"]].head())


# 6. Group by Slot. Rank the time slots by total tickets sold. Does the busiest slot
# also earn the most revenue?

slot_report = report.groupby("Slot").agg(
    TotalTickets=("Tickets", "sum"),
    TotalRevenue=("Revenue", "sum")
).sort_values("TotalTickets", ascending=False)
print("\nRevenue and tickets by slot:")
print(slot_report)


# 1. Build a pivot table with City as rows, Slot as columns and the sum of Revenue as
# values. Fill empty cells with zero.

pivot = report.pivot_table(index="City", columns="Slot", values="Revenue",
                           aggfunc="sum", fill_value=0)
print("\nPivot table:")
print(pivot)


# 2. Reset the index. Use melt() to convert the pivot into 40 rows with City, Slot and
# Revenue as columns.

melted = pivot.reset_index().melt(id_vars="City", var_name="Slot", value_name="Revenue")
print("\nMelted data:")
print(melted)


# 3. Compare the revenue total in report, the pivot table and the melted data.
# Confirm all three agree.

print("\nRevenue totals:")
print("Report:", report["Revenue"].sum())
print("Pivot:", pivot.to_numpy().sum())
print("Melted:", melted["Revenue"].sum())


# 4. Export the matched screenings to MatchedShows.csv and the 40 city and slot totals
# to CitySlotRevenue.csv. Omit the index in both files.

report.to_csv("MatchedShows.csv", index=False)
melted.to_csv("CitySlotRevenue.csv", index=False)
print("\nCSV files created.")
