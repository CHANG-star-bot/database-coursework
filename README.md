# 数据库系统课程设计：学生教务管理系统

这是我在学校数据库系统课程中做的一个四人小组项目，主要实现学生信息、课程、教学任务、成绩和用户账号的管理。

## 技术栈

- Java Swing：实现桌面界面
- JDBC：连接数据库，执行 SQL
- openGauss：存储业务数据
- SQL：建表、查询、视图、约束和触发器

## 我负责的部分

我主要负责数据库完整性、管理员总览以及数据质量检查这几个部分。

在管理员总览页面，可以看到学生、教师、课程、成绩等数据的统计结果；数据质量检查页面则会进一步检查成绩范围、不及格记录以及学生和教师的账号数量等。

这一部分我主要需要解决的是，如何通过 SQL 查询得到正确的结果，并将它展示在 Java 界面上。比如修改一条成绩后，需要检查数据库中的学分是否通过触发器更新，以及界面中显示的结果是否一致。

## 数据库设计

整个项目设计了 9 张核心表，主要关系如下：

```mermaid
erDiagram
    DEPARTMENTS ||--o{ MAJORS : "包含"
    MAJORS ||--o{ CLASSES : "包含"
    CLASSES ||--o{ STUDENTS : "包含"
    DEPARTMENTS ||--o{ TEACHERS : "所属"
    DEPARTMENTS ||--o{ COURSES : "开设"
    COURSES ||--o{ TEACHING_TASKS : "安排"
    TEACHERS ||--o{ TEACHING_TASKS : "授课"
    CLASSES ||--o{ TEACHING_TASKS : "上课"
    STUDENTS ||--o{ GRADES : "成绩"
    TEACHING_TASKS ||--o{ GRADES : "成绩"
    STUDENTS o|--o{ USERS : "账号"
    TEACHERS o|--o{ USERS : "账号"
```

为了保证数据的正确性，项目主要使用了以下几种约束和机制：

| 内容 | 作用 |
| --- | --- |
| 主键、外键 | 保证各张表之间的数据关系正确 |
| CHECK | 限制成绩只能在 0～100 之间 |
| UNIQUE | 防止同一个学生在同一个教学任务中出现重复成绩 |
| 视图 | 方便查询学生成绩、教师任务等多表数据 |
| 成绩触发器 | 添加、修改或删除成绩后，重新计算学生学分 |
| 学生触发器 | 新增学生时创建相应账号 |

## 系统界面与数据库交互

```text
Java Swing 界面
    ↓
JDBC 执行 SQL
    ↓
openGauss 数据库
    ↓
查询结果返回到界面
```

## 项目资料

- [数据库验证记录与思路](docs/verification.md)
- [SQL 约束练习示例](examples/integrity-demo.sql)

由于这是小组课设，仓库中仅保留项目设计、我负责的内容和脱敏后的 SQL 练习示例，未上传原始课程报告、学生信息、数据库密码及完整小组源码。示例用于说明约束设计，不是原课设的完整代码，也还没有重新在 openGauss 中运行验证。
