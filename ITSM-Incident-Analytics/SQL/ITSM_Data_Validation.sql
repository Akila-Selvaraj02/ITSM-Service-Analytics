-- ITSM Service Analytics
USE ITSM_AnalyticsDB;
GO

-- 01. Preview imported records
SELECT TOP 10 *
FROM dbo.ITSM_Incidents;

-- 02. Check record counts and incident IDs (difference includes null IDs if present)
SELECT
    COUNT(*) AS Total_Records,
    COUNT(DISTINCT Incident_ID) AS Unique_Incidents,
    COUNT(*) - COUNT(DISTINCT Incident_ID) AS Duplicate_IDs
FROM dbo.ITSM_Incidents;

-- 03. Count columns
SELECT COUNT(*) AS Total_Columns
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ITSM_Incidents'
AND TABLE_SCHEMA = 'dbo';

-- 04. Check missing values
SELECT
    COUNT(*) - COUNT(Incident_ID) AS Missing_ID,
    COUNT(*) - COUNT(Opened_At) AS Missing_Opened,
    COUNT(*) - COUNT(Acknowledged_At) AS Missing_Acknowledged,
    COUNT(*) - COUNT(Resolved_At) AS Missing_Resolved,
    COUNT(*) - COUNT(Closed_At) AS Missing_Closed,
    COUNT(*) - COUNT(Priority) AS Missing_Priority,
    COUNT(*) - COUNT(Category) AS Missing_Category,
    COUNT(*) - COUNT(Application) AS Missing_Application,
    COUNT(*) - COUNT(Assignment_Group) AS Missing_Group,
    COUNT(*) - COUNT(Region) AS Missing_Region,
    COUNT(*) - COUNT(Root_Cause) AS Missing_Root_Cause,
    COUNT(*) - COUNT(Reopen_Count) AS Missing_Reopen
FROM dbo.ITSM_Incidents;

-- 05. Inspect SQL column types
SELECT
    COLUMN_NAME,
    DATA_TYPE,
    IS_NULLABLE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'ITSM_Incidents'
AND TABLE_SCHEMA = 'dbo'
ORDER BY ORDINAL_POSITION;

-- 06. Check negative durations and reopen counts
SELECT
    SUM(CASE WHEN Response_Time_Minutes < 0
        THEN 1 ELSE 0 END) AS Negative_Response_Time,

    SUM(CASE WHEN Resolution_Time_Hours < 0
        THEN 1 ELSE 0 END) AS Negative_Resolution_Time,

    SUM(CASE WHEN Closure_Time_Hours < 0
        THEN 1 ELSE 0 END) AS Negative_Closure_Time,

    SUM(CASE WHEN Incident_Age_Days < 0
        THEN 1 ELSE 0 END) AS Negative_Incident_Age,

    SUM(CASE WHEN Reopen_Count < 0
        THEN 1 ELSE 0 END) AS Negative_Reopen_Count

FROM dbo.ITSM_Incidents;

-- 07. Review data quality flags
SELECT
    SUM(CAST(Priority_Imputed AS INT))
        AS Imputed_Priorities,

    SUM(CAST(Invalid_Reopen_Flag AS INT))
        AS Invalid_Reopen_Records,

    SUM(CAST(Timestamp_Error_Flag AS INT))
        AS Timestamp_Errors

FROM dbo.ITSM_Incidents;

-- 08. Validate status distribution
SELECT
    Status,
    COUNT(*) AS Total_Incidents
FROM dbo.ITSM_Incidents
GROUP BY Status
ORDER BY Total_Incidents DESC;

-- 09. Validate priority distribution
SELECT
    Priority,
    COUNT(*) AS Total_Incidents
FROM dbo.ITSM_Incidents
GROUP BY Priority
ORDER BY Priority;

-- 10. Validate reporting cutoff
SELECT
    MIN(Opened_At) AS Earliest_Incident,
    MAX(Opened_At) AS Latest_Incident,

    SUM(CASE WHEN Opened_At > '2026-01-01'
        THEN 1 ELSE 0 END) AS Invalid_Opened_Date,

    SUM(CASE WHEN Acknowledged_At > '2026-01-01'
        THEN 1 ELSE 0 END) AS Invalid_Acknowledged_Date,

    SUM(CASE WHEN Resolved_At > '2026-01-01'
        THEN 1 ELSE 0 END) AS Invalid_Resolved_Date,

    SUM(CASE WHEN Closed_At > '2026-01-01'
        THEN 1 ELSE 0 END) AS Invalid_Closed_Date

FROM dbo.ITSM_Incidents;
