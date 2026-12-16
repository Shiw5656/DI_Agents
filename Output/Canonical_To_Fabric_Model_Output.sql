-- Target: Microsoft Fabric Warehouse (Synapse Data Warehouse in Fabric)
-- Assumption: Standard ANSI SQL DDL compatible with Fabric Warehouse.
-- Schema assumption: dbo (no schema conventions supplied).
-- Unresolved items and modeling notes are captured in comments.

/*
UNRESOLVED / AMBIGUOUS ITEMS
1) Fabric target is not explicitly stated (Warehouse vs. Lakehouse SQL endpoint).
   - Assumption: Fabric Warehouse for this DDL.
2) Schema naming convention is not supplied.
   - Assumption: use [dbo] as default schema.
3) Keys and relationships:
   - Canonical mapping does not declare primary keys, foreign keys, or unique constraints explicitly.
   - We do NOT invent PK/FK constraints; all tables are created without PK/FK unless clearly implied by wording
     like "primary key" (which is not present in the mapping excerpt).
4) Some remarks call out missing governed references (e.g., coded attributes without reference tables).
   - No reference entities (other than ATTENDANCE_STATUS) are formally defined in canonical mapping,
     so no additional FK constraints are generated.
5) ATTENDANCE_SUMMARY mappings to STUDENT_ID and COURSE_SECTION_CODE are marked as "Unresolved" in the
   canonical mapping. We still include these canonical columns in the model but do not define FK constraints.

TYPE MAPPING ASSUMPTIONS (Canonical -> Fabric Warehouse)
- STRING   -> NVARCHAR(variable_length) using the DV column length when available; when the canonical type is
              STRING and DV type is provided with length, we adopt that length.
- INTEGER  -> INT (or SMALLINT/TINYINT where DV indicates smaller type). To preserve DV precision:
              - If DV type = tinyint, use TINYINT.
              - If DV type = smallint, use SMALLINT.
              - If DV type = int, use INT.
- DECIMAL  -> DECIMAL(precision, scale) as per DV mapping.
- DATE     -> DATE.
- TIMESTAMP -> DATETIME2(7) as per DV mapping.
- BOOLEAN  -> BIT.

NULLABILITY
- Canonical mapping does not specify NULL vs NOT NULL.
- Per standards, we do not invent business rules; all columns are created as NULLABLE (no NOT NULL clause).

CONSTRAINTS
- No PRIMARY KEY, FOREIGN KEY, or UNIQUE constraints are generated due to lack of explicit key specification
  in the canonical mapping. Logical keys can be added later once formally defined.
*/

------------------------------------------------------------
-- Data Domain: Student Management
------------------------------------------------------------

CREATE TABLE [dbo].[STUDENT] (
    [STUDENT_ID]              NVARCHAR(50),
    [FIRST_NAME]              NVARCHAR(100),
    [MIDDLE_NAME]             NVARCHAR(100),
    [LAST_NAME]               NVARCHAR(100),
    [PREFERRED_NAME]          NVARCHAR(100),
    [BIRTH_DATE]              DATE,
    [GENDER]                  NVARCHAR(1),
    [NATIONALITY]             NVARCHAR(2),
    [NATIVE_LANGUAGE]         NVARCHAR(50),
    [EMAIL]                   NVARCHAR(255),
    [GRADE_LEVEL]             NVARCHAR(10),
    [IB_CANDIDATE_CODE]       NVARCHAR(20),
    [ENROLLMENT_STATUS]       NVARCHAR(20),
    [ADMISSION_DATE]          DATE,
    [HOUSE_OR_HOMEROOM]       NVARCHAR(30)
);

CREATE TABLE [dbo].[STUDENT_PROGRAMME_ENROLLMENT] (
    [STUDENT_ID]                  NVARCHAR(50),
    [PROGRAMME_CODE]              NVARCHAR(10),
    [SCHOOL_CODE]                 NVARCHAR(20),
    [CANDIDATE_TYPE]              NVARCHAR(30),
    [START_DATE]                  DATE,
    [EXPECTED_GRADUATION_DATE]    DATE,
    [PROGRAMME_STATUS]            NVARCHAR(20)
);

------------------------------------------------------------
-- Data Domain: Academic Programme and Curriculum
------------------------------------------------------------

CREATE TABLE [dbo].[PROGRAMME] (
    [PROGRAMME_CODE]  NVARCHAR(10),
    [PROGRAMME_NAME]  NVARCHAR(100),
    [AGE_RANGE]       NVARCHAR(20)
);

CREATE TABLE [dbo].[COURSE] (
    [COURSE_CODE]             NVARCHAR(50),
    [COURSE_NAME]             NVARCHAR(200),
    [PROGRAMME_CODE]          NVARCHAR(10),
    [SUBJECT_GROUP]           TINYINT,
    [SUBJECT_AREA]            NVARCHAR(100),
    [COURSE_LEVEL]            NVARCHAR(10),
    [LANGUAGE_OF_INSTRUCTION] NVARCHAR(50),
    [TEACHING_HOURS]          SMALLINT,
    [IS_CORE]                 BIT
);

CREATE TABLE [dbo].[COURSE_SECTION] (
    [COURSE_SECTION_CODE] NVARCHAR(120),
    [SECTION_CODE]        NVARCHAR(20),
    [ROOM]                NVARCHAR(30),
    [SCHEDULE_PERIOD]     NVARCHAR(30),
    [CAPACITY]            SMALLINT,
    [SECTION_STATUS]      NVARCHAR(20)
);

------------------------------------------------------------
-- Data Domain: Academic Operations
------------------------------------------------------------

CREATE TABLE [dbo].[SCHOOL] (
    [SCHOOL_CODE]           NVARCHAR(20),
    [SCHOOL_NAME]           NVARCHAR(200),
    [COUNTRY_CODE]          NVARCHAR(2),
    [CITY]                  NVARCHAR(100),
    [TIME_ZONE]             NVARCHAR(50),
    [AUTHORIZED_PROGRAMMES] NVARCHAR(50)  -- Note: comma-delimited multi-value attribute per DV-006
);

CREATE TABLE [dbo].[ACADEMIC_TERM] (
    [ACADEMIC_TERM_CODE]  NVARCHAR(30),
    [TERM_NAME]           NVARCHAR(50),
    [ACADEMIC_YEAR]       NVARCHAR(9),
    [START_DATE]          DATE,
    [END_DATE]            DATE,
    [INSTRUCTIONAL_DAYS]  SMALLINT
);

CREATE TABLE [dbo].[SECTION_OFFERING] (
    [COURSE_SECTION_CODE]  NVARCHAR(120),
    [COURSE_CODE]          NVARCHAR(50),
    [ACADEMIC_TERM_CODE]   NVARCHAR(30),
    [SCHOOL_CODE]          NVARCHAR(20)
);

CREATE TABLE [dbo].[TEACHER] (
    [TEACHER_ID]            NVARCHAR(50),
    [FIRST_NAME]            NVARCHAR(100),
    [LAST_NAME]             NVARCHAR(100),
    [EMAIL]                 NVARCHAR(255),
    [DEPARTMENT]            NVARCHAR(100),
    [IB_WORKSHOP_CERTIFIED] BIT,
    [IS_ACTIVE]             BIT
);

CREATE TABLE [dbo].[SECTION_TEACHER_ASSIGNMENT] (
    [COURSE_SECTION_CODE] NVARCHAR(120),
    [TEACHER_ID]          NVARCHAR(50),
    [TEACHER_ROLE]        NVARCHAR(20)
);

------------------------------------------------------------
-- Data Domain: Enrollment Management
------------------------------------------------------------

CREATE TABLE [dbo].[COURSE_ENROLLMENT] (
    [STUDENT_ID]        NVARCHAR(50),
    [COURSE_SECTION_CODE] NVARCHAR(120),
    [ENROLLMENT_STATUS] NVARCHAR(20),
    [COURSE_LEVEL]      NVARCHAR(10),
    [ENROLL_DATE]       DATE,
    [DROP_DATE]         DATE
);

------------------------------------------------------------
-- Data Domain: Attendance Management
------------------------------------------------------------

CREATE TABLE [dbo].[ATTENDANCE_EVENT] (
    [STUDENT_ID]             NVARCHAR(50),
    [COURSE_SECTION_CODE]    NVARCHAR(120),
    [ATTENDANCE_DATE]        DATE,
    [PERIOD_NUMBER]          TINYINT,
    [ATTENDANCE_STATUS_CODE] NVARCHAR(10),
    [MINUTES_LATE]           SMALLINT,
    [ABSENCE_REASON]         NVARCHAR(200),
    [RECORDED_BY]            NVARCHAR(100),
    [RECORDED_DTS]           DATETIME2(7)
);

CREATE TABLE [dbo].[ATTENDANCE_STATUS] (
    [ATTENDANCE_STATUS_CODE] NVARCHAR(10),
    [STATUS_NAME]            NVARCHAR(50),
    [IS_PRESENT]             BIT,
    [IS_EXCUSED]            BIT
);

CREATE TABLE [dbo].[ATTENDANCE_SUMMARY] (
    [STUDENT_ID]             NVARCHAR(50),
    [COURSE_SECTION_CODE]    NVARCHAR(120),
    [DAYS_PRESENT]           INT,
    [DAYS_LATE]              INT,
    [DAYS_ABSENT_EXCUSED]    INT,
    [DAYS_ABSENT_UNEXCUSED]  INT,
    [ATTENDANCE_PERCENT]     DECIMAL(5,2)
    -- Note: STUDENT_ID and COURSE_SECTION_CODE mappings are marked as Unresolved in canonical source.
);

------------------------------------------------------------
-- Data Domain: Assessment and Achievement
------------------------------------------------------------

CREATE TABLE [dbo].[ASSESSMENT] (
    [ASSESSMENT_CODE]  NVARCHAR(60),
    [ASSESSMENT_NAME]  NVARCHAR(200),
    [ASSESSMENT_TYPE]  NVARCHAR(20),
    [IS_INTERNAL]      BIT,
    [MAX_SCORE]        DECIMAL(8,2),
    [WEIGHT_PERCENT]   DECIMAL(5,2)
);

CREATE TABLE [dbo].[ASSESSMENT_RESULT] (
    [STUDENT_ID]          NVARCHAR(50),
    [ASSESSMENT_CODE]     NVARCHAR(60),
    [COURSE_SECTION_CODE] NVARCHAR(120),
    [RAW_SCORE]           DECIMAL(8,2),
    [IB_GRADE]            TINYINT,
    [PREDICTED_GRADE]     TINYINT,
    [RESULT_TYPE]         NVARCHAR(20),
    [ASSESSED_DATE]       DATE,
    [ASSESSED_BY]         NVARCHAR(100)
);
