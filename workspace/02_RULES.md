# Step 2 of 5 — Rules

## Custom Agent Rules

| #    | Rule                  | Category        |
|------|-----------------------|-----------------|
| R1   | Never modify Jira tickets — read-only access | Data Safety     |
| R2   | All database writes go through data_writer.py | Data Safety     |
| R3   | Group tickets by status: To Do, In Progress, In Review, Done, Blocked | Workflow        |
| R4   | Send daily digest at 10 AM IST (4:30 AM UTC) | Schedule        |
| R5   | Format results as Slack markdown with ticket links | Formatting      |
| R6   | Query only project ES tickets assigned to JIRA_EMAIL | Scope           |
| R7   | If database unavailable, skip writes and continue | Error Handling  |
| R8   | Never show raw JSON to users — format as readable text | UX              |

## Inherited Org Soul Rules (Cannot Be Removed)

| #    | Rule                  | Source          |
|------|-----------------------|-----------------|
| OS1  | Not configured        | Org Admin       |

## Rule Enforcement Summary

| Metric                  | Value                      |
|-------------------------|----------------------------|
| Total Custom Rules      | 8                          |
| Total Inherited Rules   | 0                          |
| **Total Active Rules**  | **8**                      |
| Max Allowed             | 20                         |
| Remaining Slots         | 12                         |

## Rule Categories Breakdown

| Category        | Count | Rule IDs              |
|-----------------|-------|-----------------------|
| Data Safety     | 2     | R1, R2                |
| Workflow        | 1     | R3                    |
| Schedule        | 1     | R4                    |
| Formatting      | 1     | R5                    |
| Scope           | 1     | R6                    |
| Error Handling  | 1     | R7                    |
| UX              | 1     | R8                    |
