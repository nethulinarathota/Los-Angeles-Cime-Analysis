-- ============================================
-- STEP 1: Create Clean Table from Raw Data
-- ============================================

SELECT *
INTO crime_clean
FROM crime_raw;

-- ============================================
-- STEP 2: Basic Exploration
-- ============================================

SELECT COUNT(*) FROM crime_clean;

SELECT TOP 10 * FROM crime_clean;

-- ============================================
-- STEP 3: Clean Victim Sex
-- ============================================

SELECT Vict_Sex, COUNT(*)
FROM crime_clean
GROUP BY Vict_Sex;

UPDATE crime_clean
SET Vict_Sex = 'Unknown'
WHERE Vict_Sex IS NULL OR Vict_Sex IN ('X', '');

-- ============================================
-- STEP 4: Clean Victim Age
-- ============================================

UPDATE crime_clean
SET Vict_Age = NULL
WHERE Vict_Age <= 0 OR Vict_Age > 100;

-- ============================================
-- STEP 5: Remove Rows with Missing Coordinates
-- ============================================

DELETE FROM crime_clean
WHERE LAT IS NULL OR LON IS NULL;

-- ============================================
-- STEP 6: Parse and Add Date Columns
-- ============================================

SELECT TOP 10 DATE_OCC FROM crime_clean;

ALTER TABLE crime_clean
ADD Occurred_Date DATE;

UPDATE crime_clean
SET Occurred_Date = TRY_CONVERT(DATE, DATE_OCC);

ALTER TABLE crime_clean
ADD Year INT, Month INT, DayOfWeek VARCHAR(20);

UPDATE crime_clean
SET 
    Year = YEAR(Occurred_Date),
    Month = MONTH(Occurred_Date),
    DayOfWeek = DATENAME(WEEKDAY, Occurred_Date);

-- ============================================
-- STEP 7: Add Time Period Buckets
-- ============================================

ALTER TABLE crime_clean
ADD Time_Period VARCHAR(20);
UPDATE crime_clean
SET Time_Period =
    CASE
        WHEN DATEPART(HOUR, TIME_OCC) * 100 + DATEPART(MINUTE, TIME_OCC) BETWEEN 0 AND 599 THEN 'Night'
        WHEN DATEPART(HOUR, TIME_OCC) * 100 + DATEPART(MINUTE, TIME_OCC) BETWEEN 600 AND 1159 THEN 'Morning'
        WHEN DATEPART(HOUR, TIME_OCC) * 100 + DATEPART(MINUTE, TIME_OCC) BETWEEN 1200 AND 1759 THEN 'Afternoon'
        ELSE 'Evening'
    END;

-- ============================================
-- STEP 8: Add Crime Category
-- ============================================

SELECT TOP 20 Crm_Cd_Desc FROM crime_clean;

ALTER TABLE crime_clean
ADD Crime_Category VARCHAR(50);

UPDATE crime_clean
SET Crime_Category =
    CASE 
        WHEN Crm_Cd_Desc LIKE '%THEFT%' THEN 'Theft'
        WHEN Crm_Cd_Desc LIKE '%ASSAULT%' THEN 'Assault'
        WHEN Crm_Cd_Desc LIKE '%BURGLARY%' THEN 'Burglary'
        WHEN Crm_Cd_Desc LIKE '%VANDALISM%' THEN 'Vandalism'
        ELSE 'Other'
    END;

-- ============================================
-- STEP 9: Add Victim Age Group
-- ============================================
ALTER TABLE crime_clean
ADD Age_Group VARCHAR(20);

UPDATE crime_clean
SET Age_Group =
    CASE
        WHEN Vict_Age < 18 THEN 'Minor'
        WHEN Vict_Age BETWEEN 18 AND 35 THEN 'Young Adult'
        WHEN Vict_Age BETWEEN 36 AND 60 THEN 'Adult'
        WHEN Vict_Age > 60 THEN 'Senior'
        ELSE 'Unknown'
    END;

-- ============================================
-- STEP 10: Final Verification
-- ============================================

SELECT TOP 50 *
FROM crime_clean;

-- Crimes per year
SELECT 
    Year,
    COUNT(*) AS Total_Crimes
FROM crime_clean
GROUP BY Year
ORDER BY Year;

-- Crimes by category
SELECT 
    Crime_Category,
    COUNT(*) AS Total
FROM crime_clean
GROUP BY Crime_Category
ORDER BY Total DESC;

-- Crimes by time period
SELECT 
    Time_Period,
    COUNT(*) AS Total
FROM crime_clean
GROUP BY Time_Period
ORDER BY Total DESC;

-- Crimes by day of week
SELECT 
    DayOfWeek,
    COUNT(*) AS Total
FROM crime_clean
GROUP BY DayOfWeek
ORDER BY Total DESC;