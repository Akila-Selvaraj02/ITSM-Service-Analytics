# ITSM DAX measures

Source: exported ITSM_DAX_Measures.xlsx. All measures belong to `_Measures`. Formula lines reconstructed from spreadsheet rows; original expressions retained. Format strings and descriptions were not populated in the export. Not executed against the model.

## Inventory

| Display folder | Measures |
|---|---:|
| Unassigned measures | 16 |
| 01 - Executive KPIs | 11 |
| 02 - SLA Performance | 11 |
| 03 - Backlog and Aging | 9 |
| 04 - Reopen and Escalation | 6 |
| 05 - Application & Root Cause | 2 |
| 05 — Time Intelligence | 10 |
| 06 - Dynamic Measures | 1 |
| Total | 66 |

## Unassigned measures

### Aged 30+ Days

Uses: Backlog Incidents.

```dax
Aged 30+ Days =
CALCULATE(
    [Backlog Incidents],
    Fact_Incidents[Aging_Bucket] = "30+ Days"
)
```

### Aged Backlog Rate

Uses: Aged 30+ Days, Backlog Incidents.

```dax
Aged Backlog Rate =
DIVIDE(
    [Aged 30+ Days],
    [Backlog Incidents]
)
```

### Application Rank

Uses: Total Incidents.

```dax
Application Rank =
IF(
    ISINSCOPE(Fact_Incidents[Application]),
    RANKX(
        ALLSELECTED(Fact_Incidents[Application]),
        [Total Incidents],
        ,
        DESC,
        DENSE
    ),
    BLANK()
)
```

### Breach Rate Color

Uses: Resolution SLA Breach Rate.

```dax
Breach Rate Color =
SWITCH(
    TRUE(),
    ISBLANK([Resolution SLA Breach Rate]), "#94A3B8",
    [Resolution SLA Breach Rate] >= 0.30, "#FB7185",
    [Resolution SLA Breach Rate] >= 0.10, "#FBBF24",
    "#2DD4BF"
)
```

### Cumulative Incident %

Uses: Cumulative Incidents, Total Incidents.

```dax
Cumulative Incident % =
DIVIDE(
    [Cumulative Incidents],
    CALCULATE(
        [Total Incidents],
        ALLSELECTED(Fact_Incidents[Application])
    ),
0
)
```

### Cumulative Incidents

Uses: Total Incidents.

```dax
Cumulative Incidents =
VAR CurrentIncidents = [Total Incidents]
RETURN
    SUMX(
        FILTER(
            ALLSELECTED(Fact_Incidents[Application]),
            [Total Incidents] >= CurrentIncidents
        ),
        [Total Incidents]
    )
```

### Gauge Maximum

```dax
Gauge Maximum =
1
```

### Gauge Minimum

```dax
Gauge Minimum =
0
```

### P1 P2 Backlog

Uses: Backlog Incidents.

```dax
P1 P2 Backlog =
CALCULATE(
    [Backlog Incidents],
    KEEPFILTERS(
        Dim_Priority[Priority] IN {"P1", "P2"}
    )
)
```

### Pareto Threshold

```dax
Pareto Threshold =
0.8
```

### Recurrence %

Uses: Recurring Incidents, Total Incidents.

```dax
Recurrence % =
DIVIDE(
    [Recurring Incidents],
    [Total Incidents],
0
)
```

### Recurring Incidents

Uses: Total Incidents.

```dax
Recurring Incidents =
VAR IncidentGroups =
    ADDCOLUMNS(
        SUMMARIZE(
            FILTER(
                Fact_Incidents,
                NOT ISBLANK(Fact_Incidents[Application])
                    && Fact_Incidents[Application] <> "Unknown"
                    && NOT ISBLANK(Fact_Incidents[Category])
                    && Fact_Incidents[Category] <> "Unknown"
                    && NOT ISBLANK(Fact_Incidents[Root_Cause])
                    && NOT (
    Fact_Incidents[Root_Cause]
        IN {"Unknown", "Not Identified", ""}
)
            ),
            Fact_Incidents[Application],
            Fact_Incidents[Category],
            Fact_Incidents[Root_Cause]
        ),
        "IncidentCount", [Total Incidents]
    )
RETURN
    COALESCE(
        SUMX(
            FILTER(
                IncidentGroups,
                [IncidentCount] > 1
            ),
            [IncidentCount]
        ),
0
    )
```

### Recurring Issue Groups

Uses: Total Incidents.

```dax
Recurring Issue Groups =
VAR IncidentGroups =
    ADDCOLUMNS(
        SUMMARIZE(
            FILTER(
                Fact_Incidents,
                NOT ISBLANK(Fact_Incidents[Application])
                    && Fact_Incidents[Application] <> "Unknown"
                    && NOT ISBLANK(Fact_Incidents[Category])
                    && Fact_Incidents[Category] <> "Unknown"
                    && NOT ISBLANK(Fact_Incidents[Root_Cause])
                    && NOT (
    Fact_Incidents[Root_Cause]
        IN {"Unknown", "Not Identified", ""}
)
            ),
            Fact_Incidents[Application],
            Fact_Incidents[Category],
            Fact_Incidents[Root_Cause]
        ),
        "IncidentCount", [Total Incidents]
    )
RETURN
    COALESCE(
        COUNTROWS(
            FILTER(
                IncidentGroups,
                [IncidentCount] > 1
            )
        ),
0
    )
```

### Resolution SLA Color

Uses: Resolution SLA Compliance, SLA Compliance Target.

```dax
Resolution SLA Color =
SWITCH(
    TRUE(),
    ISBLANK([Resolution SLA Compliance]), "#94A3B8",
    [Resolution SLA Compliance] >= [SLA Compliance Target], "#2DD4BF",
    [Resolution SLA Compliance] >= 0.80, "#FBBF24",
    "#FB7185"
)
```

### Response SLA Color

Uses: Response SLA Compliance, SLA Compliance Target.

```dax
Response SLA Color =
SWITCH(
    TRUE(),
    ISBLANK([Response SLA Compliance]), "#94A3B8",
    [Response SLA Compliance] >= [SLA Compliance Target], "#2DD4BF",
    [Response SLA Compliance] >= 0.80, "#FBBF24",
    "#FB7185"
)
```

### Within SLA Backlog

Uses: Backlog Incidents, Overdue Incidents.

```dax
Within SLA Backlog =
[Backlog Incidents] - [Overdue Incidents]
```

## 01 - Executive KPIs

### Backlog Incidents

Uses: Total Incidents.

```dax
Backlog Incidents =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Is_Backlog] = TRUE()
)
```

### Backlog Rate

Uses: Backlog Incidents, Total Incidents.

```dax
Backlog Rate =
DIVIDE(
    [Backlog Incidents],
    [Total Incidents],
0
)
```

### Closed Incidents

Uses: Total Incidents.

```dax
Closed Incidents =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Status] = "Closed"
)
```

### Completed Incidents

Uses: Resolved Incidents, Closed Incidents.

```dax
Completed Incidents =
[Resolved Incidents] + [Closed Incidents]
```

### Completion Rate

Uses: Completed Incidents, Total Incidents.

```dax
Completion Rate =
DIVIDE(
    [Completed Incidents],
    [Total Incidents],
0
)
```

### Major Incident Rate

Uses: Major Incidents, Total Incidents.

```dax
Major Incident Rate =
DIVIDE(
    [Major Incidents],
    [Total Incidents],
0
)
```

### Major Incidents

Uses: Total Incidents.

```dax
Major Incidents =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Major_Incident] = TRUE()
)
```

### MTTA (Minutes)

```dax
MTTA (Minutes) =
AVERAGE(Fact_Incidents[Response_Time_Minutes])
```

### MTTR (Hours)

```dax
MTTR (Hours) =
AVERAGE(Fact_Incidents[Resolution_Time_Hours])
```

### Resolved Incidents

Uses: Total Incidents.

```dax
Resolved Incidents =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Status] = "Resolved"
)
```

### Total Incidents

```dax
Total Incidents =
DISTINCTCOUNT(Fact_Incidents[Incident_ID])
```

## 02 - SLA Performance

### Resolution SLA Breach Rate

Uses: Resolution SLA Breached, Resolution SLA Met.

```dax
Resolution SLA Breach Rate =
DIVIDE(
    [Resolution SLA Breached],
    [Resolution SLA Met] + [Resolution SLA Breached]
)
```

### Resolution SLA Breached

Uses: Total Incidents.

```dax
Resolution SLA Breached =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Resolution_SLA_Status] = "Breached"
)
```

### Resolution SLA Compliance

Uses: Resolution SLA Met, Resolution SLA Breached.

```dax
Resolution SLA Compliance =
DIVIDE(
    [Resolution SLA Met],
    [Resolution SLA Met] + [Resolution SLA Breached]
)
```

### Resolution SLA Gap

Uses: Resolution SLA Compliance, SLA Compliance Target.

```dax
Resolution SLA Gap =
[Resolution SLA Compliance] - [SLA Compliance Target]
```

### Resolution SLA Met

Uses: Total Incidents.

```dax
Resolution SLA Met =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Resolution_SLA_Status] = "Met"
)
```

### Response SLA Breach Rate

Uses: Response SLA Breached, Response SLA Met.

```dax
Response SLA Breach Rate =
DIVIDE(
    [Response SLA Breached],
    [Response SLA Met] + [Response SLA Breached]
)
```

### Response SLA Breached

Uses: Total Incidents.

```dax
Response SLA Breached =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Response_SLA_Status] = "Breached"
)
```

### Response SLA Compliance

Uses: Response SLA Met, Response SLA Breached.

```dax
Response SLA Compliance =
DIVIDE(
    [Response SLA Met],
    [Response SLA Met] + [Response SLA Breached]
)
```

### Response SLA Gap

Uses: Response SLA Compliance, SLA Compliance Target.

```dax
Response SLA Gap =
[Response SLA Compliance] - [SLA Compliance Target]
```

### Response SLA Met

Uses: Total Incidents.

```dax
Response SLA Met =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Response_SLA_Status] = "Met"
)
```

### SLA Compliance Target

```dax
SLA Compliance Target =
0.9
```

## 03 - Backlog and Aging

### Average Backlog Age

```dax
Average Backlog Age =
CALCULATE(
    AVERAGE(Fact_Incidents[Incident_Age_Days]),
    Fact_Incidents[Is_Backlog] = TRUE()
)
```

### Backlog 30+ Days

Uses: Backlog Incidents.

```dax
Backlog 30+ Days =
CALCULATE(
    [Backlog Incidents],
    Fact_Incidents[Aging_Bucket] = "30+ Days"
)
```

### Backlog 30+ Days Rate

Uses: Backlog 30+ Days, Backlog Incidents.

```dax
Backlog 30+ Days Rate =
DIVIDE(
    [Backlog 30+ Days],
    [Backlog Incidents]
)
```

### Backlog Within SLA

Uses: Backlog Incidents, Overdue Incidents.

```dax
Backlog Within SLA =
[Backlog Incidents] - [Overdue Incidents]
```

### Critical Backlog

Uses: Backlog Incidents.

```dax
Critical Backlog =
CALCULATE(
    [Backlog Incidents],
    KEEPFILTERS(
        Dim_Priority[Priority] IN {"P1", "P2"}
    )
)
```

### Oldest Backlog Age

```dax
Oldest Backlog Age =
CALCULATE(
    MAX(Fact_Incidents[Incident_Age_Days]),
    Fact_Incidents[Is_Backlog] = TRUE()
)
```

### Overdue Backlog Rate

Uses: Overdue Incidents, Backlog Incidents.

```dax
Overdue Backlog Rate =
DIVIDE(
    [Overdue Incidents],
    [Backlog Incidents]
)
```

### Overdue Incidents

Uses: Backlog Incidents.

```dax
Overdue Incidents =
CALCULATE(
    [Backlog Incidents],
    Fact_Incidents[Is_Overdue] = TRUE()
)
```

### Overdue Major Incidents

Uses: Overdue Incidents.

```dax
Overdue Major Incidents =
CALCULATE(
    [Overdue Incidents],
    Fact_Incidents[Major_Incident] = TRUE()
)
```

## 04 - Reopen and Escalation

### Average Closure Time

```dax
Average Closure Time =
AVERAGE(Fact_Incidents[Closure_Time_Hours])
```

### Escalated Incidents

Uses: Total Incidents.

```dax
Escalated Incidents =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Escalated] = TRUE()
)
```

### Escalation Rate

Uses: Escalated Incidents, Total Incidents.

```dax
Escalation Rate =
DIVIDE(
    [Escalated Incidents],
    [Total Incidents]
)
```

### Reopen Rate

Uses: Reopened Incidents.

```dax
Reopen Rate =
DIVIDE(
    [Reopened Incidents],
    COUNT(Fact_Incidents[Reopened_Flag])
)
```

### Reopened Incidents

Uses: Total Incidents.

```dax
Reopened Incidents =
CALCULATE(
    [Total Incidents],
    Fact_Incidents[Reopened_Flag] = 1
)
```

### Total Reopen Events

```dax
Total Reopen Events =
SUM(Fact_Incidents[Reopen_Count])
```

## 05 - Application & Root Cause

### Affected Applications

```dax
Affected Applications =
CALCULATE(
    DISTINCTCOUNTNOBLANK(Fact_Incidents[Application]),
    KEEPFILTERS(
        Fact_Incidents[Application] <> "Unknown"
    )
)
```

### Top Root Cause

Uses: Total Incidents.

```dax
Top Root Cause =
VAR CauseSummary =
    ADDCOLUMNS(
        FILTER(
            VALUES(Fact_Incidents[Root_Cause]),
            NOT ISBLANK(Fact_Incidents[Root_Cause])
                && NOT (
    Fact_Incidents[Root_Cause]
        IN {"Unknown", "Not Identified", ""}
)
        ),
        "IncidentCount", [Total Incidents]
    )
VAR TopCause =
    TOPN(
        1,
        CauseSummary,
        [IncidentCount], DESC,
        Fact_Incidents[Root_Cause], ASC
    )
RETURN
    CONCATENATEX(
        TopCause,
        Fact_Incidents[Root_Cause],
        ", "
    )
```

## 05 — Time Intelligence

### MoM Incident Difference

Uses: Previous Month Incidents, Total Incidents.

```dax
MoM Incident Difference =
IF(
    NOT ISBLANK([Previous Month Incidents]),
    [Total Incidents] - [Previous Month Incidents]
)
```

### MoM Incident Growth %

Uses: MoM Incident Difference, Previous Month Incidents.

```dax
MoM Incident Growth % =
DIVIDE(
    [MoM Incident Difference],
    [Previous Month Incidents]
)
```

### MoM MTTR Change %

Uses: Previous Month MTTR, MTTR (Hours).

```dax
MoM MTTR Change % =
IF(
    NOT ISBLANK([Previous Month MTTR]),
    DIVIDE(
        [MTTR (Hours)] - [Previous Month MTTR],
        [Previous Month MTTR]
    )
)
```

### MoM SLA Change (pp)

Uses: Previous Month Resolution SLA, Resolution SLA Compliance.

```dax
MoM SLA Change (pp) =
IF(
    NOT ISBLANK([Previous Month Resolution SLA]),
    (
        [Resolution SLA Compliance] -
        [Previous Month Resolution SLA]
    ) * 100
)
```

### Previous Month Incidents

Uses: Total Incidents.

```dax
Previous Month Incidents =
CALCULATE(
    [Total Incidents],
    DATEADD(Dim_Date[Date], -1, MONTH)
)
```

### Previous Month MTTR

Uses: MTTR (Hours).

```dax
Previous Month MTTR =
CALCULATE(
    [MTTR (Hours)],
    DATEADD(Dim_Date[Date], -1, MONTH)
)
```

### Previous Month Resolution SLA

Uses: Resolution SLA Compliance.

```dax
Previous Month Resolution SLA =
CALCULATE(
    [Resolution SLA Compliance],
    DATEADD(Dim_Date[Date], -1, MONTH)
)
```

### Previous Year Incidents

Uses: Total Incidents.

```dax
Previous Year Incidents =
CALCULATE(
    [Total Incidents],
    SAMEPERIODLASTYEAR(Dim_Date[Date])
)
```

### YoY Incident Growth %

Uses: Previous Year Incidents, Total Incidents.

```dax
YoY Incident Growth % =
IF(
    NOT ISBLANK([Previous Year Incidents]),
    DIVIDE(
        [Total Incidents] - [Previous Year Incidents],
        [Previous Year Incidents]
    )
)
```

### YTD Incidents

Uses: Total Incidents.

```dax
YTD Incidents =
TOTALYTD(
    [Total Incidents],
    Dim_Date[Date]
)
```

## 06 - Dynamic Measures

### Dynamic Metric Title

```dax
Dynamic Metric Title =
VAR SelectedMetric =
    MAXX(
        SUMMARIZE(
            'Metric Selector',
            'Metric Selector'[Metric Selector],
            'Metric Selector'[Metric Selector Fields]
        ),
        'Metric Selector'[Metric Selector]
    )
RETURN
    COALESCE(SelectedMetric, "Total Incidents")
    & " by Priority"
```

## Interpretation and review notes

- SLA compliance uses Met / (Met + Breached), excluding other statuses.
- Repeat groups use more than one incident per known application/category/root cause combination; this is not confirmed recurrence. Original SQL uses at least 10 and different exclusions.
- Resolved and Closed measures use direct status filters, which can replace a filter on the same column. Test status slicers before interpreting completion metrics.
- Several backlog measures are equivalent aliases: Aged 30+ Days / Backlog 30+ Days; Aged Backlog Rate / Backlog 30+ Days Rate; P1 P2 Backlog / Critical Backlog; Within SLA Backlog / Backlog Within SLA. Retained to avoid breaking visuals.
- Backlog is a fixed snapshot, not a historical daily backlog series.
