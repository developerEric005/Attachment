CREATE TABLE Judges (
    JudgeID SERIAL PRIMARY KEY,
    JudgeName VARCHAR(100) NOT NULL,
    Court VARCHAR(100)
);
CREATE TABLE CourtRooms (
    CourtRoomID SERIAL PRIMARY KEY,
    RoomName VARCHAR(50),
    Location VARCHAR(100)
);
CREATE TABLE Cases (
    CaseID SERIAL PRIMARY KEY,
    CaseNumber VARCHAR(30) UNIQUE,
    CaseType VARCHAR(50),
    FilingDate DATE,
    Status VARCHAR(20),
    JudgeID INT,
    CourtRoomID INT,
    CONSTRAINT fk_judge FOREIGN KEY (JudgeID) REFERENCES Judges(JudgeID),
    CONSTRAINT fk_room FOREIGN KEY (CourtRoomID) REFERENCES CourtRooms(CourtRoomID)
);
CREATE TABLE Litigants (
    LitigantID SERIAL PRIMARY KEY,
    FullName VARCHAR(100),
    Role VARCHAR(30),
    CaseID INT,
    CONSTRAINT fk_case FOREIGN KEY (CaseID) REFERENCES Cases(CaseID)
);
CREATE TABLE Hearings (
    HearingID SERIAL PRIMARY KEY,
    CaseID INT,
    HearingDate DATE,
    Outcome VARCHAR(100),
    CONSTRAINT fk_hearing_case FOREIGN KEY (CaseID) REFERENCES Cases(CaseID)
);