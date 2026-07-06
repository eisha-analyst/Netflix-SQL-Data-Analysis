# 🎬 Netflix Data Analysis using SQL

An end-to-end data analysis project focused on cleaning, transforming, and extracting meaningful business insights from the Netflix dataset using SQL.

---

## 📌 Project Overview
This project demonstrates the application of structured querying to solve data-driven questions. The dataset contains comprehensive information about movies and TV shows available on Netflix, including details like cast, directors, ratings, release years, and durations.

The main objective of this project was twofold:
1. **Data Cleaning:** Handle missing/NULL values effectively to ensure data integrity.
2. **Exploratory Data Analysis (EDA):** Uncover key insights regarding content distribution, top creators, country-wise production, and growth trends over time.

---

## 📂 Repository Structure
* `Netflix_Data.csv`: The raw dataset used for the analysis.
* `netflix_data.sql`: The complete SQL script containing data schema, cleaning commands, and analytical queries.
* `README.md`: Project documentation (this file).

---

## 🛠️ Tech Stack & SQL Concepts Used
* **Database:** MySQL / PostgreSQL / Standard SQL
* **Data Cleaning Techniques:** `UPDATE`, `SET`, `IS NULL` handling
* **Aggregations & Grouping:** `COUNT()`, `GROUP BY`, `ORDER BY`
* **Advanced Formatting:** 
  * `SUBSTRING_INDEX()` & `CAST()` for string manipulation and data type conversion.
  * `STR_TO_DATE()` & `YEAR()` for extracting chronological trends.

---

## 🧼 Data Cleaning Step
The raw dataset contained several missing values in critical columns. To prepare the data for analysis, the following transformations were performed:
* Replaced `NULL` values in the **director** column with `'Unknown'`.
* Replaced `NULL` values in the **cast** column with `'Not Available'`.
* Replaced `NULL` values in the **country** column with `'Unknown'`.
* Replaced `NULL` values in the **rating** column with `'Not Rated'`.

---

## 🔍 Key Insights & Questions Addressed

### 1. Content Distribution (Movies vs. TV Shows)
Analyzed the total breakdown of content types available on the platform to understand whether Netflix leans more towards films or episodic series.

### 2. Top Producing Countries
Identified the top 10 countries contributing the highest volume of content to Netflix (excluding unknown regions).

### 3. Most Popular Genres
Extracted the top 10 genres (`listed_in`) to discover what category of content dominates the platform.

### 4. Top 10 Directors
Found the most prominent directors based on the total number of titles they have steered.

### 5. Content Classification by Rating
Analyzed how Netflix segments its content across different rating types (e.g., TV-MA, PG-13) to understand target audience demographics.

### 6. Longest Movies Analysis
Parsed and converted movie duration strings into numerical formats to accurately isolate and list the top 10 longest movies on Netflix.

### 7. Content Addition Trends Over Time
Transformed string dates into standard chronological formats to track which years saw the highest volume of new content additions.

---

## 🚀 How to Run This Project
1. Clone this repository or download the files.
2. Import the `Netflix_Data.csv` into your preferred SQL database system.
3. Open and execute the `netflix_data.sql` script to set up the schema, clean the dataset, and view the query results.
1. Clone this repository or download the files.
2. Import the `Netflix_Data.csv` into your preferred SQL database system.
3. Open and execute the `netflix_data.sql` script to set up the schema, clean the dataset, and view the query results.
