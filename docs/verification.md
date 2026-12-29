# Database verification case study

## Original design reviewed

| Rule / feature | Example of expected behavior |
| --- | --- |
| Grade range 0–100 | 0 and 100 are valid; -1 and 101 must be rejected |
| Student and teaching-task references | A grade cannot reference a missing student or task |
| Composite uniqueness | One student cannot have two grade rows for the same task |
| Credit recalculation | A grade change triggers recalculation; query student credit and compare it with the UI |
| Account linkage | Student insertion creates a corresponding user; recount accounts and verify the relationship |
| Administrator data-quality panel | Compare counts shown in the UI with independent SQL queries |

These cases are representative of the rules in the original course schema; they are not a newly executed test report.

## Personal contribution and example query patterns

The original data-quality panel queried the database for core table and view counts, followed by counts of student, teacher, course, grade, teaching-task and user rows. It also separated valid grades and failing grades, and displayed a joined grade view.

Equivalent conceptual checks, using generic table names:

```sql
SELECT COUNT(*) FROM grades WHERE score BETWEEN 0 AND 100;
SELECT COUNT(*) FROM grades WHERE score < 60;
SELECT role, COUNT(*) FROM users GROUP BY role;
```

These are illustrative names, not the original schema or real data. Checking that an account count matches a student count is not sufficient by itself to prove every student has exactly one account; a row-level relationship check is also useful.

## How to investigate a mismatch

1. Reproduce the UI action and note the affected record ID.
2. Query the database directly using that ID.
3. Check whether the corresponding trigger or constraint ran as expected.
4. Reload the affected UI data and compare with the database.
5. Preserve evidence and identify whether the issue is in the data, SQL or UI refresh.

For an interview, I would distinguish the design implemented by the team, the portions I personally worked on, and any new test that I have not yet executed.
