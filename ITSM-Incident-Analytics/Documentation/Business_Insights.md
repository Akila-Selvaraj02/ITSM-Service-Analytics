# ITSM Service Analytics — Business insights

## Executive summary

Based on the dashboard results confirmed during project development, 25,000 incidents were analyzed. 24,709 were resolved or closed (98.84%), leaving 291 active backlog incidents. High completion does not establish timely resolution.

| Area | Finding | Recommended action |
|---|---|---|
| Response SLA | 79.21%, 10.79 percentage points below 90% target | Review acknowledgement queues and escalation alerts |
| Resolution SLA | 70.28%, 19.72 points below target | Investigate resolution bottlenecks and impending breaches |
| Backlog | 247 of 291 overdue (84.88%) | Daily overdue reviews and ownership tracking |
| Aging | 115 in 30+ Days bucket; oldest 60.51 days | Assign recovery plans for aged tickets |
| Priority | 37 P1/P2 backlog incidents | Prioritize by urgency and business impact |
| Application | Core Banking 6,347; top four applications 19,570 (78.28%) | Focus stability reviews on Core Banking, Customer Portal, Payment Portal and Reporting Platform |
| Root cause | Configuration Error leads known causes | Review configuration and change controls |
| Workload | Application Support 8,604 incidents and 91 backlog | Review workload allocation and staffing |
| Resolution efficiency | Database Support MTTR 42.84 hours; Network Operations 30.93 hours | Investigate complexity, dependencies and resolution delays |
| Classification | 220 unknown applications; 150 unknown assignment groups | Improve mandatory classification and quality checks |

## Measurement notes

- Overall MTTR: 34.99 hours. Average uses available resolution durations.
- SLA rates use Met / (Met + Breached); unknown and unresolved SLA statuses are excluded. 90% is a project benchmark.
- Backlog is a fixed end-of-2025 snapshot, calculated at 2026-01-01 00:00 in Pandas.
- Repeat group coverage: 24,316 / 25,000 = 97.26%, across 32 groups. DAX groups known application, category and root cause combinations with more than one incident. This is not confirmed recurrence. The original SQL uses a threshold of at least 10 and different exclusions, so the two are not equivalent.
- Incident volume is not normalized for usage, staffing or complexity. Recommendations are proposed actions, not demonstrated causal findings or realized improvements.
- Dashboard values are previously reported project results; no live SQL or Power BI execution was performed for this documentation.
