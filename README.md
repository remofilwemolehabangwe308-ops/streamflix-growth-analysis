## Streamflix-Growth-Analysis

# StreamFlix SQL Analysis Project 2 – Intermediate

**Name:** Remofilwe Molehabangwe  
**Cohort:** January 2026

**Project Overview**

This project analyses StreamFlix, a fictional streaming platform, using SQL and SQLite. The purpose is to explore business performance by analysing revenue growth, subscription plans, content engagement and customer retention. I used SQL concepts such as Common Table Expressions (CTEs), aggregate functions, date functions and window functions to answer business questions and identify useful insights from the data.

**Project Files**

- `Streamflix_setup.sql` – Creates and sets up the StreamFlix database and its tables.
- `analysis.sql` – Contains the SQL queries used to investigate the business questions.
- `FINDINGS.md` – Presents the main findings, business insights and recommendations.
- `PROCESS.md` – Documents my learning process, challenges and how I approached the project.

**How to Run the Project**

1. Open [SQLiteOnline](https://sqliteonline.com/).
2. Import or run `Streamflix_setup.sql` to create the database and its tables.
3. Check that the tables have been created and that the data is available.
4. Open `analysis.sql` and run the analysis queries in SQLiteOnline.
5. Refer to `FINDINGS.md` for the results and business insights.

**Three Headline Findings**

1. **Premium generates the most revenue:** The Premium plan contributed R5,373, approximately 50.30% of total revenue, making it the largest revenue contributor.

2. **Content engagement varies by genre and show:** Thriller recorded the highest total engagement with 33 plays, followed by Drama with 31 plays. Ocean Deep was the most-watched individual show, with 13 plays.

3. **Customer retention differs across signup cohorts:** The February, March, April and May cohorts each recorded 75% retention. January had the lowest retention at 66.67%, while June recorded 100%, although its cohort contained only one subscriber.

**Tools and Concepts Used**

- SQLite / SQLiteOnline
- SQL
- Common Table Expressions (CTEs)
- Aggregate functions
- CASE statements
- Date and time functions
- Window functions: `ROW_NUMBER()`, `RANK()`, `DENSE_RANK()`, `LAG()` and `NTILE()`

