SELECT COUNT(*) AS TotalCases
FROM Cases;
SELECT Status,
    COUNT(*) AS NumberOfCases
FROM Cases
GROUP BY Status;