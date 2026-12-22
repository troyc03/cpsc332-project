-- CPSC 332 Group 1
-- Complete schema creation script: all six project tables.
-- MySQL 8.0.16+ recommended (for enforced CHECK constraints).
-- This script creates an EMPTY schema; it does not load the World seed data.
-- Run the supplied world-mysql-creation-file.sql instead if you need the
-- original populated World database. Do not run both scripts in sequence.

CREATE DATABASE IF NOT EXISTS world DEFAULT CHARACTER SET utf8;
USE world;

-- The original World schema has a circular Country <-> City relationship.
-- Disable FK checks only while removing the old tables for a clean rebuild.
SET FOREIGN_KEY_CHECKS = 0;
DROP TABLE IF EXISTS EducationIndicator;
DROP TABLE IF EXISTS HealthIndicator;
DROP TABLE IF EXISTS EconomicIndicator;
DROP TABLE IF EXISTS CountryLanguage;
DROP TABLE IF EXISTS City;
DROP TABLE IF EXISTS Country;
SET FOREIGN_KEY_CHECKS = 1;

-- 1. Country (parent table)
CREATE TABLE Country (
    Code CHAR(3) NOT NULL DEFAULT '',
    Name CHAR(52) NOT NULL DEFAULT '',
    Continent ENUM('Asia','Europe','North America','Africa','Oceania','Antarctica','South America')
        NOT NULL DEFAULT 'Asia',
    Region CHAR(26) NOT NULL DEFAULT '',
    SurfaceArea FLOAT(10,2) NOT NULL DEFAULT 0.00,
    IndepYear SMALLINT DEFAULT NULL,
    Population INT NOT NULL DEFAULT 0,
    LifeExpectancy FLOAT(3,1) DEFAULT NULL,
    GNP FLOAT(10,2) DEFAULT NULL,
    GNPOld FLOAT(10,2) DEFAULT NULL,
    LocalName CHAR(45) NOT NULL DEFAULT '',
    GovernmentForm CHAR(45) NOT NULL DEFAULT '',
    HeadOfState CHAR(60) DEFAULT NULL,
    Capital INT DEFAULT NULL,
    Code2 CHAR(2) NOT NULL DEFAULT '',
    PRIMARY KEY (Code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 2. City
CREATE TABLE City (
    ID INT(11) NOT NULL AUTO_INCREMENT,
    Name CHAR(35) NOT NULL DEFAULT '',
    CountryCode CHAR(3) NOT NULL DEFAULT '',
    District CHAR(20) NOT NULL DEFAULT '',
    Population INT(11) DEFAULT NULL,
    PRIMARY KEY (ID),
    KEY idx_city_countrycode (CountryCode),
    CONSTRAINT fk_city_country
        FOREIGN KEY (CountryCode) REFERENCES Country(Code)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Add this after City exists to resolve the Country/City circular reference.
ALTER TABLE Country
    ADD CONSTRAINT fk_country_capital
    FOREIGN KEY (Capital) REFERENCES City(ID)
    ON UPDATE CASCADE ON DELETE SET NULL;

-- 3. CountryLanguage
CREATE TABLE CountryLanguage (
    CountryCode CHAR(3) NOT NULL DEFAULT '',
    Language CHAR(30) NOT NULL DEFAULT '',
    IsOfficial ENUM('T','F') NOT NULL DEFAULT 'F',
    Percentage FLOAT(4,1) NOT NULL DEFAULT 0.0,
    PRIMARY KEY (CountryCode, Language),
    KEY idx_countrylanguage_countrycode (CountryCode),
    CONSTRAINT fk_language_country
        FOREIGN KEY (CountryCode) REFERENCES Country(Code)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 4. EconomicIndicator
CREATE TABLE EconomicIndicator (
    CountryCode CHAR(3) NOT NULL,
    IndicatorYear SMALLINT NOT NULL,
    GDPPerCapitaUSD DECIMAL(12,2) NOT NULL,
    UnemploymentRatePct DECIMAL(5,2) NOT NULL,
    PovertyRatePct DECIMAL(5,2) NULL,
    DataNote VARCHAR(120) NOT NULL DEFAULT 'World Bank',
    PRIMARY KEY (CountryCode, IndicatorYear),
    CONSTRAINT fk_economic_country
        FOREIGN KEY (CountryCode) REFERENCES Country(Code)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_econ_year CHECK (IndicatorYear BETWEEN 1900 AND 2100),
    CONSTRAINT chk_gdp_per_capita CHECK (GDPPerCapitaUSD >= 0),
    CONSTRAINT chk_unemployment CHECK (UnemploymentRatePct BETWEEN 0 AND 100),
    CONSTRAINT chk_poverty CHECK (PovertyRatePct BETWEEN 0 AND 100)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 5. HealthIndicator
CREATE TABLE HealthIndicator (
    CountryCode CHAR(3) NOT NULL,
    IndicatorYear SMALLINT NOT NULL,
    HealthExpenditurePctGDP DECIMAL(5,2) NOT NULL,
    PhysiciansPer1000 DECIMAL(6,2) NOT NULL,
    MaternalMortalityPer100k DECIMAL(8,2) NOT NULL,
    DataNote VARCHAR(120) NOT NULL DEFAULT 'World Bank',
    PRIMARY KEY (CountryCode, IndicatorYear),
    CONSTRAINT fk_health_country
        FOREIGN KEY (CountryCode) REFERENCES Country(Code)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_health_year CHECK (IndicatorYear BETWEEN 1900 AND 2100),
    CONSTRAINT chk_health_spending CHECK (HealthExpenditurePctGDP BETWEEN 0 AND 100),
    CONSTRAINT chk_physicians CHECK (PhysiciansPer1000 >= 0),
    CONSTRAINT chk_maternal_mortality CHECK (MaternalMortalityPer100k >= 0)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- 6. EducationIndicator
CREATE TABLE EducationIndicator (
    CountryCode CHAR(3) NOT NULL,
    IndicatorYear SMALLINT NOT NULL,
    LiteracyRatePct DECIMAL(5,2) NULL,
    EducationExpenditurePctGDP DECIMAL(5,2) NULL,
    TertiaryEnrollmentPct DECIMAL(6,2) NOT NULL,
    DataNote VARCHAR(120) NOT NULL DEFAULT 'World Bank',
    PRIMARY KEY (CountryCode, IndicatorYear),
    CONSTRAINT fk_education_country
        FOREIGN KEY (CountryCode) REFERENCES Country(Code)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT chk_education_year CHECK (IndicatorYear BETWEEN 1900 AND 2100),
    CONSTRAINT chk_literacy CHECK (LiteracyRatePct BETWEEN 0 AND 100),
    CONSTRAINT chk_education_spending CHECK (EducationExpenditurePctGDP BETWEEN 0 AND 100),
    CONSTRAINT chk_tertiary_enrollment CHECK (TertiaryEnrollmentPct BETWEEN 0 AND 200)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Verify that all six tables were created.
SHOW TABLES;
