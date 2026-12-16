# Data Vault Glossary and Data Dictionary

## Executive Overview
This document provides a comprehensive data dictionary and glossary for the International Baccalaureate (IB) School Data Vault model. The model integrates data across several core academic domains: Student, Teacher, Course, Enrollment, Attendance, and Assessment. It is designed to deliver a consistent, traceable, and historical view of academic activities, enabling detailed monitoring and analysis of student performance, attendance, and programme delivery. The components are classified according to Data Vault 2.0 standards, including Hubs, Links, and Satellites, as well as reference tables and a Business Vault entity for derived analytics.

## Table Inventory
| Schema | Table Name | Table Type | Business Description |
|---|---|---|---|
| Ib | HubStudent | Hub | Represents a unique student within the school system. |
| Ib | HubTeacher | Hub | Represents a unique teacher or staff member. |
| Ib | HubCourse | Hub | Represents a unique course offered by the institution. |
| Ib | HubCourseSection | Hub | Represents a unique section of a course for a specific term and school. |
| Ib | HubSchool | Hub | Represents a unique IB school. |
| Ib | HubAcademicTerm | Hub | Represents a unique academic term, such as a semester or quarter. |
| Ib | HubProgramme | Hub | Represents a unique IB academic programme (e.g., PYP, MYP, DP, CP). |
| Ib | HubAssessment | Hub | Represents a unique assessment component (e.g., internal assessment, essay, exam). |
| Ib | LnkSectionOffering | Link | Associates a course section with the course, academic term, and school where it is offered. |
| Ib | LnkSectionTeacher | Link | Assigns a teacher to a course section with a specific role. |
| Ib | LnkStudentProgramme | Link | Associates a student with an academic programme at a specific school. |
| Ib | LnkEnrollment | Link | Represents a student's enrollment in a specific course section. |
| Ib | LnkAttendance | Link | Records a student's attendance for a specific course section on a given date and period. |
| Ib | LnkAssessmentResult | Link | Records a student's result for a specific assessment within a course section. |
| Ib | SatStudentPersonal | Satellite | Stores personal, identifying information (PII) about a student. |
| Ib | SatStudentAcademic | Satellite | Stores academic attributes and status for a student. |
| Ib | SatTeacherDetails | Satellite | Stores descriptive details for a teacher. |
| Ib | SatCourseDetails | Satellite | Stores descriptive details for a course. |
| Ib | SatCourseSectionDetails | Satellite | Stores descriptive details for a course section. |
| Ib | SatSchoolDetails | Satellite | Stores descriptive details for a school. |
| Ib | SatAcademicTermDetails | Satellite | Stores descriptive details for an academic term. |
| Ib | SatProgrammeDetails | Satellite | Stores descriptive details for an academic programme. |
| Ib | SatAssessmentDetails | Satellite | Stores descriptive details for an assessment. |
| Ib | SatEnrollmentDetails | Satellite | Stores descriptive details about a student's enrollment in a section. |
| Ib | SatStudentProgrammeDetails | Satellite | Stores descriptive details about a student's participation in a programme. |
| Ib | SatAttendanceDetails | Satellite | Stores descriptive details for an attendance event. |
| Ib | SatAssessmentResult | Satellite | Stores descriptive details of an assessment result. |
| Ib | RefAttendanceStatus | Reference | A reference table defining attendance status codes. |
| Ib | BvSatAttendanceSummary | Business Vault | A computed satellite storing attendance summaries per student enrollment. |

## Column Data Dictionary

**Table: HubStudent** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Hash key for the student. | binary(32) | PK, HK | |
| StudentBk | Business key for the student (school student ID). | varchar(50) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: HubTeacher** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| TeacherHk | Hash key for the teacher. | binary(32) | PK, HK | |
| TeacherBk | Business key for the teacher (staff ID). | varchar(50) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: HubCourse** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseHk | Hash key for the course. | binary(32) | PK, HK | |
| CourseBk | Business key for the course (e.g. MATH-AA-HL). | varchar(50) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: HubCourseSection** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseSectionHk | Hash key for the course section. | binary(32) | PK, HK | |
| CourseSectionBk | Business key for the course section (SchoolCode||TermCode||CourseCode||SectionCode). | varchar(120) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: HubSchool** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SchoolHk | Hash key for the school. | binary(32) | PK, HK | |
| SchoolBk | Business key for the school (IB school code). | varchar(20) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: HubAcademicTerm** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AcademicTermHk | Hash key for the academic term. | binary(32) | PK, HK | |
| AcademicTermBk | Business key for the academic term (e.g. 2025-FALL). | varchar(30) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: HubProgramme** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| ProgrammeHk | Hash key for the programme. | binary(32) | PK, HK | |
| ProgrammeBk | Business key for the programme (PYP, MYP, DP, CP). | varchar(10) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: HubAssessment** (Hub)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentHk | Hash key for the assessment. | binary(32) | PK, HK | |
| AssessmentBk | Business key for the assessment (e.g. MATH-AA-HL-IA, EE, TOK-ESSAY, CAS). | varchar(60) | BK, UQ | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: LnkSectionOffering** (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SectionOfferingHk | Hash key for the link. | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| CourseHk | Foreign key to HubCourse. | binary(32) | FK | HubCourse |
| AcademicTermHk | Foreign key to HubAcademicTerm. | binary(32) | FK | HubAcademicTerm |
| SchoolHk | Foreign key to HubSchool. | binary(32) | FK | HubSchool |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: LnkSectionTeacher** (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SectionTeacherHk | Hash key for the link. | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| TeacherHk | Foreign key to HubTeacher. | binary(32) | FK | HubTeacher |
| TeacherRole | The role of the teacher in the section (PRIMARY, CO-TEACHER, SUBSTITUTE). | varchar(20) | | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: LnkStudentProgramme** (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentProgrammeHk | Hash key for the link. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| ProgrammeHk | Foreign key to HubProgramme. | binary(32) | FK | HubProgramme |
| SchoolHk | Foreign key to HubSchool. | binary(32) | FK | HubSchool |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: LnkEnrollment** (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Hash key for the link. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: LnkAttendance** (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceHk | Hash key for the link. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| AttendanceDate | The date of the attendance event. | date | | |
| PeriodNumber | The class period number. | tinyint | | |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: LnkAssessmentResult** (Link)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentResultHk | Hash key for the link. | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent. | binary(32) | FK | HubStudent |
| AssessmentHk | Foreign key to HubAssessment. | binary(32) | FK | HubAssessment |
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | FK | HubCourseSection |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | Metadata | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatStudentPersonal** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Foreign key to HubStudent. | binary(32) | PK, FK | HubStudent |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| FirstName | Student's first name. | varchar(100) | | |
| MiddleName | Student's middle name. | varchar(100) | | |
| LastName | Student's last name. | varchar(100) | | |
| PreferredName | Student's preferred name. | varchar(100) | | |
| BirthDate | Student's date of birth. | date | | |
| Gender | Student's gender. | char(1) | | |
| Nationality | Student's nationality (ISO 3166-1 alpha-2). | varchar(2) | | |
| NativeLanguage | Student's native language. | varchar(50) | | |
| Email | Student's email address. | varchar(255) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatStudentAcademic** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentHk | Foreign key to HubStudent. | binary(32) | PK, FK | HubStudent |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| GradeLevel | Student's grade level (e.g. Grade 11 / Year 12). | varchar(10) | | |
| IbCandidateCode | IB candidate (personal) code. | varchar(20) | | |
| EnrollmentStatus | Student's enrollment status (Active, Withdrawn, Graduated). | varchar(20) | | |
| AdmissionDate | Student's admission date. | date | | |
| HouseOrHomeroom | Student's house or homeroom assignment. | varchar(30) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatTeacherDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| TeacherHk | Foreign key to HubTeacher. | binary(32) | PK, FK | HubTeacher |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| FirstName | Teacher's first name. | varchar(100) | | |
| LastName | Teacher's last name. | varchar(100) | | |
| Email | Teacher's email address. | varchar(255) | | |
| Department | Teacher's department. | varchar(100) | | |
| IbWorkshopCertified | Flag indicating if the teacher is IB workshop certified. | bit | | |
| IsActive | Flag indicating if the teacher is currently active. | bit | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatCourseDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseHk | Foreign key to HubCourse. | binary(32) | PK, FK | HubCourse |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| CourseName | The name of the course. | varchar(200) | | |
| ProgrammeCode | The associated programme code (PYP, MYP, DP, CP). | varchar(10) | | |
| SubjectGroup | The DP subject group (1-6). | tinyint | | |
| SubjectArea | The subject area of the course. | varchar(100) | | |
| CourseLevel | The level of the course (HL, SL, Standard). | varchar(10) | | |
| LanguageOfInstruction | The language of instruction for the course. | varchar(50) | | |
| TeachingHours | Recommended teaching hours (240 HL / 150 SL). | smallint | | |
| IsCore | Flag indicating if it is a core component (TOK, EE, CAS). | bit | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatCourseSectionDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| CourseSectionHk | Foreign key to HubCourseSection. | binary(32) | PK, FK | HubCourseSection |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| SectionCode | The code for the section. | varchar(20) | | |
| Room | The room where the section is held. | varchar(30) | | |
| SchedulePeriod | The schedule or period for the section. | varchar(30) | | |
| Capacity | The capacity of the section. | smallint | | |
| SectionStatus | The status of the section. | varchar(20) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatSchoolDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| SchoolHk | Foreign key to HubSchool. | binary(32) | PK, FK | HubSchool |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| SchoolName | The name of the school. | varchar(200) | | |
| CountryCode | The country code of the school. | varchar(2) | | |
| City | The city where the school is located. | varchar(100) | | |
| TimeZone | The time zone of the school. | varchar(50) | | |
| AuthorizedProgrammes | The programmes authorized for the school (e.g. PYP,MYP,DP). | varchar(50) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatAcademicTermDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AcademicTermHk | Foreign key to HubAcademicTerm. | binary(32) | PK, FK | HubAcademicTerm |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| TermName | The name of the term. | varchar(50) | | |
| AcademicYear | The academic year (e.g. 2025-2026). | varchar(9) | | |
| StartDate | The start date of the term. | date | | |
| EndDate | The end date of the term. | date | | |
| InstructionalDays | The number of instructional days in the term. | smallint | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatProgrammeDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| ProgrammeHk | Foreign key to HubProgramme. | binary(32) | PK, FK | HubProgramme |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| ProgrammeName | The name of the programme. | varchar(100) | | |
| AgeRange | The typical age range for the programme (e.g. 3-12, 11-16, 16-19). | varchar(20) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatAssessmentDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentHk | Foreign key to HubAssessment. | binary(32) | PK, FK | HubAssessment |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| AssessmentName | The name of the assessment. | varchar(200) | | |
| AssessmentType | The type of assessment (e.g. IA, EE, TOK, CAS, EXAM, INTERNAL). | varchar(20) | | |
| IsInternal | Flag indicating if the assessment is internal. | bit | | |
| MaxScore | The maximum possible score for the assessment. | decimal(8,2) | | |
| WeightPercent | The weight of the assessment as a percentage. | decimal(5,2) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatEnrollmentDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Foreign key to LnkEnrollment. | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| EnrollmentStatus | The status of the enrollment (Enrolled, Dropped, Completed). | varchar(20) | | |
| CourseLevel | The level chosen by the student (HL / SL). | varchar(10) | | |
| EnrollDate | The date the student enrolled. | date | | |
| DropDate | The date the student dropped the section. | date | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatStudentProgrammeDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| StudentProgrammeHk | Foreign key to LnkStudentProgramme. | binary(32) | PK, FK | LnkStudentProgramme |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| CandidateType | The type of candidate (Diploma, Course candidate). | varchar(30) | | |
| StartDate | The start date of the student in the programme. | date | | |
| ExpectedGraduationDate | The expected graduation date. | date | | |
| ProgrammeStatus | The status of the student in the programme. | varchar(20) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatAttendanceDetails** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceHk | Foreign key to LnkAttendance. | binary(32) | PK, FK | LnkAttendance |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| AttendanceStatusCode | The status code for attendance (P, A, L, E). | varchar(10) | | RefAttendanceStatus |
| MinutesLate | The number of minutes the student was late. | smallint | | |
| AbsenceReason | The reason for the absence. | varchar(200) | | |
| RecordedBy | The person who recorded the attendance. | varchar(100) | | |
| RecordedDts | The timestamp when the attendance was recorded. | datetime2(7) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: SatAssessmentResult** (Satellite)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AssessmentResultHk | Foreign key to LnkAssessmentResult. | binary(32) | PK, FK | LnkAssessmentResult |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| HashDiff | The hash of the descriptive attributes for change detection. | binary(32) | Metadata | |
| RawScore | The raw score achieved. | decimal(8,2) | | |
| IbGrade | The final IB grade (1-7). | tinyint | | |
| PredictedGrade | The grade predicted by the teacher (1-7). | tinyint | | |
| ResultType | The type of result (Predicted, Internal, Moderated, Final). | varchar(20) | | |
| AssessedDate | The date the assessment was graded. | date | | |
| AssessedBy | The person who graded the assessment. | varchar(100) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

**Table: RefAttendanceStatus** (Reference)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| AttendanceStatusCode | The primary key code for the status (P, A, L, E). | varchar(10) | PK | |
| StatusName | The descriptive name of the status. | varchar(50) | | |
| IsPresent | Flag indicating if the status counts as present. | bit | | |
| IsExcused | Flag indicating if the status is an excused absence. | bit | | |

**Table: BvSatAttendanceSummary** (Business Vault)
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
|---|---|---|---|---|
| EnrollmentHk | Foreign key to LnkEnrollment. | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | The timestamp when the record was loaded. | datetime2(7) | PK, Metadata | |
| LoadEndDts | The timestamp when the record version became inactive. | datetime2(7) | Metadata | |
| DaysPresent | The total number of days present. | int | | |
| DaysLate | The total number of days late. | int | | |
| DaysAbsentExcused | The total number of excused absence days. | int | | |
| DaysAbsentUnexcused | The total number of unexcused absence days. | int | | |
| AttendancePercent | The overall attendance percentage. | decimal(5,2) | | |
| RecordSource | The source system or process that provided the record. | varchar(100) | Metadata | |

## Relationship Inventory
| Table Name | Column Name | Relationship Type | Referenced Table Name | Referenced Column Name |
|---|---|---|---|---|
| LnkSectionOffering | CourseSectionHk | Foreign Key | HubCourseSection | CourseSectionHk |
| LnkSectionOffering | CourseHk | Foreign Key | HubCourse | CourseHk |
| LnkSectionOffering | AcademicTermHk | Foreign Key | HubAcademicTerm | AcademicTermHk |
| LnkSectionOffering | SchoolHk | Foreign Key | HubSchool | SchoolHk |
| LnkSectionTeacher | CourseSectionHk | Foreign Key | HubCourseSection | CourseSectionHk |
| LnkSectionTeacher | TeacherHk | Foreign Key | HubTeacher | TeacherHk |
| LnkStudentProgramme | StudentHk | Foreign Key | HubStudent | StudentHk |
| LnkStudentProgramme | ProgrammeHk | Foreign Key | HubProgramme | ProgrammeHk |
| LnkStudentProgramme | SchoolHk | Foreign Key | HubSchool | SchoolHk |
| LnkEnrollment | StudentHk | Foreign Key | HubStudent | StudentHk |
| LnkEnrollment | CourseSectionHk | Foreign Key | HubCourseSection | CourseSectionHk |
| LnkAttendance | StudentHk | Foreign Key | HubStudent | StudentHk |
| LnkAttendance | CourseSectionHk | Foreign Key | HubCourseSection | CourseSectionHk |
| LnkAssessmentResult | StudentHk | Foreign Key | HubStudent | StudentHk |
| LnkAssessmentResult | AssessmentHk | Foreign Key | HubAssessment | AssessmentHk |
| LnkAssessmentResult | CourseSectionHk | Foreign Key | HubCourseSection | CourseSectionHk |
| SatStudentPersonal | StudentHk | Foreign Key | HubStudent | StudentHk |
| SatStudentAcademic | StudentHk | Foreign Key | HubStudent | StudentHk |
| SatTeacherDetails | TeacherHk | Foreign Key | HubTeacher | TeacherHk |
| SatCourseDetails | CourseHk | Foreign Key | HubCourse | CourseHk |
| SatCourseSectionDetails | CourseSectionHk | Foreign Key | HubCourseSection | CourseSectionHk |
| SatSchoolDetails | SchoolHk | Foreign Key | HubSchool | SchoolHk |
| SatAcademicTermDetails | AcademicTermHk | Foreign Key | HubAcademicTerm | AcademicTermHk |
| SatProgrammeDetails | ProgrammeHk | Foreign Key | HubProgramme | ProgrammeHk |
| SatAssessmentDetails | AssessmentHk | Foreign Key | HubAssessment | AssessmentHk |
| SatEnrollmentDetails | EnrollmentHk | Foreign Key | LnkEnrollment | EnrollmentHk |
| SatStudentProgrammeDetails | StudentProgrammeHk | Foreign Key | LnkStudentProgramme | StudentProgrammeHk |
| SatAttendanceDetails | AttendanceHk | Foreign Key | LnkAttendance | AttendanceHk |
| SatAssessmentResult | AssessmentResultHk | Foreign Key | LnkAssessmentResult | AssessmentResultHk |
| BvSatAttendanceSummary | EnrollmentHk | Foreign Key | LnkEnrollment | EnrollmentHk |

## Documentation Gaps
- **Business Descriptions**: While many column descriptions could be inferred from names or inline DDL comments, a formal business glossary was not provided. Many descriptions are based on common knowledge of the domain and may require validation from business stakeholders.
- **Column-Level Granularity**: For several columns, the descriptions are high-level. For example, `SectionStatus` in `SatCourseSectionDetails` or `ProgrammeStatus` in `SatStudentProgrammeDetails` would benefit from a defined list of possible values or a link to a reference table.
- **Business Rules**: The DDL does not contain CHECK constraints or other mechanisms to document and enforce business rules (e.g., valid ranges for `GradeLevel`, specific formats for `IbCandidateCode`).

## Data Profiling Summary
Data profiling results were not available for analysis. The provided file `IB_Data_Profiling_File.pdf` could not be processed. It is recommended to perform data profiling on the source data to validate data types, identify anomalies, check for nulls, and verify key relationships and value distributions.
