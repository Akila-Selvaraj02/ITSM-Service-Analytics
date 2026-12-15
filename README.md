# ITSM Service Analytics – End-to-End Data Analytics Project

## Project Overview

This project analyzes 25,000 IT service management incidents recorded between January 2024 and December 2025 to evaluate operational performance, SLA compliance, backlog aging, application stability, root causes and support team efficiency.

The project combines ITSM domain knowledge with data analytics techniques to generate actionable business insights and support data-driven decision-making.

## Project Objectives

- Analyze incident volume, trends and priority distribution.
- Evaluate response and resolution SLA compliance.
- Identify overdue incidents and aging backlog.
- Analyze application-level incident distribution using Pareto analysis.
- Identify frequently recorded root causes and repeat issue groups.
- Evaluate support team workload and resolution efficiency.
- Enable ticket-level investigation through interactive dashboards.

## Tools and Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning, preprocessing and validation |
| Pandas | Data manipulation and transformation |
| Jupyter Notebook | Exploratory data analysis |
| Microsoft SQL Server | Data storage and business analysis |
| SSMS | SQL query development and execution |
| Power BI | Interactive dashboard development |
| Power Query | Data transformation |
| DAX | KPI calculations and analytical measures |
| GitHub | Project documentation and version control |

## Dataset Overview

- Total incident records: 25,000
- Reporting period: January 2024 – December 2025
- Identified applications: 7
- Incident priorities: P1, P2, P3 and P4
- Regions: Americas, EMEA and APAC
- Incident statuses: Open, In Progress, On Hold, Resolved and Closed

The dataset contains incident identifiers, application details, priority, category, assignment group, incident timestamps, SLA information, resolution duration and root cause classifications.

## Project Workflow

1. Data collection and understanding
2. Data cleaning and validation using Python
3. Data import into Microsoft SQL Server
4. SQL-based exploratory and business analysis
5. Power BI data modeling and DAX measure development
6. Interactive dashboard development
7. Data validation and reconciliation
8. Business insights and recommendations

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Incidents | 25,000 |
| Completed Incidents | 24,709 |
| Incident Completion Rate | 98.84% |
| Active Backlog | 291 |
| Overdue Incidents | 247 |
| Overdue Backlog Percentage | 84.88% |
| Response SLA Compliance | 79.21% |
| Resolution SLA Compliance | 70.28% |
| Mean Time to Resolve | 34.99 hours |
| Incidents Aged 30+ Days | 115 |
| P1 and P2 Backlog | 37 |
| Affected Applications | 7 |
| Top Known Root Cause | Configuration Error |

## Power BI Dashboard

The interactive Power BI report consists of six pages with navigation buttons, dynamic slicers, KPI cards, conditional formatting and reset filter functionality.

### 1. Executive Overview

Provides a consolidated view of incident volume, operational performance, incident trends and key service management metrics.

![Executive Overview](ITSM-Incident-Analytics/Screenshots/01_Executive_Overview.png)

### 2. SLA Performance

Evaluates response and resolution SLA compliance, breach patterns and performance against the defined project SLA target of 90%.

![SLA Performance](ITSM-Incident-Analytics/Screenshots/02_SLA_Performance.png)

### 3. Backlog & Aging

Analyzes unresolved incidents, overdue backlog, aging buckets, high-priority incidents and an overdue incident watchlist.

![Backlog and Aging](ITSM-Incident-Analytics/Screenshots/03_Backlog_Aging.png)

### 4. Application & Root Cause Analysis

Identifies high-volume applications, frequently recorded root causes and repeat issue groups using Pareto analysis, a decomposition tree and an application performance matrix.

![Application and Root Cause Analysis](ITSM-Incident-Analytics/Screenshots/04_Application_Root_Cause.png)

### 5. Support Team Performance

Evaluates assignment group workload, backlog distribution, SLA compliance and mean time to resolve.

![Support Team Performance](ITSM-Incident-Analytics/Screenshots/05_Support_Team_Performance.png)

### 6. Incident Details

Provides ticket-level investigation capabilities through searchable incident identifiers, dynamic filters and a detailed incident table.

![Incident Details](ITSM-Incident-Analytics/Screenshots/06_Incident_Details.png)

## Key Business Insights

### Incident Management

- 24,709 incidents were resolved or closed, representing a completion rate of 98.84%.
- Despite the high completion rate, SLA performance remains below the defined target.

### SLA Performance

- Response SLA compliance is 79.21%, which is 10.79 percentage points below target.
- Resolution SLA compliance is 70.28%, which is 19.72 percentage points below target.

### Backlog and Operational Risk

- 247 out of 291 active backlog incidents are overdue.
- 115 incidents have remained unresolved for 30 or more days.
- 37 high-priority P1 and P2 incidents remain in the backlog.

### Application Performance

- Core Banking recorded the highest incident volume with 6,347 incidents.
- Core Banking, Customer Portal, Payment Portal and Reporting Platform collectively account for 78.28% of total incidents.
- Configuration Error is the most frequently recorded known root cause.

### Support Team Performance

- Application Support handles the highest incident volume of 8,604 incidents and has the highest backlog of 91 incidents.
- Database Support has the highest MTTR of 42.84 hours.
- Network Operations has the lowest MTTR of 30.93 hours.

### Data Quality

- 220 incidents have an unknown application classification.
- 150 incidents have an unknown assignment group classification.

## Business Recommendations

- Implement proactive SLA breach alerts and escalation mechanisms.
- Prioritize overdue, high-priority and long-pending incidents.
- Conduct application stability reviews for high-volume applications.
- Strengthen configuration management and deployment validation.
- Investigate resolution bottlenecks within Database Support.
- Review workload allocation within Application Support.
- Improve incident classification and root cause documentation.
- Conduct periodic problem management and operational performance reviews.

## Analytical Assumptions and Limitations

- Completed incidents include both Resolved and Closed statuses.
- Active backlog includes Open, In Progress and On Hold statuses.
- Backlog aging is calculated using a snapshot date of 31 December 2025.
- The 90% SLA compliance target is a project-defined benchmark.
- Repeat issue groups are identified using combinations of Application, Category and known Root Cause.
- The repeat group coverage of 97.26% represents 24,316 incidents belonging to 32 repeat issue groups. It does not represent a confirmed incident recurrence rate.
- Incident volume alone does not establish application reliability or support team efficiency. Application usage, incident complexity and staffing levels should also be considered.

## Skills Demonstrated

- Data Cleaning and Validation
- Exploratory Data Analysis
- SQL Query Development
- Common Table Expressions
- SQL Window Functions
- Data Aggregation and Transformation
- Power BI Dashboard Development
- Data Modeling
- DAX Calculations
- Pareto Analysis
- KPI Development
- Data Visualization
- Incident Management Analytics
- SLA and Backlog Analysis
- Business Insights and Recommendations

## Conclusion

This project demonstrates how data analytics can be applied to IT service management to identify operational risks, improve visibility into service performance and support informed decision-making.

It combines practical ITSM knowledge with Python, SQL and Power BI to deliver an end-to-end analytics solution.

## Author

**Akila Selvaraj**

IT Professional with 4+ years of experience in Production Support, Incident Management and IT Service Management, transitioning into Data Analytics.

**Skills:** Python | SQL | Power BI | Data Analytics | ITSM | ITIL | ServiceNow
