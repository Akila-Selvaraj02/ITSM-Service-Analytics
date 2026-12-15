# ITSM data dictionary

Source: original Pandas notebook, saved final validation output (25,000 rows, 42 columns). Types below are logical types, not verified SQL or Power BI physical types. The first 18 fields are source fields; the remainder are engineered. Snapshot timestamp is 2026-01-01 00:00, representing the end of 2025. Aging bands are right-inclusive in the notebook, so exactly 30 days falls in 7–30 Days.

| Field | Logical type | Definition | Missing values |
|---|---|---|---:|
| Incident_ID | Identifier | Unique incident ticket | 0 |
| Opened_At | Datetime | Incident creation timestamp | 0 |
| Acknowledged_At | Datetime | Acknowledgement timestamp | 122 |
| Resolved_At | Datetime | Resolution timestamp; invalid sequences cleared | 326 |
| Closed_At | Datetime | Closure timestamp | 12585 |
| Status | Category | Incident lifecycle status | 0 |
| Priority | Category | P1–P4; missing values inferred from SLA targets | 0 |
| Category | Category | Incident classification; missing becomes Unknown | 0 |
| Application | Category | Affected application; missing becomes Unknown | 0 |
| Assignment_Group | Category | Assigned support team; missing becomes Unknown | 0 |
| Region | Category | Geographic region; missing becomes Unknown | 0 |
| Channel | Category | Incident reporting channel | 0 |
| Root_Cause | Category | Recorded cause; missing becomes Not Identified | 0 |
| Response_SLA_Hours | Numeric | Response target in hours | 0 |
| Resolution_SLA_Hours | Numeric | Resolution target in hours | 0 |
| Reopen_Count | Nullable integer | Reopen events; negative values replaced with null | 30 |
| Escalated | Flag/category | Escalation indicator | 0 |
| Major_Incident | Flag/category | Major incident indicator | 0 |
| Priority_Imputed | Boolean | Original priority was missing | 0 |
| Invalid_Reopen_Flag | Boolean | Original reopen count was negative | 0 |
| Timestamp_Error_Flag | Boolean | Resolution precedes opening or acknowledgement | 0 |
| Response_Time_Minutes | Numeric | Acknowledged minus opened, in minutes | 122 |
| Resolution_Time_Hours | Numeric | Resolved minus opened, in hours | 326 |
| Closure_Time_Hours | Numeric | Closed minus resolved, in hours | 12602 |
| Response_Deadline | Datetime | Opened plus response SLA hours | 0 |
| Resolution_Deadline | Datetime | Opened plus resolution SLA hours | 0 |
| Is_Backlog | Boolean | Status is Open, In Progress or On Hold | 0 |
| Response_SLA_Status | Category | Met, Breached or Unknown | 0 |
| Resolution_SLA_Status | Category | Met, Breached, Overdue, In Progress or Unknown | 0 |
| Incident_Age_Hours | Numeric | Snapshot minus opened, only for backlog | 24709 |
| Incident_Age_Days | Numeric | Incident age hours divided by 24 | 24709 |
| Aging_Bucket | Category | Age bands using cut points 0, 24, 72, 168, 720 hours and infinity | 24709 |
| Is_Overdue | Boolean | Resolution SLA status equals Overdue | 0 |
| Reopened_Flag | Nullable integer | 1 if reopen count positive; 0 otherwise; null retained | 30 |
| Opened_Date | Date | Calendar date of opening | 0 |
| Opened_Year | Integer | Opening year | 0 |
| Opened_Month | Text | Opening month name | 0 |
| Month_Number | Integer | Opening month number 1–12 | 0 |
| Opened_Hour | Integer | Opening hour 0–23 | 0 |
| Day_of_Week | Text | Opening weekday name | 0 |
| Day_Number | Integer | Monday=1 through Sunday=7 | 0 |
| Is_Weekend | Boolean | Saturday or Sunday | 0 |

## Priority mapping

| Priority | Response hours | Resolution hours |
|---|---:|---:|
| P1 | 0.25 | 4 |
| P2 | 0.5 | 8 |
| P3 | 2 | 24 |
| P4 | 4 | 72 |

Missing timestamps are not automatically errors: unresolved tickets can lack resolution timestamps and unclosed tickets can lack closure timestamps. Unknown classifications are placeholders, not verified values.
