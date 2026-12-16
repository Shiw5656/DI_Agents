# Data Vault Glossary and Data Dictionary

## Executive Overview

This document provides a comprehensive data dictionary and glossary for the International Baccalaureate (IB) School Data Vault model. The model integrates data across several core academic domains: Student, Teacher, Course, Enrollment, Attendance, and Assessment. It is designed to deliver a consistent, traceable, and historically accurate view of academic operations, which is essential for monitoring student performance, managing enrollments, and supporting institutional planning. The data is organized into Hub, Link, and Satellite tables, with additional Reference and Business Vault tables to support specific business functions.

## Table Inventory

| Schema | Table Name | Table Type | Business Description |
|---|---|---|---|
| Ib | HubStudent | Hub | Represents a unique student. |
| Ib | HubTeacher | Hub | Represents a unique teacher or staff member. |
| Ib | HubCourse | Hub | Represents a unique course offering. |
| Ib | HubCourseSection | Hub | Represents a specific section of a course for a given term and school. |
| Ib | HubSchool | Hub | Represents a unique IB school. |
| Ib | HubAcademicTerm | Hub | Represents a unique academic term (e.g., 2025-FALL). |
| Ib | HubProgramme | Hub | Represents a unique IB programme (e.g., PYP, MYP, DP, CP). |
| Ib | HubAssessment | Hub | Represents a unique assessment component (e.g., exam, internal assessment). |
| Ib | LnkSectionOffering | Link | Connects a course section with its corresponding course, academic term, and school. |
| Ib | LnkSectionTeacher | Link | Connects a course section to an assigned teacher and their role. |
| Ib | LnkStudentProgramme | Link | Connects a student to an academic programme at a school. |
| Ib | LnkEnrollment | Link | Connects a student to a course section they are enrolled in. |
| Ib | LnkAttendance | Link | Records a student's attendance for a specific course section on a given date and period. |
| Ib | LnkAssessmentResult | Link | Connects a student's assessment result to the student, assessment, and course section. |
| Ib | SatStudentPersonal | Satellite | Stores personal and personally identifiable information (PII) for a student. |
| Ib | SatStudentAcademic | Satellite | Stores academic attributes for a student. |
| Ib | SatTeacherDetails | Satellite | Stores descriptive attributes for a teacher. |
| Ib | SatCourseDetails | Satellite | Stores descriptive attributes for a course. |
| Ib | SatCourseSectionDetails | Satellite | Stores descriptive attributes for a course section. |
| Ib | SatSchoolDetails | Satellite | Stores descriptive attributes for a school. |
| Ib | SatAcademicTermDetails | Satellite | Stores descriptive attributes for an academic term. |
| Ib | SatProgrammeDetails | Satellite | Stores descriptive attributes for an IB programme. |
| Ib | SatAssessmentDetails | Satellite | Stores descriptive attributes for an assessment. |
| Ib | SatEnrollmentDetails | Satellite | Stores descriptive attributes related to a student's enrollment in a course section. |
| Ib | SatStudentProgrammeDetails | Satellite | Stores descriptive attributes related to a student's participation in an academic programme. |
| Ib | SatAttendanceDetails | Satellite | Stores descriptive attributes for an attendance event. |
| Ib | SatAssessmentResult | Satellite | Stores scores and grades for a student's assessment result. |
| Ib | RefAttendanceStatus | Reference | A reference table defining attendance status codes. |
| Ib | BvSatAttendanceSummary | Business Vault | A computed satellite that summarizes student attendance for an enrollment. |

## Column Data Dictionary

### HubStudent (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Hash key for the student | binary(32) | PK, HK | |
| StudentBk | Business key for the student (school student ID) | varchar(50) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### HubTeacher (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| TeacherHk | Hash key for the teacher | binary(32) | PK, HK | |
| TeacherBk | Business key for the teacher (staff ID) | varchar(50) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### HubCourse (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseHk | Hash key for the course | binary(32) | PK, HK | |
| CourseBk | Business key for the course (e.g., MATH-AA-HL) | varchar(50) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### HubCourseSection (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseSectionHk | Hash key for the course section | binary(32) | PK, HK | |
| CourseSectionBk | Business key for the course section (SchoolCode||TermCode||CourseCode||SectionCode) | varchar(120) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### HubSchool (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SchoolHk | Hash key for the school | binary(32) | PK, HK | |
| SchoolBk | Business key for the school (IB school code) | varchar(20) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### HubAcademicTerm (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AcademicTermHk | Hash key for the academic term | binary(32) | PK, HK | |
| AcademicTermBk | Business key for the academic term (e.g., 2025-FALL) | varchar(30) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### HubProgramme (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| ProgrammeHk | Hash key for the programme | binary(32) | PK, HK | |
| ProgrammeBk | Business key for the programme (PYP, MYP, DP, CP) | varchar(10) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### HubAssessment (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentHk | Hash key for the assessment | binary(32) | PK, HK | |
| AssessmentBk | Business key for the assessment (e.g., MATH-AA-HL-IA) | varchar(60) | BK, UQ | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### LnkSectionOffering (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SectionOfferingHk | Hash key for the link | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| CourseHk | Foreign key to HubCourse | binary(32) | FK | HubCourse |
| AcademicTermHk | Foreign key to HubAcademicTerm | binary(32) | FK | HubAcademicTerm |
| SchoolHk | Foreign key to HubSchool | binary(32) | FK | HubSchool |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### LnkSectionTeacher (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SectionTeacherHk | Hash key for the link | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| TeacherHk | Foreign key to HubTeacher | binary(32) | FK | HubTeacher |
| TeacherRole | Role of the teacher in the section | varchar(20) | | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### LnkStudentProgramme (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentProgrammeHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| ProgrammeHk | Foreign key to HubProgramme | binary(32) | FK | HubProgramme |
| SchoolHk | Foreign key to HubSchool | binary(32) | FK | HubSchool |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### LnkEnrollment (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### LnkAttendance (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| AttendanceDate | Date of the attendance event | date | | |
| PeriodNumber | Class period number | tinyint | | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### LnkAssessmentResult (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentResultHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| AssessmentHk | Foreign key to HubAssessment | binary(32) | FK | HubAssessment |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatStudentPersonal (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Foreign key to HubStudent | binary(32) | PK, FK | HubStudent |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| FirstName | Student's first name | varchar(100) | | |
| MiddleName | Student's middle name | varchar(100) | | |
| LastName | Student's last name | varchar(100) | | |
| PreferredName | Student's preferred name | varchar(100) | | |
| BirthDate | Student's birth date | date | | |
| Gender | Student's gender | char(1) | | |
| Nationality | Student's nationality (ISO 3166-1 alpha-2) | varchar(2) | | |
| NativeLanguage | Student's native language | varchar(50) | | |
| Email | Student's email address | varchar(255) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatStudentAcademic (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Foreign key to HubStudent | binary(32) | PK, FK | HubStudent |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| GradeLevel | Student's grade level | varchar(10) | | |
| IbCandidateCode | IB candidate (personal) code | varchar(20) | | |
| EnrollmentStatus | Student's enrollment status | varchar(20) | | |
| AdmissionDate | Student's admission date | date | | |
| HouseOrHomeroom | Student's house or homeroom | varchar(30) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatTeacherDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| TeacherHk | Foreign key to HubTeacher | binary(32) | PK, FK | HubTeacher |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| FirstName | Teacher's first name | varchar(100) | | |
| LastName | Teacher's last name | varchar(100) | | |
| Email | Teacher's email address | varchar(255) | | |
| Department | Teacher's department | varchar(100) | | |
| IbWorkshopCertified | Flag indicating if teacher is IB workshop certified | bit | | |
| IsActive | Flag indicating if teacher is active | bit | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatCourseDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseHk | Foreign key to HubCourse | binary(32) | PK, FK | HubCourse |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| CourseName | Name of the course | varchar(200) | | |
| ProgrammeCode | Code for the associated programme | varchar(10) | | |
| SubjectGroup | DP subject group (1-6) | tinyint | | |
| SubjectArea | Subject area of the course | varchar(100) | | |
| CourseLevel | Level of the course (HL, SL) | varchar(10) | | |
| LanguageOfInstruction | Language of instruction | varchar(50) | | |
| TeachingHours | Recommended teaching hours | smallint | | |
| IsCore | Flag indicating if it is a core course (TOK, EE, CAS) | bit | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatCourseSectionDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | PK, FK | HubCourseSection |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| SectionCode | Code for the section | varchar(20) | | |
| Room | Room where the section is held | varchar(30) | | |
| SchedulePeriod | Schedule period for the section | varchar(30) | | |
| Capacity | Capacity of the section | smallint | | |
| SectionStatus | Status of the section | varchar(20) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatSchoolDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SchoolHk | Foreign key to HubSchool | binary(32) | PK, FK | HubSchool |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| SchoolName | Name of the school | varchar(200) | | |
| CountryCode | Country code of the school | varchar(2) | | |
| City | City where the school is located | varchar(100) | | |
| TimeZone | Time zone of the school | varchar(50) | | |
| AuthorizedProgrammes | Comma-separated list of authorized programmes | varchar(50) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatAcademicTermDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AcademicTermHk | Foreign key to HubAcademicTerm | binary(32) | PK, FK | HubAcademicTerm |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| TermName | Name of the term | varchar(50) | | |
| AcademicYear | Academic year (e.g., 2025-2026) | varchar(9) | | |
| StartDate | Start date of the term | date | | |
| EndDate | End date of the term | date | | |
| InstructionalDays | Number of instructional days in the term | smallint | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatProgrammeDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| ProgrammeHk | Foreign key to HubProgramme | binary(32) | PK, FK | HubProgramme |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| ProgrammeName | Name of the programme | varchar(100) | | |
| AgeRange | Age range for the programme | varchar(20) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatAssessmentDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentHk | Foreign key to HubAssessment | binary(32) | PK, FK | HubAssessment |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| AssessmentName | Name of the assessment | varchar(200) | | |
| AssessmentType | Type of the assessment | varchar(20) | | |
| IsInternal | Flag indicating if the assessment is internal | bit | | |
| MaxScore | Maximum possible score | decimal(8,2) | | |
| WeightPercent | Weight of the assessment in percentage | decimal(5,2) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatEnrollmentDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Foreign key to LnkEnrollment | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| EnrollmentStatus | Status of the enrollment | varchar(20) | | |
| CourseLevel | Course level chosen by the student | varchar(10) | | |
| EnrollDate | Date of enrollment | date | | |
| DropDate | Date the student dropped the course | date | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatStudentProgrammeDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentProgrammeHk | Foreign key to LnkStudentProgramme | binary(32) | PK, FK | LnkStudentProgramme |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| CandidateType | Type of candidate (e.g., Diploma, Course candidate) | varchar(30) | | |
| StartDate | Start date of the programme | date | | |
| ExpectedGraduationDate | Expected graduation date | date | | |
| ProgrammeStatus | Status in the programme | varchar(20) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatAttendanceDetails (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceHk | Foreign key to LnkAttendance | binary(32) | PK, FK | LnkAttendance |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| AttendanceStatusCode | Attendance status code | varchar(10) | | |
| MinutesLate | Minutes the student was late | smallint | | |
| AbsenceReason | Reason for absence | varchar(200) | | |
| RecordedBy | Person who recorded the attendance | varchar(100) | | |
| RecordedDts | Timestamp when attendance was recorded | datetime2(7) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### SatAssessmentResult (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentResultHk | Foreign key to LnkAssessmentResult | binary(32) | PK, FK | LnkAssessmentResult |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| RawScore | Raw score achieved | decimal(8,2) | | |
| IbGrade | IB grade (1-7) | tinyint | | |
| PredictedGrade | Predicted IB grade (1-7) | tinyint | | |
| ResultType | Type of result (e.g., Predicted, Final) | varchar(20) | | |
| AssessedDate | Date of assessment | date | | |
| AssessedBy | Person who assessed the result | varchar(100) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### RefAttendanceStatus (Reference)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceStatusCode | Code for the attendance status | varchar(10) | PK | |
| StatusName | Name of the attendance status | varchar(50) | | |
| IsPresent | Flag indicating if the status means present | bit | | |
| IsExcused | Flag indicating if the status is excused | bit | | |

### BvSatAttendanceSummary (Business Vault)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Foreign key to LnkEnrollment | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| DaysPresent | Number of days present | int | | |
| DaysLate | Number of days late | int | | |
| DaysAbsentExcused | Number of excused absence days | int | | |
| DaysAbsentUnexcused | Number of unexcused absence days | int | | |
| AttendancePercent | Percentage of attendance | decimal(5,2) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

## Relationship Inventory

| Table Name | Column Name | Relationship Type | Referenced Table Name | Referenced Column Name |
|---|---|---|---|---|
| LnkSectionOffering | CourseSectionHk | FOREIGN KEY | HubCourseSection | CourseSectionHk |
| LnkSectionOffering | CourseHk | FOREIGN KEY | HubCourse | CourseHk |
| LnkSectionOffering | AcademicTermHk | FOREIGN KEY | HubAcademicTerm | AcademicTermHk |
| LnkSectionOffering | SchoolHk | FOREIGN KEY | HubSchool | SchoolHk |
| LnkSectionTeacher | CourseSectionHk | FOREIGN KEY | HubCourseSection | CourseSectionHk |
| LnkSectionTeacher | TeacherHk | FOREIGN KEY | HubTeacher | TeacherHk |
| LnkStudentProgramme | StudentHk | FOREIGN KEY | HubStudent | StudentHk |
| LnkStudentProgramme | ProgrammeHk | FOREIGN KEY | HubProgramme | ProgrammeHk |
| LnkStudentProgramme | SchoolHk | FOREIGN KEY | HubSchool | SchoolHk |
| LnkEnrollment | StudentHk | FOREIGN KEY | HubStudent | StudentHk |
| LnkEnrollment | CourseSectionHk | FOREIGN KEY | HubCourseSection | CourseSectionHk |
| LnkAttendance | StudentHk | FOREIGN KEY | HubStudent | StudentHk |
| LnkAttendance | CourseSectionHk | FOREIGN KEY | HubCourseSection | CourseSectionHk |
| LnkAssessmentResult | StudentHk | FOREIGN KEY | HubStudent | StudentHk |
| LnkAssessmentResult | AssessmentHk | FOREIGN KEY | HubAssessment | AssessmentHk |
| LnkAssessmentResult | CourseSectionHk | FOREIGN KEY | HubCourseSection | CourseSectionHk |
| SatStudentPersonal | StudentHk | FOREIGN KEY | HubStudent | StudentHk |
| SatStudentAcademic | StudentHk | FOREIGN KEY | HubStudent | StudentHk |
| SatTeacherDetails | TeacherHk | FOREIGN KEY | HubTeacher | TeacherHk |
| SatCourseDetails | CourseHk | FOREIGN KEY | HubCourse | CourseHk |
| SatCourseSectionDetails | CourseSectionHk | FOREIGN KEY | HubCourseSection | CourseSectionHk |
| SatSchoolDetails | SchoolHk | FOREIGN KEY | HubSchool | SchoolHk |
| SatAcademicTermDetails | AcademicTermHk | FOREIGN KEY | HubAcademicTerm | AcademicTermHk |
| SatProgrammeDetails | ProgrammeHk | FOREIGN KEY | HubProgramme | ProgrammeHk |
| SatAssessmentDetails | AssessmentHk | FOREIGN KEY | HubAssessment | AssessmentHk |
| SatEnrollmentDetails | EnrollmentHk | FOREIGN KEY | LnkEnrollment | EnrollmentHk |
| SatStudentProgrammeDetails | StudentProgrammeHk | FOREIGN KEY | LnkStudentProgramme | StudentProgrammeHk |
| SatAttendanceDetails | AttendanceHk | FOREIGN KEY | LnkAttendance | AttendanceHk |
| SatAssessmentResult | AssessmentResultHk | FOREIGN KEY | LnkAssessmentResult | AssessmentResultHk |
| BvSatAttendanceSummary | EnrollmentHk | FOREIGN KEY | LnkEnrollment | EnrollmentHk |

## Documentation Gaps
*   **Business Descriptions:** Many business descriptions for tables and columns are derived from their names or technical comments in the DDL. Formal, business-approved definitions are required for a more complete glossary. For instance, the exact business meaning of `HouseOrHomeroom` in `SatStudentAcademic` or the specific criteria for `IbWorkshopCertified` in `SatTeacherDetails` should be explicitly defined.
*   **Unclear Terminology:** Some column names like `AuthorizedProgrammes` in `SatSchoolDetails` store what appears to be a list of values. The format and complete list of possible values are not defined. The business rules for concatenating business keys (e.g., `CourseSectionBk`) should be explicitly documented.
*   **Missing Business Rules:** The logic for deriving the `BvSatAttendanceSummary` table is not included. The business rules for calculating attendance percentages and classifying absences are required.

## Data Profiling Summary
The data profiling report, `IB_Data_Profile_Report_Template_Style (2) (1).pdf`, could not be processed as the file reading tool does not support PDF files. Therefore, no data profiling results can be included in this documentation. It is recommended to provide profiling results in a text-based format (e.g., CSV, TXT, or JSON) for future analysis.
