-- Synthetic demo, not original course code.
-- Runs in a disposable transaction; no real identities or credentials.
BEGIN;

CREATE TEMP TABLE portfolio_students (
    student_id varchar(20) PRIMARY KEY
);

CREATE TEMP TABLE portfolio_teaching_tasks (
    task_id varchar(20) PRIMARY KEY
);

CREATE TEMP TABLE portfolio_grades (
    grade_id varchar(20) PRIMARY KEY,
    student_id varchar(20) NOT NULL REFERENCES portfolio_students(student_id),
    task_id varchar(20) NOT NULL REFERENCES portfolio_teaching_tasks(task_id),
    score numeric(5,2) NOT NULL CHECK (score BETWEEN 0 AND 100),
    UNIQUE (student_id, task_id)
);

INSERT INTO portfolio_students VALUES ('DEMO-S1'), ('DEMO-S2');
INSERT INTO portfolio_teaching_tasks VALUES ('DEMO-T1'), ('DEMO-T2');
INSERT INTO portfolio_grades VALUES
    ('DEMO-G1', 'DEMO-S1', 'DEMO-T1', 0),
    ('DEMO-G2', 'DEMO-S2', 'DEMO-T1', 100);

-- Expected valid_count = 2, failing_count = 1
SELECT COUNT(*) AS valid_count
FROM portfolio_grades WHERE score BETWEEN 0 AND 100;
SELECT COUNT(*) AS failing_count
FROM portfolio_grades WHERE score < 60;

-- Negative examples: run separately in an appropriate test transaction.
-- Score out of range:
-- INSERT INTO portfolio_grades VALUES ('DEMO-G3', 'DEMO-S1', 'DEMO-T2', 101);
-- Duplicate (student_id, task_id):
-- INSERT INTO portfolio_grades VALUES ('DEMO-G4', 'DEMO-S1', 'DEMO-T1', 80);
-- Missing student:
-- INSERT INTO portfolio_grades VALUES ('DEMO-G5', 'MISSING', 'DEMO-T2', 80);

ROLLBACK;
