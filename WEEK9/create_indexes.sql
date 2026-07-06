USE CourtCaseManagement;
CREATE INDEX idx_case_status ON Cases(Status);
CREATE INDEX idx_case_type ON Cases(CaseType);
CREATE INDEX idx_judge_name ON Judges(JudgeName);