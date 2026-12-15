-- ITSM Service Analytics

USE ITSM_AnalyticsDB;
GO

-- 01. Executive KPI summary
;WITH KPI AS
(
    SELECT
        COUNT(DISTINCT Incident_ID) AS Total_Incidents,

        SUM(CASE WHEN Status = 'Resolved'
            THEN 1 ELSE 0 END) AS Resolved_Incidents,

        SUM(CASE WHEN Status = 'Closed'
            THEN 1 ELSE 0 END) AS Closed_Incidents,

        SUM(CASE WHEN Status IN ('Resolved', 'Closed')
            THEN 1 ELSE 0 END) AS Completed_Incidents,

        SUM(CASE WHEN Is_Backlog = 1
            THEN 1 ELSE 0 END) AS Backlog_Incidents,

        SUM(CASE WHEN Major_Incident = 1
            THEN 1 ELSE 0 END) AS Major_Incidents,

        SUM(CASE WHEN Is_Overdue = 1
            THEN 1 ELSE 0 END) AS Overdue_Incidents,

        ROUND(AVG(Response_Time_Minutes), 2) AS MTTA,

        ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR,

        SUM(CASE WHEN Response_SLA_Status = 'Met'
            THEN 1 ELSE 0 END) AS Response_Met,

        SUM(CASE WHEN Response_SLA_Status = 'Breached'
            THEN 1 ELSE 0 END) AS Response_Breached,

        SUM(CASE WHEN Resolution_SLA_Status = 'Met'
            THEN 1 ELSE 0 END) AS Resolution_Met,

        SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
            THEN 1 ELSE 0 END) AS Resolution_Breached,

        SUM(CASE WHEN Reopened_Flag = 1
            THEN 1 ELSE 0 END) AS Reopened_Incidents,

        COUNT(Reopened_Flag) AS Known_Reopen_Count

    FROM dbo.ITSM_Incidents)
	SELECT
    Total_Incidents,
    Resolved_Incidents,
    Closed_Incidents,
    Completed_Incidents,
    Backlog_Incidents,

    ROUND(Backlog_Incidents * 100.0 /
        NULLIF(Total_Incidents, 0), 2) AS Backlog_Rate,

    Major_Incidents,

    ROUND(Major_Incidents * 100.0 /
        NULLIF(Total_Incidents, 0), 2) AS Major_Incident_Rate,

    MTTA,
    MTTR,

    ROUND(Response_Met * 100.0 /
        NULLIF(Response_Met + Response_Breached, 0), 2)
        AS Response_SLA_Compliance,

    ROUND(Resolution_Met * 100.0 /
        NULLIF(Resolution_Met + Resolution_Breached, 0), 2)
        AS Resolution_SLA_Compliance,

    Overdue_Incidents,

    ROUND(Overdue_Incidents * 100.0 /
        NULLIF(Backlog_Incidents, 0), 2)
        AS Overdue_Backlog_Rate,

    Reopened_Incidents,

    ROUND(Reopened_Incidents * 100.0 /
        NULLIF(Known_Reopen_Count, 0), 2)
        AS Reopen_Rate

FROM KPI;

-- 02. Priority performance
SELECT
    Priority,
    COUNT(*) AS Total_Incidents,

    SUM(CASE WHEN Is_Backlog = 1
        THEN 1 ELSE 0 END) AS Backlog,

    ROUND(AVG(Response_Time_Minutes), 2) AS MTTA,

    ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR,

    CAST(
        SUM(CASE WHEN Response_SLA_Status = 'Met'
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN Response_SLA_Status
            IN ('Met', 'Breached')
            THEN 1 ELSE 0 END), 0)
        AS DECIMAL(10,2)
    ) AS Response_SLA_Compliance,

    CAST(
        SUM(CASE WHEN Resolution_SLA_Status = 'Met'
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN Resolution_SLA_Status
            IN ('Met', 'Breached')
            THEN 1 ELSE 0 END), 0)
        AS DECIMAL(10,2)
    ) AS Resolution_SLA_Compliance

FROM dbo.ITSM_Incidents
GROUP BY Priority
ORDER BY Priority;

-- 03. Monthly trends and month-over-month growth
;WITH Monthly_Incidents AS
(
    SELECT
        DATEFROMPARTS(
            YEAR(Opened_At),
            MONTH(Opened_At), 1
        ) AS Month_Start,

        COUNT(*) AS Total_Incidents,

        SUM(CASE WHEN Major_Incident = 1
            THEN 1 ELSE 0 END) AS Major_Incidents,

        SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
            THEN 1 ELSE 0 END) AS SLA_Breaches

    FROM dbo.ITSM_Incidents
    GROUP BY YEAR(Opened_At), MONTH(Opened_At)
),
Monthly_Comparison AS
(
    SELECT *,
        LAG(Total_Incidents) OVER(
            ORDER BY Month_Start
        ) AS Previous_Month_Incidents

    FROM Monthly_Incidents
)
SELECT *,
    Total_Incidents - Previous_Month_Incidents
        AS MoM_Difference,

    CAST(
        (Total_Incidents - Previous_Month_Incidents)
        * 100.0 /
        NULLIF(Previous_Month_Incidents, 0)
        AS DECIMAL(10,2)
    ) AS MoM_Growth_Percentage

FROM Monthly_Comparison
ORDER BY Month_Start;

-- 04. SLA breaches by category
SELECT
    Category,
    COUNT(*) AS Total_Incidents,

    SUM(CASE WHEN Response_SLA_Status = 'Breached'
        THEN 1 ELSE 0 END) AS Response_Breaches,

    SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
        THEN 1 ELSE 0 END) AS Resolution_Breaches,

    CAST(
        SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN Resolution_SLA_Status
            IN ('Met', 'Breached')
            THEN 1 ELSE 0 END), 0)
        AS DECIMAL(10,2)
    ) AS Resolution_Breach_Rate,

    ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR

FROM dbo.ITSM_Incidents
GROUP BY Category
ORDER BY Resolution_Breach_Rate DESC;

-- 05. Application performance and ranking
;WITH Application_Performance AS
(
    SELECT
        Application,
        COUNT(*) AS Total_Incidents,

        SUM(CASE WHEN Major_Incident = 1
            THEN 1 ELSE 0 END) AS Major_Incidents,

        SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
            THEN 1 ELSE 0 END) AS SLA_Breaches,

        SUM(CASE WHEN Is_Backlog = 1
            THEN 1 ELSE 0 END) AS Backlog,

        SUM(CASE WHEN Is_Overdue = 1
            THEN 1 ELSE 0 END) AS Overdue_Incidents,

        ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR

    FROM dbo.ITSM_Incidents
    GROUP BY Application
)
SELECT *,
    DENSE_RANK() OVER(
        ORDER BY Total_Incidents DESC
    ) AS Incident_Volume_Rank,

    DENSE_RANK() OVER(
        ORDER BY Major_Incidents DESC
    ) AS Major_Incident_Rank

FROM Application_Performance
ORDER BY Incident_Volume_Rank;

-- 06. Support team performance
SELECT
    Assignment_Group,
    COUNT(*) AS Total_Assigned_Incidents,

    SUM(CASE WHEN Status IN ('Resolved', 'Closed')
        THEN 1 ELSE 0 END) AS Completed_Incidents,

    SUM(CASE WHEN Is_Backlog = 1
        THEN 1 ELSE 0 END) AS Backlog,

    ROUND(AVG(Response_Time_Minutes), 2) AS MTTA,

    ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR,

    CAST(
        SUM(CASE WHEN Resolution_SLA_Status = 'Met'
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN Resolution_SLA_Status
            IN ('Met', 'Breached')
            THEN 1 ELSE 0 END), 0)
        AS DECIMAL(10,2)
    ) AS Resolution_SLA_Compliance,

    CAST(
        SUM(CASE WHEN Reopened_Flag = 1
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(Reopened_Flag), 0)
        AS DECIMAL(10,2)
    ) AS Reopen_Rate,

    CAST(
        SUM(CASE WHEN Escalated = 1
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Escalation_Rate

FROM dbo.ITSM_Incidents
GROUP BY Assignment_Group
ORDER BY Resolution_SLA_Compliance DESC;

-- 07. Repeat issue groups (minimum 10 incidents)
SELECT
    Application,
    Category,
    Root_Cause,
    COUNT(*) AS Incident_Count,

    SUM(CASE WHEN Major_Incident = 1
        THEN 1 ELSE 0 END) AS Major_Incidents,

    SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
        THEN 1 ELSE 0 END) AS SLA_Breaches,

    ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR

FROM dbo.ITSM_Incidents
WHERE Root_Cause <> 'Not Identified'
GROUP BY Application, Category, Root_Cause
HAVING COUNT(*) >= 10
ORDER BY Incident_Count DESC;

-- 08. Top recorded root causes
SELECT TOP 10
    Root_Cause,
    COUNT(*) AS Total_Incidents,

    SUM(CASE WHEN Resolution_SLA_Status = 'Breached'
        THEN 1 ELSE 0 END) AS SLA_Breaches,

    ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR

FROM dbo.ITSM_Incidents
WHERE Root_Cause <> 'Not Identified'
GROUP BY Root_Cause
ORDER BY Total_Incidents DESC;

-- 09. Major incident performance
SELECT
    Priority,
    COUNT(*) AS Major_Incidents,

    SUM(CASE WHEN Is_Backlog = 1
        THEN 1 ELSE 0 END) AS Backlog,

    SUM(CASE WHEN Is_Overdue = 1
        THEN 1 ELSE 0 END) AS Overdue,

    ROUND(AVG(Response_Time_Minutes), 2) AS MTTA,

    ROUND(AVG(Resolution_Time_Hours), 2) AS MTTR,

    CAST(
        SUM(CASE WHEN Resolution_SLA_Status = 'Met'
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(SUM(CASE WHEN Resolution_SLA_Status
            IN ('Met', 'Breached')
            THEN 1 ELSE 0 END), 0)
        AS DECIMAL(10,2)
    ) AS Resolution_SLA_Compliance

FROM dbo.ITSM_Incidents
WHERE Major_Incident = 1
GROUP BY Priority
ORDER BY Priority;

-- 10. Backlog aging
SELECT
    Aging_Bucket,
    COUNT(*) AS Backlog_Incidents,

    SUM(CASE WHEN Is_Overdue = 1
        THEN 1 ELSE 0 END) AS Overdue_Incidents,

    ROUND(AVG(Incident_Age_Days), 2) AS Avg_Age_Days,

    ROUND(MAX(Incident_Age_Days), 2) AS Max_Age_Days

FROM dbo.ITSM_Incidents
WHERE Is_Backlog = 1
GROUP BY Aging_Bucket
ORDER BY
    CASE Aging_Bucket
        WHEN '0-24 Hours' THEN 1
        WHEN '1-3 Days' THEN 2
        WHEN '3-7 Days' THEN 3
        WHEN '7-30 Days' THEN 4
        WHEN '30+ Days' THEN 5
        ELSE 6
    END;

-- 11. High-priority overdue watchlist
SELECT
    Incident_ID,
    Priority,
    Application,
    Assignment_Group,
    Status,
    Opened_At,
    Resolution_Deadline,
    ROUND(Incident_Age_Days, 2) AS Age_Days

FROM dbo.ITSM_Incidents
WHERE Is_Overdue = 1
AND Priority IN ('P1', 'P2')
ORDER BY Priority, Incident_Age_Days DESC;

-- 12. Reopen and escalation analysis
SELECT
    Category,
    COUNT(*) AS Total_Incidents,

    SUM(CASE WHEN Reopened_Flag = 1
        THEN 1 ELSE 0 END) AS Reopened_Incidents,

    CAST(
        SUM(CASE WHEN Reopened_Flag = 1
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(Reopened_Flag), 0)
        AS DECIMAL(10,2)
    ) AS Reopen_Rate,

    SUM(CASE WHEN Escalated = 1
        THEN 1 ELSE 0 END) AS Escalated_Incidents,

    CAST(
        SUM(CASE WHEN Escalated = 1
            THEN 1 ELSE 0 END) * 100.0 /
        NULLIF(COUNT(*), 0)
        AS DECIMAL(10,2)
    ) AS Escalation_Rate

FROM dbo.ITSM_Incidents
GROUP BY Category
ORDER BY Reopen_Rate DESC;

-- 13. Incident patterns by weekday and hour
SELECT
    Day_Number,
    Day_of_Week,
    Opened_Hour,
    COUNT(*) AS Total_Incidents,

    SUM(CASE WHEN Major_Incident = 1
        THEN 1 ELSE 0 END) AS Major_Incidents

FROM dbo.ITSM_Incidents
GROUP BY Day_Number, Day_of_Week, Opened_Hour
ORDER BY Total_Incidents DESC;
