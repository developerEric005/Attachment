Performance Analysis

Objective

This practical exercise aimed to evaluate the effect of indexes on SQL query performance.

Activities Performed

I first examined the existing indexes in the database using the SHOW INDEX statement. I then created additional indexes on the Status and CaseType columns of the Cases table, as well as the JudgeName column in the Judges table. After creating the indexes, I executed several queries using the EXPLAIN statement to analyze how MySQL accessed the data.

Observation

I observed that queries filtering records by indexed columns used the newly created indexes. The execution plans showed that MySQL searched fewer rows, resulting in more efficient data retrieval. This demonstrated how indexing can significantly improve query performance, especially when working with large datasets.
