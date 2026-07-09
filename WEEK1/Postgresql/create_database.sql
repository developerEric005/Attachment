CREATE DATABASE CourtCaseManagement;
CREATE TABLE Judges(
    JudgeID SERIAL PRIMARY KEY,
    JudgeName VARCHAR(100),
    Court VARCHAR(100)
);
CREATE TABLE CourtRooms(
    CourtRoomID SERIAL PRIMARY KEY,
    RoomName VARCHAR(50),
    Location VARCHAR(100)
);
CREATE TABLE Cases(
    CaseID SERIAL PRIMARY KEY,
    CaseNumber VARCHAR(30) UNIQUE,
    CaseType VARCHAR(50),
    FilingDate DATE,
    Status VARCHAR(20),
    JudgeID INT REFERENCES Judges(JudgeID),
    CourtRoomID INT REFERENCES CourtRooms(CourtRoomID)
);
CREATE TABLE Litigants(
    LitigantID SERIAL PRIMARY KEY,
    FullName VARCHAR(100),
    Role VARCHAR(30),
    CaseID INT REFERENCES Cases(CaseID)
);
CREATE TABLE Hearings(
    HearingID SERIAL PRIMARY KEY,
    CaseID INT REFERENCES Cases(CaseID),
    HearingDate DATE,
    Outcome VARCHAR(100)
);