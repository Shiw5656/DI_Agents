# Glossary Builder Output

## Executive Overview

This document provides a comprehensive data dictionary and glossary for the International Baccalaureate (IB) School Data Vault. It is generated from the SQL Server DDL and data profiling results. The Data Vault is designed to track students, courses, enrollments, attendance, and assessments.

## Table Inventory

| Schema | Table Name | Table Type | Business Description |
|---|---|---|---|
| Ib | HubStudent | Hub | Represents a student. |
| Ib | HubTeacher | Hub | Represents a teacher. |
| Ib | HubCourse | Hub | Represents a course. |
| Ib | HubCourseSection | Hub | Represents a specific section of a course. |
| Ib | HubSchool | Hub | Represents a school. |
| Ib | HubAcademicTerm | Hub | Represents an academic term. |
| Ib | HubProgramme | Hub | Represents an IB programme (e.g., PYP, MYP, DP, CP). |
| Ib | HubAssessment | Hub | Represents an assessment. |
| Ib | LnkSectionOffering | Link | Links a course section to a course, academic term, and school. |
| Ib | LnkSectionTeacher | Link | Assigns a teacher to a course section with a specific role. |
| Ib | LnkStudentProgramme | Link | Links a student to an IB programme at a school. |
| Ib | LnkEnrollment | Link | Represents a student's enrollment in a course section. |
| Ib | LnkAttendance | Link | Records a student's attendance for a course section on a specific date and period. |
| Ib | LnkAssessmentResult | Link | Records a student's result for an assessment in a course section. |
| Ib | SatStudentPersonal | Satellite | Stores personal (PII) attributes of a student. |
| Ib | SatStudentAcademic | Satellite | Stores academic attributes of a student. |
| Ib | SatTeacherDetails | Satellite | Stores details about a teacher. |
| Ib | SatCourseDetails | Satellite | Stores details about a course. |
| Ib | SatCourseSectionDetails | Satellite | Stores details about a course section. |
| Ib | SatSchoolDetails | Satellite | Stores details about a school. |
| Ib | SatAcademicTermDetails | Satellite | Stores details about an academic term. |
| Ib | SatProgrammeDetails | Satellite | Stores details about an IB programme. |
| Ib | SatAssessmentDetails | Satellite | Stores details about an assessment. |
| Ib | SatEnrollmentDetails | Satellite | Stores details about a student's enrollment. |
| Ib | SatStudentProgrammeDetails | Satellite | Stores details about a student's programme. |
| Ib | SatAttendanceDetails | Satellite | Stores details about a student's attendance. |
| Ib | SatAssessmentResult | Satellite | Stores details about a student's assessment result. |
| Ib | RefAttendanceStatus | Reference | A reference table for attendance status codes. |
| Ib | BvSatAttendanceSummary | Business Vault | A computed satellite for attendance summary per enrollment. |

## Column Data Dictionary

### HubStudent (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Hash key for the student. | binary(32) | PK, HK | |
| StudentBk | Business key for the student (school student ID). | varchar(50) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### HubTeacher (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| TeacherHk | Hash key for the teacher. | binary(32) | PK, HK | |
| TeacherBk | Business key for the teacher (staff ID). | varchar(50) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### HubCourse (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseHk | Hash key for the course. | binary(32) | PK, HK | |
| CourseBk | Business key for the course (e.g., MATH-AA-HL). | varchar(50) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### HubCourseSection (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseSectionHk | Hash key for the course section. | binary(32) | PK, HK | |
| CourseSectionBk | Business key for the course section (SchoolCode||TermCode||CourseCode||SectionCode). | varchar(120) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### HubSchool (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SchoolHk | Hash key for the school. | binary(32) | PK, HK | |
| SchoolBk | Business key for the school (IB school code). | varchar(20) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### HubAcademicTerm (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AcademicTermHk | Hash key for the academic term. | binary(32) | PK, HK | |
| AcademicTermBk | Business key for the academic term (e.g., 2025-FALL). | varchar(30) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### HubProgramme (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| ProgrammeHk | Hash key for the programme. | binary(32) | PK, HK | |
| ProgrammeBk | Business key for the programme (PYP, MYP, DP, CP). | varchar(10) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### HubAssessment (Hub)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentHk | Hash key for the assessment. | binary(32) | PK, HK | |
| AssessmentBk | Business key for the assessment (e.g., MATH-AA-HL-IA, EE, TOK-ESSAY, CAS). | varchar(60) | BK | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### LnkSectionOffering (Link)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SectionOfferingHk | Hash key for the section offering. | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| CourseHk | Foreign key to HubCourse. | binary(32) | FK | HubCourse |
| AcademicTermHk | Foreign key to HubAcademicTerm. | binary(32) | FK | HubAcademicTerm |
| SchoolHk | Foreign key to HubSchool. | binary(32) | FK | HubSchool |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### LnkSectionTeacher (Link)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SectionTeacherHk | Hash key for the section teacher assignment. | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| TeacherHk | Foreign key to HubTeacher. | binary(32) | FK | HubTeacher |
| TeacherRole | Role of the teacher in the section (PRIMARY, CO-TEACHER, SUBSTITUTE). | varchar(20) | | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### LnkStudentProgramme (Link)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentProgrammeHk | Hash key for the student programme link. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| ProgrammeHk | Foreign key to HubProgramme. | binary(32) | FK | HubProgramme |
| SchoolHk | Foreign key to HubSchool. | binary(32) | FK | HubSchool |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### LnkEnrollment (Link)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Hash key for the enrollment. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### LnkAttendance (Link)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceHk | Hash key for the attendance event. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| AttendanceDate | Date of the attendance event. | date | | |
| PeriodNumber | The period number of the attendance event. | tinyint | | |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### LnkAssessmentResult (Link)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentResultHk | Hash key for the assessment result. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| AssessmentHk | Foreign key to HubAssessment. | binary(32) | FK | HubAssessment |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| LoadDts | Load timestamp. | datetime2(7) | Metadata | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatStudentPersonal (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Foreign key to HubStudent. | binary(32) | PK, FK | HubStudent |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| FirstName | Student's first name. | varchar(100) | | |
| MiddleName | Student's middle name. | varchar(100) | | |
| LastName | Student's last name. | varchar(100) | | |
| PreferredName | Student's preferred name. | varchar(100) | | |
| BirthDate | Student's birth date. | date | | |
| Gender | Student's gender. | char(1) | | |
| Nationality | Student's nationality (ISO 3166-1 alpha-2). | varchar(2) | | |
| NativeLanguage | Student's native language. | varchar(50) | | |
| Email | Student's email address. | varchar(255) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatStudentAcademic (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Foreign key to HubStudent. | binary(32) | PK, FK | HubStudent |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| GradeLevel | Student's grade level (e.g., Grade 11 / Year 12). | varchar(10) | | |
| IbCandidateCode | IB candidate (personal) code. | varchar(20) | | |
| EnrollmentStatus | Student's enrollment status (Active, Withdrawn, Graduated). | varchar(20) | | |
| AdmissionDate | Student's admission date. | date | | |
| HouseOrHomeroom | Student's house or homeroom. | varchar(30) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatTeacherDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| TeacherHk | Foreign key to HubTeacher. | binary(32) | PK, FK | HubTeacher |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| FirstName | Teacher's first name. | varchar(100) | | |
| LastName | Teacher's last name. | varchar(100) | | |
| Email | Teacher's email address. | varchar(255) | | |
| Department | Teacher's department. | varchar(100) | | |
| IbWorkshopCertified | Whether the teacher is IB workshop certified. | bit | | |
| IsActive | Whether the teacher is currently active. | bit | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatCourseDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseHk | Foreign key to HubCourse. | binary(32) | PK, FK | HubCourse |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| CourseName | Name of the course. | varchar(200) | | |
| ProgrammeCode | Code for the programme (PYP, MYP, DP, CP). | varchar(10) | | |
| SubjectGroup | DP subject group (1-6). | tinyint | | |
| SubjectArea | Subject area of the course. | varchar(100) | | |
| CourseLevel | Level of the course (HL, SL, Standard). | varchar(10) | | |
| LanguageOfInstruction | Language of instruction for the course. | varchar(50) | | |
| TeachingHours | Recommended teaching hours (240 HL / 150 SL). | smallint | | |
| IsCore | Whether the course is a core requirement (TOK, EE, CAS). | bit | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatCourseSectionDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | PK, FK | HubCourseSection |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| SectionCode | Code for the section. | varchar(20) | | |
| Room | Room where the section is taught. | varchar(30) | | |
| SchedulePeriod | Schedule period for the section. | varchar(30) | | |
| Capacity | Capacity of the section. | smallint | | |
| SectionStatus | Status of the section. | varchar(20) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatSchoolDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SchoolHk | Foreign key to HubSchool. | binary(32) | PK, FK | HubSchool |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| SchoolName | Name of the school. | varchar(200) | | |
| CountryCode | Country code of the school. | varchar(2) | | |
| City | City where the school is located. | varchar(100) | | |
| TimeZone | Time zone of the school. | varchar(50) | | |
| AuthorizedProgrammes | Authorized programmes at the school (e.g., PYP,MYP,DP). | varchar(50) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatAcademicTermDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AcademicTermHk | Foreign key to HubAcademicTerm. | binary(32) | PK, FK | HubAcademicTerm |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| TermName | Name of the term. | varchar(50) | | |
| AcademicYear | Academic year (e.g., 2025-2026). | varchar(9) | | |
| StartDate | Start date of the term. | date | | |
| EndDate | End date of the term. | date | | |
| InstructionalDays | Number of instructional days in the term. | smallint | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatProgrammeDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| ProgrammeHk | Foreign key to HubProgramme. | binary(32) | PK, FK | HubProgramme |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| ProgrammeName | Name of the programme. | varchar(100) | | |
| AgeRange | Age range for the programme (e.g., 3-12, 11-16, 16-19). | varchar(20) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatAssessmentDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentHk | Foreign key to HubAssessment. | binary(32) | PK, FK | HubAssessment |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| AssessmentName | Name of the assessment. | varchar(200) | | |
| AssessmentType | Type of the assessment (IA, EE, TOK, CAS, EXAM, INTERNAL). | varchar(20) | | |
| IsInternal | Whether the assessment is internal. | bit | | |
| MaxScore | Maximum score for the assessment. | decimal(8,2) | | |
| WeightPercent | Weight of the assessment in percentage. | decimal(5,2) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatEnrollmentDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Foreign key to LnkEnrollment. | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| EnrollmentStatus | Status of the enrollment (Enrolled, Dropped, Completed). | varchar(20) | | |
| CourseLevel | Course level chosen by the student (HL / SL). | varchar(10) | | |
| EnrollDate | Date of enrollment. | date | | |
| DropDate | Date of dropping the course. | date | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatStudentProgrammeDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentProgrammeHk | Foreign key to LnkStudentProgramme. | binary(32) | PK, FK | LnkStudentProgramme |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| CandidateType | Type of candidate (Diploma, Course candidate). | varchar(30) | | |
| StartDate | Start date of the programme. | date | | |
| ExpectedGraduationDate | Expected graduation date. | date | | |
| ProgrammeStatus | Status of the programme. | varchar(20) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatAttendanceDetails (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceHk | Foreign key to LnkAttendance. | binary(32) | PK, FK | LnkAttendance |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| AttendanceStatusCode | Attendance status code (P, A, L, E). | varchar(10) | | |
| MinutesLate | Minutes late. | smallint | | |
| AbsenceReason | Reason for absence. | varchar(200) | | |
| RecordedBy | Person who recorded the attendance. | varchar(100) | | |
| RecordedDts | Timestamp when the attendance was recorded. | datetime2(7) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### SatAssessmentResult (Satellite)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentResultHk | Foreign key to LnkAssessmentResult. | binary(32) | PK, FK | LnkAssessmentResult |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| HashDiff | Hash of the attribute values. | binary(32) | Metadata | |
| RawScore | Raw score of the assessment. | decimal(8,2) | | |
| IbGrade | IB grade (1-7). | tinyint | | |
| PredictedGrade | Predicted IB grade (1-7). | tinyint | | |
| ResultType | Type of result (Predicted, Internal, Moderated, Final). | varchar(20) | | |
| AssessedDate | Date of assessment. | date | | |
| AssessedBy | Person who assessed the result. | varchar(100) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

### RefAttendanceStatus (Reference)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceStatusCode | Attendance status code. | varchar(10) | PK | |
| StatusName | Name of the status. | varchar(50) | | |
| IsPresent | Whether the status indicates presence. | bit | | |
| IsExcused | Whether the status indicates an excused absence. | bit | | |

### BvSatAttendanceSummary (Business Vault)

| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Foreign key to LnkEnrollment. | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | Load timestamp. | datetime2(7) | PK, Metadata | |
| LoadEndDts | End of validity timestamp. | datetime2(7) | Metadata | |
| DaysPresent | Number of days present. | int | | |
| DaysLate | Number of days late. | int | | |
| DaysAbsentExcused | Number of excused absence days. | int | | |
| DaysAbsentUnexcused | Number of unexcused absence days. | int | | |
| AttendancePercent | Attendance percentage. | decimal(5,2) | | |
| RecordSource | Source of the record. | varchar(100) | Metadata | |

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

*   Business definitions for some tables and columns are missing and are marked as 'Business definition required'.
*   The data profiling report indicates several potential data quality issues that need further investigation and clarification of business rules.

## Data Profiling Summary

The data profiling was performed on a sample dataset and identified several areas for improvement:

*   **Missing Values**: Missing values were found in `Students.BirthDate`, `Students.Email`, and `CourseSections.Room`.
*   **Inconsistent Data**:
    *   `Students.Nationality` contains 'USA' which does not follow the expected two-character format.
    *   `CourseSections.Capacity` has a negative value.
    *   `Enrollments.DropDate` precedes `Enrollments.EnrollDate` for one record.
    *   `Attendance.AttendanceStatusCode` contains a code 'X' not present in the reference table.
    *   `AssessmentResults.IbGrade` contains a grade of '8', which is outside the documented 1-7 range.
    *   `AssessmentResults.RawScore` has a negative value.
    *   `AttendanceSummary.AttendancePercent` exceeds 100%.
*   **Potential Duplicates**: Potential duplicate attendance events were identified.

These findings are based on synthetic sample data and should be validated against business rules before production use.
