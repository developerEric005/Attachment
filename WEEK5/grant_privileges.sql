-- Administrator gets full access
GRANT ALL PRIVILEGES ON CourtCaseManagement.* TO 'db_admin' @'localhost';
-- Court Clerk can read and update records
GRANT SELECT,
    INSERT,
    UPDATE ON CourtCaseManagement.* TO 'court_clerk' @'localhost';
-- Auditor can only view records
GRANT SELECT ON CourtCaseManagement.* TO 'auditor' @'localhost';
FLUSH PRIVILEGES;