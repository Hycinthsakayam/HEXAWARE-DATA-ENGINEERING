# Dec 31 - Day 4

## Topic: Pandas and Cinema Data Analysis

For Day 4, I worked on a cinema dataset using Python and Pandas. The exercises covered creating sample film data, reading a CSV file, cleaning the screening records and analysing ticket sales and revenue.

## Files in this folder

1. [README.md](README.md) - Topics covered and instructions for running the assignment.
2. [Pandas_Cinema_Exercises.pdf](Pandas_Cinema_Exercises.pdf) - Original assignment questions.
3. [Cinema_Starter.py](Cinema_Starter.py) - Starter code provided for the exercise.
4. [Pandas_Cinema_Day4.py](Pandas_Cinema_Day4.py) - Completed answers for the Pandas exercises.
5. [Screenings.csv](Screenings.csv) - Screening data used by the Python program.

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

Keep Screenings.csv in the same folder as the Python files. Open the folder in VS Code and run:

```bash
python Pandas_Cinema_Day4.py
```

The program uses Pandas. Install it first if it is not already available:

```bash
pip install pandas
```

At the end, the program creates MatchedShows.csv and CitySlotRevenue.csv in the same folder.
