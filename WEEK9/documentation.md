Week 9 Documentation

Objective

During this week, I learned how database indexes improve the speed of data retrieval and how query execution plans can be used to analyze SQL performance.

Practical Activities

I created indexes on columns that are frequently used in search conditions, including Status, CaseType and JudgeName. I then used the EXPLAIN statement to examine how MySQL executed different SQL queries and to verify whether the indexes were being utilized.

Observation

I observed that indexed columns improved query performance by reducing the amount of data scanned during query execution. The EXPLAIN command provided valuable information about the execution plan, helping me understand how MySQL processes SQL statements and uses indexes to optimize performance.
