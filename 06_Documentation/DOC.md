# Myna Mahila Foundation — Data Analyst Intern Technical Assignment

## Project Overview

This project analyses a synthetic user engagement dataset provided as part of the Myna Mahila Foundation Data Analyst Intern Technical Assignment.

The objective was to demonstrate a structured analytical workflow covering data understanding, data quality assessment, cleaning, SQL analysis, dashboard development, insight generation and documentation.

The analysis focuses on registered users, platform events, chatbot engagement and user activity following registration.

## Dataset Overview

The original workbook contained four sheets:

| Sheet | Description |
|---|---|
| `users` | Registered user information |
| `events` | User activity and platform event records |
| `chatbot_interactions` | Chatbot interaction records |
| `data_dictionary` | Dataset field descriptions |

### Cleaned Dataset

After applying the documented cleaning rules, the analytical dataset contained:

| Table | Cleaned Records |
|---|---:|
| `clean_users` | 120 |
| `clean_events` | 1,378 |
| `clean_chatbot` | 450 |

The workbook also preserves raw data and separate exception sheets for records excluded from specific analyses.

## Project Structure

```text
Myna_Data_Analyst_Assignment/
│
├── 01_Raw_Data/
│   └── Original dataset
│
├── 02_Cleaned_Data/
│   └── Myna_Analysis_Working_Copy_REPAIRED.xlsx
│
├── 03_SQL_Queries/
│   ├── myna_analytics.db
│   └── myna_analysis_queries.sql
│
├── 04_Dashboard/
│   └── Myna_Dashboard.pdf
│
├── 05_Insights_Report/
│   └── Myna_Insight_Note.pdf
│
└── 06_Documentation/
    └── README.md
```

## Data Cleaning and Quality Decisions

The following issues were identified and handled:

| Issue | Record | Action |
|---|---|---|
| Exact duplicate user record | U0015 | Removed duplicate copy |
| Exact duplicate event record | E00006 | Removed duplicate copy |
| Exact duplicate chatbot record | C00041 | Removed duplicate copy |
| Missing state | U0008 | Retained; displayed as `Not recorded` in analysis |
| Missing acquisition channel | U0020 | Retained without imputation |
| Event references nonexistent user | E00011 | Moved to `quarantined_events`; excluded from clean event analysis |
| Unknown event name | E00021 | Moved to `flagged_events`; excluded from event category analysis |
| Missing event timestamp | E00031 | Retained; excluded from monthly activity calculations |
| Missing chatbot topic | C00013 | Replaced with `Unknown` |
| Negative message count | C00026 | Original value preserved; invalid value excluded from valid message-count calculations using a separate clean field |

The cleaning log in the workbook documents the identified issues and the decisions applied.

### Data Quality Principles

- Exact duplicate records were removed without deleting valid distinct activities.
- Missing values were not automatically imputed where no reliable replacement could be established.
- Records with unmatched user identifiers were separated from the analytical dataset.
- Invalid or unknown event categories were retained in an exception sheet for traceability.
- Records with missing timestamps were excluded only from time-dependent calculations.
- Original problematic values were preserved where necessary to maintain an audit trail.

## SQL Analysis

The cleaned datasets were imported into SQLite for querying.

The SQL script contains seven analytical queries:

1. Count unique registered users overall and by state.
2. Count events by event name and platform.
3. Identify distinct chatbot starters and calculate their percentage of registered users.
4. Calculate monthly active users.
5. Generate a user-level summary containing signup date, event count, chatbot interaction count and latest activity.
6. Rank states by registered users using a SQL window function.
7. Identify users active in their signup month but inactive in the immediately following calendar month.

### Metric Definitions

**Monthly Active Users (MAU):** Distinct registered users with at least one valid event timestamp in a given calendar month.

**Chatbot Starters:** Distinct registered users with at least one `chatbot_start` event.

**Chatbot Interaction Users:** Distinct users appearing in the chatbot interaction records. This is a separate measure from chatbot starters.

**Next-Month Retention:** Among users active during their signup calendar month, the proportion who also recorded at least one event during the immediately following calendar month.

The user-level summary aggregates event and chatbot records separately before joining them to the user table. This prevents event and interaction records from multiplying each other during joins.

## Dashboard

The Excel dashboard contains five visualisations:

1. Monthly Active Users
2. Registered Users by State
3. Events by Event Name and Platform
4. Chatbot Starter Rate Among Registered Users
5. User Activity After Signup

The dashboard is supported by audited summary tables in the `Dashboard_Data` sheet.

## Key Analytical Findings

### 1. Next-Month Activity

- 81 users were active during their signup calendar month.
- 75 of those users were also active in the immediately following calendar month.
- Next-month retention among signup-month active users was **92.6%**.

### 2. Monthly Active Users

| Month | Active Users |
|---|---:|
| August 2026 | 33 |
| September 2026 | 69 |
| October 2026 | 102 |
| November 2026 | 87 |
| December 2026 | 52 |
| January 2027 | 13 |

Activity peaked in October 2026. January 2027 is a partial month, with the latest event timestamp recorded on 17 January 2027.

### 3. Chatbot Engagement

- 90 distinct registered users recorded a `chatbot_start` event.
- Chatbot starter rate: **75%** of registered users.
- 119 distinct users appeared in chatbot interaction records.
- Difference between interaction users and recorded starters: 29 users.

The discrepancy suggests a need to review event instrumentation and the definitions used across chatbot tracking sources.

Across 450 chatbot interactions:

| Response Status | Interactions |
|---|---:|
| Answered | 335 |
| Escalated | 60 |
| Unanswered | 55 |

## Recommendations

1. Reconcile chatbot-start events with chatbot interaction records by standardising event definitions and checking user identifier consistency.
2. Review unanswered and escalated chatbot interactions by topic and resolution outcome to identify recurring issues and opportunities to improve chatbot effectiveness.

## Limitations

- The supplied dataset is synthetic and does not represent verified real-world programme outcomes.
- The observation period is limited.
- January 2027 is incomplete.
- Calendar-month retention does not measure a rolling 30-day retention period.
- The chatbot tracking discrepancy cannot be fully explained using the supplied fields alone.

Additional data that would improve the analysis includes pseudonymised user-level event and chatbot logs with consistent identifiers, documented event definitions, complete follow-up windows, and chatbot escalation and resolution outcomes.

## Tools and Learning Agility

Tools used:

- Microsoft Excel for data inspection, cleaning, formulas, summary tables and dashboard visualisations.
- SQLite and DB Browser for SQLite for database creation, data import and analytical queries.
- SQL for aggregation, joins, common table expressions, date-based analysis and window functions.

The work also involved validating distinct-user and user-month metrics, reviewing join behaviour and separating data quality exceptions from the analytical dataset.

## AI Usage Disclosure

ChatGPT was used as an assistance tool for workflow planning, drafting and reviewing cleaning rules, developing and debugging formulas and SQL queries, and reviewing analytical outputs.

Spreadsheet transformations, database operations, query execution and result validation were carried out as part of the practical assignment workflow. AI-assisted suggestions were checked against the supplied dataset and analytical results before inclusion.

---

**Project:** Myna Mahila Foundation — Data Analyst Intern Technical Assignment  
**Dataset:** Synthetic user engagement dataset  
**Analysis tools:** Microsoft Excel, SQLite and SQL