-- MySQL Workbench Forward Engineering
SET @OLD_UNIQUE_CHECKS = @@UNIQUE_CHECKS,
    UNIQUE_CHECKS = 0;
SET @OLD_FOREIGN_KEY_CHECKS = @@FOREIGN_KEY_CHECKS,
    FOREIGN_KEY_CHECKS = 0;
SET @OLD_SQL_MODE = @@SQL_MODE,
    SQL_MODE = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';
-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema courtcasemanagement
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema courtcasemanagement
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `courtcasemanagement` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE `courtcasemanagement`;
-- -----------------------------------------------------
-- Table `courtcasemanagement`.`judges`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `courtcasemanagement`.`judges` (
    `JudgeID` INT NOT NULL AUTO_INCREMENT,
    `JudgeName` VARCHAR(100) NOT NULL,
    `CourtStation` VARCHAR(100) NULL DEFAULT NULL,
    PRIMARY KEY (`JudgeID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;
-- -----------------------------------------------------
-- Table `courtcasemanagement`.`courtrooms`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `courtcasemanagement`.`courtrooms` (
    `CourtRoomID` INT NOT NULL AUTO_INCREMENT,
    `RoomName` VARCHAR(50) NULL DEFAULT NULL,
    PRIMARY KEY (`CourtRoomID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;
-- -----------------------------------------------------
-- Table `courtcasemanagement`.`cases`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `courtcasemanagement`.`cases` (
    `CaseID` INT NOT NULL AUTO_INCREMENT,
    `CaseNumber` VARCHAR(30) NULL DEFAULT NULL,
    `CaseType` VARCHAR(30) NULL DEFAULT NULL,
    `FilingDate` DATE NULL DEFAULT NULL,
    `Status` VARCHAR(20) NULL DEFAULT NULL,
    `JudgeID` INT NULL DEFAULT NULL,
    `CourtRoomID` INT NULL DEFAULT NULL,
    PRIMARY KEY (`CaseID`),
    UNIQUE INDEX `CaseNumber` (`CaseNumber` ASC) VISIBLE,
    INDEX `JudgeID` (`JudgeID` ASC) VISIBLE,
    INDEX `CourtRoomID` (`CourtRoomID` ASC) VISIBLE,
    CONSTRAINT `cases_ibfk_1` FOREIGN KEY (`JudgeID`) REFERENCES `courtcasemanagement`.`judges` (`JudgeID`),
    CONSTRAINT `cases_ibfk_2` FOREIGN KEY (`CourtRoomID`) REFERENCES `courtcasemanagement`.`courtrooms` (`CourtRoomID`)
) ENGINE = InnoDB AUTO_INCREMENT = 5 DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;
-- -----------------------------------------------------
-- Table `courtcasemanagement`.`hearings`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `courtcasemanagement`.`hearings` (
    `HearingID` INT NOT NULL AUTO_INCREMENT,
    `CaseID` INT NULL DEFAULT NULL,
    `HearingDate` DATE NULL DEFAULT NULL,
    `Outcome` VARCHAR(100) NULL DEFAULT NULL,
    PRIMARY KEY (`HearingID`),
    INDEX `CaseID` (`CaseID` ASC) VISIBLE,
    CONSTRAINT `hearings_ibfk_1` FOREIGN KEY (`CaseID`) REFERENCES `courtcasemanagement`.`cases` (`CaseID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;
-- -----------------------------------------------------
-- Table `courtcasemanagement`.`litigants`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `courtcasemanagement`.`litigants` (
    `LitigantID` INT NOT NULL AUTO_INCREMENT,
    `FullName` VARCHAR(100) NULL DEFAULT NULL,
    `Phone` VARCHAR(20) NULL DEFAULT NULL,
    `CaseID` INT NULL DEFAULT NULL,
    PRIMARY KEY (`LitigantID`),
    INDEX `CaseID` (`CaseID` ASC) VISIBLE,
    CONSTRAINT `litigants_ibfk_1` FOREIGN KEY (`CaseID`) REFERENCES `courtcasemanagement`.`cases` (`CaseID`)
) ENGINE = InnoDB AUTO_INCREMENT = 3 DEFAULT CHARACTER SET = utf8mb4 COLLATE = utf8mb4_0900_ai_ci;
SET SQL_MODE = @OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS = @OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS = @OLD_UNIQUE_CHECKS;