REVOKE
UPDATE ON CourtCaseManagement.*
FROM 'court_clerk' @'localhost';
FLUSH PRIVILEGES;
SHOW GRANTS FOR 'court_clerk' @'localhost';