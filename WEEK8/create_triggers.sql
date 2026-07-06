USE CourtCaseManagement;
CREATE TABLE CaseAudit (
    AuditID INT AUTO_INCREMENT PRIMARY KEY,
    CaseID INT,
    ActionPerformed VARCHAR(50),
    ActionDate DATETIME
);
DELIMITER $$ CREATE TRIGGER AfterCaseInsert
AFTER
INSERT ON Cases FOR EACH ROW BEGIN
INSERT INTO CaseAudit (
        CaseID,
        ActionPerformed,
        ActionDate
    )
VALUES (
        NEW.CaseID,
        'New Case Added',
        NOW()
    );
END $$ DELIMITER;