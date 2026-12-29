# Student Information Management | Database Coursework

Java Swing · JDBC · openGauss · SQL

A university database course project completed by a four-person team. The system manages students, courses, teaching tasks, grades and user roles. This public portfolio documents my contribution and the database design rather than redistributing the original team submission.

中文：数据库系统课程设计。这里展示系统设计、个人参与的数据库完整性与管理员数据检查，以及脱敏 SQL 示例。

## My contribution

- Worked on database integrity and administrator overview / data-quality panels.
- Used SQL to obtain database and business-record counts, check valid grade ranges, identify failing grades and inspect student/teacher account counts.
- Used JDBC to query openGauss and display results as metric cards and tables in the Java Swing interface.
- Checked the grade-to-credit update path by comparing database results with the interface after a grade change.

## Database model

The original database has nine core tables, business views, constraints and triggers.

```mermaid
erDiagram
    DEPARTMENTS ||--o{ MAJORS : contains
    MAJORS ||--o{ CLASSES : contains
    CLASSES ||--o{ STUDENTS : contains
    DEPARTMENTS ||--o{ TEACHERS : employs
    DEPARTMENTS ||--o{ COURSES : offers
    COURSES ||--o{ TEACHING_TASKS : scheduled_as
    TEACHERS ||--o{ TEACHING_TASKS : teaches
    CLASSES ||--o{ TEACHING_TASKS : attends
    STUDENTS ||--o{ GRADES : receives
    TEACHING_TASKS ||--o{ GRADES : records
    STUDENTS o|--o{ USERS : linked_to
    TEACHERS o|--o{ USERS : linked_to
```

| Mechanism | Purpose |
| --- | --- |
| Primary and foreign keys | Maintain valid relational references |
| CHECK (grade BETWEEN 0 AND 100) | Enforce score boundaries |
| UNIQUE (student, teaching task) | Prevent duplicate grade records |
| Business views | Support joined grade and teaching-task queries |
| Grade-change trigger | Recalculate student credit after grade insert, update or delete |
| Student-insert trigger | Create a corresponding student account |

## Application architecture

```mermaid
flowchart LR
    UI["Swing overview and data-quality panels"] --> JDBC["JDBC data access"]
    JDBC --> DB["openGauss tables, views, constraints and triggers"]
    DB --> JDBC --> UI
```

The overview panel displays student, teacher, course and grade counts. The data-quality panel adds table/view counts, teaching task and account counts, grade-range checks and joined student-grade results. These are monitoring queries rather than a guarantee that all data defects are detected.

## Review the work

- [Verification case study](docs/verification.md): how to verify database rules and UI consistency.
- [Synthetic SQL demo](examples/integrity-demo.sql): a small, isolated exercise with invented IDs, illustrating grade constraints, foreign keys and uniqueness. It is not the original coursework SQL.

The original coursework, personal records, credentials, full report and team source code are not included in this public repository. The published SQL example is a newly prepared illustrative exercise; it has not been independently run against openGauss as part of this publication.

## 中文说明

团队：4 人课程设计。个人参与数据库完整性、管理员概览、数据质量校验。公开版不包含原始报告、真实身份信息、连接密码或未经许可的团队源码；不将团队所有成果归为个人独立开发。
