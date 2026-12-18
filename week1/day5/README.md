# Week 1 Day 5 — Python for Data: Pandas Basics

## Objective

Load, explore, clean, summarise, and export a real-world tabular dataset using Python Pandas.

## Dataset

The Titanic dataset was used for exploratory data analysis. The original dataset contains 891 rows and 15 columns.

## Pandas Operations Performed

- Loaded CSV data using `pd.read_csv()`
- Inspected data using `.head()`, `.info()`, `.describe()`, and `.value_counts()`
- Identified missing values
- Filtered rows and selected columns
- Practised `.loc` and `.iloc`
- Handled missing values using median and mode
- Removed the `deck` column because of extensive missing data
- Checked duplicate rows
- Used `.groupby()` and `.agg()` for grouped analysis
- Analysed survival patterns
- Created a survival-rate visualization
- Exported the cleaned dataset to CSV

## Missing Value Handling

- `age`: Missing values filled using the median
- `embarked`: Missing values filled using the mode
- `embark_town`: Missing values filled using the mode
- `deck`: Column removed because a large proportion of values were missing

## Key Analysis

Passenger class was analysed using passenger count, survival rate, average age, and average fare. Survival patterns were also compared by sex.

## Deliverables

- `analysis_day5.ipynb` — Jupyter Notebook containing the complete Pandas analysis
- `titanic.csv` — Original dataset
- `titanic_cleaned.csv` — Cleaned dataset

## Tools

- Python
- Pandas
- Jupyter Notebook
- Matplotlib

## Testing

The notebook was executed during development and the exported cleaned dataset was independently loaded with Pandas for final validation.
