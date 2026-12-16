-- Microsoft Fabric Canonical Model DDL
-- Target platform: Microsoft Fabric (target store not specified; syntax aligned to Fabric Warehouse / Lakehouse SQL endpoint superset)
-- Schema assumption: [dbo] (no schema standard supplied). Adjust schema name if organization standards require.
-- NOTE: No nullability, primary key, or foreign key rules were explicitly supplied in Agent 4 mapping or standards.
--       Following Standard #5 and #6, columns are defined without invented PK/FK or NOT NULL constraints.
--       Unresolved items and relationship notes are captured in comments.

/****************************************************************************************
 Data Domain: Student Management
****************************************************************************************/]

-- Canonical Table: STUDENT
CREATE TABLE [dbo].[STUDENT]
(
    STUDENT_ID              VARCHAR(50),      -- canonical STRING; aligned to Data Vault StudentBk (varchar(50))
    FIRST_NAME              VARCHAR(100),     -- canonical STRING
    MIDDLE_NAME             VARCHAR(100),     -- canonical STRING
    LAST_NAME               VARCHAR(100),     -- canonical STRING
    PREFERRED_NAME          VARCHAR(100),     -- canonical STRING
    BIRTH_DATE              DATE,             -- canonical DATE
    GENDER                  VARCHAR(1),       -- canonical STRING, DV uses char(1); coded domain, reference not enforced
    NATIONALITY             VARCHAR(2),       -- canonical STRING, DV uses varchar(2); ISO-like country / nationality code
    NATIVE_LANGUAGE         VARCHAR(50),      -- canonical STRING
    EMAIL                   VARCHAR(255),     -- canonical STRING; profiling for format was NOT_RUN
    GRADE_LEVEL             VARCHAR(10),      -- canonical STRING
    IB_CANDIDATE_CODE       VARCHAR(20),      -- canonical STRING
    ENROLLMENT_STATUS       VARCHAR(20),      -- canonical STRING; coded domain not structurally enforced
    ADMISSION_DATE          DATE,             -- canonical DATE
    HOUSE_OR_HOMEROOM       VARCHAR(30)       -- canonical STRING
);

-- Canonical Table: STUDENT_PROGRAMME_ENROLLMENT
CREATE TABLE [dbo].[STUDENT_PROGRAMME_ENROLLMENT]
(
    STUDENT_ID                  VARCHAR(50),      -- canonical STRING; derived via LnkStudentProgramme -> HubStudent.StudentBk
    PROGRAMME_CODE              VARCHAR(10),      -- canonical STRING; derived via LnkStudentProgramme -> HubProgramme.ProgrammeBk
    SCHOOL_CODE                 VARCHAR(20),      -- canonical STRING; derived via LnkStudentProgramme -> HubSchool.SchoolBk
    CANDIDATE_TYPE              VARCHAR(30),      -- canonical STRING
    PROGRAMME_START_DATE        DATE,             -- canonical DATE (Agent 4: START_DATE)
    EXPECTED_GRADUATION_DATE    DATE,             -- canonical DATE
    PROGRAMME_STATUS            VARCHAR(20)       -- canonical STRING
);

/****************************************************************************************
 Data Domain: Academic Programme and Curriculum
****************************************************************************************/]

-- Canonical Table: PROGRAMME
CREATE TABLE [dbo].[PROGRAMME]
(
    PROGRAMME_CODE  VARCHAR(10),   -- canonical STRING; hub business key
    PROGRAMME_NAME  VARCHAR(100),  -- canonical STRING
    AGE_RANGE       VARCHAR(20)    -- canonical STRING
);

-- Canonical Table: COURSE
CREATE TABLE [dbo].[COURSE]
(
    COURSE_CODE                  VARCHAR(50),   -- canonical STRING; hub business key
    COURSE_NAME                  VARCHAR(200),  -- canonical STRING
    PROGRAMME_CODE               VARCHAR(10),   -- canonical STRING; stored as free-text in DV; structural ambiguity noted (DV-005)
    SUBJECT_GROUP                TINYINT,       -- canonical INTEGER; DV tinyint
    SUBJECT_AREA                 VARCHAR(100),  -- canonical STRING
    COURSE_LEVEL                 VARCHAR(10),   -- canonical STRING; coded domain not structurally enforced
    LANGUAGE_OF_INSTRUCTION      VARCHAR(50),   -- canonical STRING
    RECOMMENDED_TEACHING_HOURS   SMALLINT,      -- canonical INTEGER; DV smallint
    IS_CORE_REQUIREMENT          BIT            -- canonical BOOLEAN; DV bit
);

-- Canonical Table: COURSE_SECTION
CREATE TABLE [dbo].[COURSE_SECTION]
(
    COURSE_SECTION_ID   VARCHAR(120),  -- canonical STRING (Agent 4: COURSE_SECTION_CODE / COURSE_SECTION_ID); opaque BK composed of SchoolCode||TermCode||CourseCode||SectionCode
    SECTION_CODE        VARCHAR(20),   -- canonical STRING
    ROOM                VARCHAR(30),   -- canonical STRING
    SCHEDULE_PERIOD     VARCHAR(30),   -- canonical STRING
    CAPACITY            SMALLINT,      -- canonical INTEGER; DV smallint
    SECTION_STATUS      VARCHAR(20)    -- canonical STRING
);

/****************************************************************************************
 Data Domain: Academic Operations
****************************************************************************************/]

-- Canonical Table: SCHOOL
CREATE TABLE [dbo].[SCHOOL]
(
    SCHOOL_CODE           VARCHAR(20),   -- canonical STRING; hub business key
    SCHOOL_NAME           VARCHAR(200),  -- canonical STRING
    COUNTRY_CODE          VARCHAR(2),    -- canonical STRING
    CITY                  VARCHAR(100),  -- canonical STRING
    TIME_ZONE             VARCHAR(50),   -- canonical STRING
    AUTHORIZED_PROGRAMMES VARCHAR(50)    -- canonical STRING; comma-delimited multi-value attribute in DV (DV-006)
);

-- Canonical Table: ACADEMIC_TERM
CREATE TABLE [dbo].[ACADEMIC_TERM]
(
    ACADEMIC_TERM_CODE  VARCHAR(30),  -- canonical STRING; hub business key
    TERM_NAME           VARCHAR(50),  -- canonical STRING
    ACADEMIC_YEAR       VARCHAR(9),   -- canonical STRING
    START_DATE          DATE,         -- canonical DATE
    END_DATE            DATE,         -- canonical DATE
    INSTRUCTIONAL_DAYS  SMALLINT      -- canonical INTEGER; DV smallint
);

-- Canonical Table: SECTION_OFFERING
CREATE TABLE [dbo].[SECTION_OFFERING]
(
    COURSE_SECTION_ID    VARCHAR(120),  -- canonical STRING; derived via LnkSectionOffering.CourseSectionHk -> HubCourseSection.CourseSectionBk
    COURSE_CODE          VARCHAR(50),   -- canonical STRING; derived via LnkSectionOffering.CourseHk -> HubCourse.CourseBk
    ACADEMIC_TERM_CODE   VARCHAR(30),   -- canonical STRING; derived via LnkSectionOffering.AcademicTermHk -> HubAcademicTerm.AcademicTermBk
    SCHOOL_CODE          VARCHAR(20)    -- canonical STRING; derived via LnkSectionOffering.SchoolHk -> HubSchool.SchoolBk
);

-- Canonical Table: TEACHER
CREATE TABLE [dbo].[TEACHER]
(
    TEACHER_ID           VARCHAR(50),   -- canonical STRING; hub business key
    FIRST_NAME           VARCHAR(100),  -- canonical STRING
    LAST_NAME            VARCHAR(100),  -- canonical STRING
    EMAIL                VARCHAR(255),  -- canonical STRING; profiling for format was NOT_RUN
    DEPARTMENT           VARCHAR(100),  -- canonical STRING
    IB_WORKSHOP_CERTIFIED BIT,          -- canonical BOOLEAN; DV bit
    IS_ACTIVE            BIT           -- canonical BOOLEAN; DV bit
);

-- Canonical Table: SECTION_TEACHER_ASSIGNMENT
CREATE TABLE [dbo].[SECTION_TEACHER_ASSIGNMENT]
(
    COURSE_SECTION_ID  VARCHAR(120),  -- canonical STRING; derived via LnkSectionTeacher.CourseSectionHk -> HubCourseSection.CourseSectionBk
    TEACHER_ID         VARCHAR(50),   -- canonical STRING; derived via LnkSectionTeacher.TeacherHk -> HubTeacher.TeacherBk
    TEACHER_ROLE       VARCHAR(20)    -- canonical STRING; link attribute
);

/****************************************************************************************
 Data Domain: Enrollment Management
****************************************************************************************/]

-- Canonical Table: COURSE_ENROLLMENT
CREATE TABLE [dbo].[COURSE_ENROLLMENT]
(
    STUDENT_ID              VARCHAR(50),   -- canonical STRING; derived via LnkEnrollment.StudentHk -> HubStudent.StudentBk
    COURSE_SECTION_ID       VARCHAR(120),  -- canonical STRING; derived via LnkEnrollment.CourseSectionHk -> HubCourseSection.CourseSectionBk
    ENROLLMENT_STATUS       VARCHAR(20),   -- canonical STRING
    SELECTED_COURSE_LEVEL   VARCHAR(10),   -- canonical STRING; coded domain not structurally enforced
    ENROLLMENT_DATE         DATE,          -- canonical DATE
    DROP_DATE               DATE           -- canonical DATE
);

/****************************************************************************************
 Data Domain: Attendance Management
****************************************************************************************/]

-- Canonical Table: ATTENDANCE_EVENT
CREATE TABLE [dbo].[ATTENDANCE_EVENT]
(
    STUDENT_ID             VARCHAR(50),   -- canonical STRING; derived via LnkAttendance.StudentHk -> HubStudent.StudentBk
    COURSE_SECTION_ID      VARCHAR(120),  -- canonical STRING; derived via LnkAttendance.CourseSectionHk -> HubCourseSection.CourseSectionBk
    ATTENDANCE_DATE        DATE,          -- canonical DATE
    PERIOD_NUMBER          TINYINT,       -- canonical INTEGER; DV tinyint
    ATTENDANCE_STATUS_CODE VARCHAR(10),   -- canonical STRING; coded value, DV lacks enforced FK to RefAttendanceStatus (DV-002)
    MINUTES_LATE           SMALLINT,      -- canonical INTEGER; DV smallint
    ABSENCE_REASON         VARCHAR(200),  -- canonical STRING
    RECORDED_BY            VARCHAR(100),  -- canonical STRING
    RECORDED_TIMESTAMP     DATETIME2(7)   -- canonical TIMESTAMP; DV datetime2(7)
);

-- Canonical Table: ATTENDANCE_STATUS
CREATE TABLE [dbo].[ATTENDANCE_STATUS]
(
    ATTENDANCE_STATUS_CODE  VARCHAR(10),   -- canonical STRING; reference PK
    STATUS_NAME              VARCHAR(50),   -- canonical STRING
    IS_PRESENT               BIT,          -- canonical BOOLEAN; DV bit
    IS_EXCUSED               BIT           -- canonical BOOLEAN; DV bit
);

-- Canonical Table: ATTENDANCE_SUMMARY
CREATE TABLE [dbo].[ATTENDANCE_SUMMARY]
(
    STUDENT_ID               VARCHAR(50),   -- canonical STRING; unresolved: not directly present on BvSatAttendanceSummary; inferred via EnrollmentHk -> LnkEnrollment -> HubStudent
    COURSE_SECTION_ID        VARCHAR(120),  -- canonical STRING; unresolved: not directly present on BvSatAttendanceSummary; inferred via EnrollmentHk -> LnkEnrollment -> HubCourseSection
    DAYS_PRESENT             INT,           -- canonical INTEGER; DV int
    DAYS_LATE                INT,           -- canonical INTEGER; DV int
    DAYS_ABSENT_EXCUSED      INT,           -- canonical INTEGER; DV int
    DAYS_ABSENT_UNEXCUSED    INT,           -- canonical INTEGER; DV int
    ATTENDANCE_PERCENTAGE    DECIMAL(5,2)   -- canonical DECIMAL; DV decimal(5,2)
);

/****************************************************************************************
 Data Domain: Assessment and Achievement
****************************************************************************************/]

-- Canonical Table: ASSESSMENT
CREATE TABLE [dbo].[ASSESSMENT]
(
    ASSESSMENT_CODE  VARCHAR(60),   -- canonical STRING; hub business key
    ASSESSMENT_NAME  VARCHAR(200),  -- canonical STRING
    ASSESSMENT_TYPE  VARCHAR(20),   -- canonical STRING; coded domain not structurally enforced
    IS_INTERNAL      BIT,           -- canonical BOOLEAN; DV bit
    MAX_SCORE        DECIMAL(8,2),  -- canonical DECIMAL; DV decimal(8,2)
    WEIGHT_PERCENT   DECIMAL(5,2)   -- canonical DECIMAL; DV decimal(5,2)
);

-- Canonical Table: ASSESSMENT_RESULT
CREATE TABLE [dbo].[ASSESSMENT_RESULT]
(
    STUDENT_ID          VARCHAR(50),   -- canonical STRING; derived via LnkAssessmentResult.StudentHk -> HubStudent.StudentBk
    ASSESSMENT_CODE     VARCHAR(60),   -- canonical STRING; derived via LnkAssessmentResult.AssessmentHk -> HubAssessment.AssessmentBk
    COURSE_SECTION_ID   VARCHAR(120),  -- canonical STRING; derived via LnkAssessmentResult.CourseSectionHk -> HubCourseSection.CourseSectionBk
    RAW_SCORE           DECIMAL(8,2),  -- canonical DECIMAL; DV decimal(8,2)
    IB_GRADE            TINYINT,       -- canonical INTEGER; DV tinyint
    PREDICTED_GRADE     TINYINT,       -- canonical INTEGER; DV tinyint
    RESULT_TYPE         VARCHAR(20),   -- canonical STRING; coded domain not structurally enforced
    ASSESSMENT_DATE     DATE,          -- canonical DATE (Agent 4: ASSESSED_DATE)
    ASSESSED_BY         VARCHAR(100)   -- canonical STRING
);


-- Unresolved / Ambiguous Items (documented per Fabric standards #6, #7, #9, #10)
-- 1) Target Fabric store (Warehouse vs Lakehouse SQL endpoint) not specified; DDL uses common T-SQL subset.
-- 2) Schema naming conventions not supplied; [dbo] used as placeholder.
-- 3) Primary keys and foreign keys: canonical mapping identifies business keys, but standards forbid inventing PK/FK without explicit rule.
--    No explicit PK/FK DDL is therefore defined. Relationships must be enforced at semantic / modelling level.
-- 4) Nullability: mapping does not state which attributes are mandatory. All columns defined without NOT NULL to avoid assumptions.
-- 5) ATTENDANCE_SUMMARY.STUDENT_ID and ATTENDANCE_SUMMARY.COURSE_SECTION_ID rely on multi-hop derivations via EnrollmentHk.
--    Source mapping documents unresolved governance around these derivations; the same uncertainty applies in this canonical DDL.
