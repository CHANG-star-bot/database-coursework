-- 脱敏练习示例，不是原课设源码。
-- 在临时事务内演示，不含真实学生信息及密码。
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

-- 预期：有效成绩 2 条，不及格 1 条。
SELECT COUNT(*) AS valid_count
FROM portfolio_grades WHERE score BETWEEN 0 AND 100;
SELECT COUNT(*) AS failing_count
FROM portfolio_grades WHERE score < 60;

-- 异常场景，建议在单独的测试事务中执行。
-- 成绩超出范围：
-- INSERT INTO portfolio_grades VALUES ('DEMO-G3', 'DEMO-S1', 'DEMO-T2', 101);
-- 同一个学生、教学任务重复录入：
-- INSERT INTO portfolio_grades VALUES ('DEMO-G4', 'DEMO-S1', 'DEMO-T1', 80);
-- 学生不存在：
-- INSERT INTO portfolio_grades VALUES ('DEMO-G5', 'MISSING', 'DEMO-T2', 80);

ROLLBACK;
