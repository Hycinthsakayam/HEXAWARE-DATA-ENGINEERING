# Dec 31 - Day 4

## Topic: Pandas and Cinema Data Analysis

cinema dataset using Python and Pandas. The exercises covered creating sample film data, reading a CSV file, cleaning the screening records and analysing ticket sales and revenue.

## Topics covered

- Creating DataFrames and checking their shape
- Using loc and iloc to select data
- Filtering and sorting rows
- Using apply() to create a new column
- Reading CSV files and checking data types
- Finding missing values and duplicate rows
- Combining DataFrames with concat()
- Cleaning text values and converting data types
- Using map() to add screen capacity
- Joining DataFrames with left, right, outer and inner joins
- Calculating revenue and occupancy percentage
- Using groupby(), agg() and transform()
- Creating pivot tables and reshaping data with melt()
- Exporting the results to CSV files

## A concept I learned

**DataFrame:** A DataFrame is a table-like structure in Pandas with rows and columns. It can be used to store, clean and analyse data.

**Merge:** The merge() function combines two DataFrames using a common column. In this exercise, FilmID is used to connect screening details with the film catalogue.

## Running the program

Keep the original Screenings.csv file from the assignment in the same folder as the Python files. Open the folder in VS Code and run:

```bash
python Pandas_Cinema_Day4.py
```

The program uses Pandas. Install it first if it is not already available:

```bash
pip install pandas
```

At the end, the program creates MatchedShows.csv and CitySlotRevenue.csv in the same folder.
