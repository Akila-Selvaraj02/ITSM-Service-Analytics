-- ITSM Service Analytics
-- Reusable SQL views and row-count checks.
USE ITSM_AnalyticsDB;
GO

-- 01. Incident detail view
CREATE OR ALTER VIEW dbo.vw_Incident_Details
AS
SELECT *
FROM dbo.ITSM_Incidents;
GO

-- 02. Backlog monitoring view
CREATE OR ALTER VIEW dbo.vw_Backlog_Monitoring
AS
SELECT
    Incident_ID,
    Priority,
    Application,
    Assignment_Group,
    Category,
    Status,
    Opened_At,
    Resolution_Deadline,
    Incident_Age_Hours,
    Incident_Age_Days,
    Aging_Bucket,
    Is_Overdue
FROM dbo.ITSM_Incidents
WHERE Is_Backlog = 1;
GO

-- 03. Monthly incident summary view
CREATE OR ALTER VIEW dbo.vw_Monthly_Incident_Summary
AS
SELECT
    DATEFROMPARTS(
        YEAR(Opened_At),
        MONTH(Opened_At), 1
    ) AS Month_Start,
    COUNT(*) AS Total_Incidents,
    SUM(CASE WHEN Major_Incident = 1
        THEN 1 ELSE 0 END) AS Major_Incidents,
    SUM(CASE WHEN Resolution_SLA_Status = 'Met'
        THEN 1 ELSE 0 END) AS SLA_Met,
    SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
        THEN 1 ELSE 0 END) AS SLA_Breached,
    AVG(Response_Time_Minutes) AS MTTA,
    AVG(Resolution_Time_Hours) AS MTTR
FROM dbo.ITSM_Incidents
GROUP BY YEAR(Opened_At), MONTH(Opened_At);
GO

-- 04. Validate view row counts
SELECT COUNT(*) FROM dbo.vw_Incident_Details;

SELECT COUNT(*) FROM dbo.vw_Backlog_Monitoring;

SELECT COUNT(*) FROM dbo.vw_Monthly_Incident_Summary;
