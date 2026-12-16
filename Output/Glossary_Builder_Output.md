### Executive Overview

This document provides a complete data dictionary and glossary for the International Baccalaureate (IB) School Data Vault model. It includes detailed inventories of all tables, columns, and relationships, generated directly from the `IB_datavault2.sql` DDL file. The schema is well-structured, following Data Vault 2.0 principles, with clear Hub, Link, and Satellite entities. However, business definitions for some tables and columns are missing and require further clarification.

### Table Inventory

| Schema | Table Name | Table Type | Business Description |
| :--- | :--- | :--- | :--- |
| Ib | HubStudent | Hub | Represents a unique student. |
| Ib | HubTeacher | Hub | Represents a unique teacher or staff member. |
| Ib | HubCourse | Hub | Represents a unique course. |
| Ib | HubCourseSection | Hub | Represents a unique section of a course for a specific term and school. |
| Ib | HubSchool | Hub | Represents a unique IB school. |
| Ib | HubAcademicTerm | Hub | Represents a unique academic term. |
| Ib | HubProgramme | Hub | Represents a unique IB programme (e.g., PYP, MYP, DP, CP). |
| Ib | HubAssessment | Hub | Represents a unique assessment. |
| Ib | LnkSectionOffering | Link | Connects a course section with a course, academic term, and school. |
| Ib | LnkSectionTeacher | Link | Assigns a teacher to a course section with a specific role. |
| Ib | LnkStudentProgramme | Link | Associates a student with an IB programme at a school. |
| Ib | LnkEnrollment | Link | Represents a student's enrollment in a course section. |
| Ib | LnkAttendance | Link | Records a student's attendance for a specific course section on a given date and period. |
| Ib | LnkAssessmentResult | Link | Records a student's result for an assessment in a course section. |
| Ib | SatStudentPersonal | Satellite | Stores personal (PII) attributes of a student. |
| Ib | SatStudentAcademic | Satellite | Stores academic attributes of a student. |
| Ib | SatTeacherDetails | Satellite | Stores attributes of a teacher. |
| Ib | SatCourseDetails | Satellite | Stores attributes of a course. |
| Ib | SatCourseSectionDetails | Satellite | Stores attributes of a course section. |
| Ib | SatSchoolDetails | Satellite | Stores attributes of a school. |
| Ib | SatAcademicTermDetails | Satellite | Stores attributes of an academic term. |
| Ib | SatProgrammeDetails | Satellite | Stores attributes of an IB programme. |
| Ib | SatAssessmentDetails | Satellite | Stores attributes of an assessment. |
| Ib | SatEnrollmentDetails | Satellite | Stores descriptive attributes of a student's enrollment. |
| Ib | SatStudentProgrammeDetails | Satellite | Stores descriptive attributes of a student's programme enrollment. |
| Ib | SatAttendanceDetails | Satellite | Stores descriptive attributes of an attendance event. |
| Ib | SatAssessmentResult | Satellite | Stores descriptive attributes of an assessment result. |
| Ib | RefAttendanceStatus | Reference | Reference table for attendance status codes. |
| Ib | BvSatAttendanceSummary | Business Vault | Computed satellite for attendance summary per enrollment. |

### Column Data Dictionary

**Table: HubStudent (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| StudentHk | Hash key for the student | binary(32) | PK, HK | |
| StudentBk | Business key for the student (school student ID) | varchar(50) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: HubTeacher (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| TeacherHk | Hash key for the teacher | binary(32) | PK, HK | |
| TeacherBk | Business key for the teacher (staff ID) | varchar(50) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: HubCourse (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| CourseHk | Hash key for the course | binary(32) | PK, HK | |
| CourseBk | Business key for the course (e.g., MATH-AA-HL) | varchar(50) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: HubCourseSection (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| CourseSectionHk | Hash key for the course section | binary(32) | PK, HK | |
| CourseSectionBk | Business key for the course section (SchoolCode||TermCode||CourseCode||SectionCode) | varchar(120) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: HubSchool (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| SchoolHk | Hash key for the school | binary(32) | PK, HK | |
| SchoolBk | Business key for the school (IB school code) | varchar(20) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: HubAcademicTerm (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AcademicTermHk | Hash key for the academic term | binary(32) | PK, HK | |
| AcademicTermBk | Business key for the academic term (e.g., 2025-FALL) | varchar(30) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: HubProgramme (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| ProgrammeHk | Hash key for the programme | binary(32) | PK, HK | |
| ProgrammeBk | Business key for the programme (PYP, MYP, DP, CP) | varchar(10) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: HubAssessment (Hub)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AssessmentHk | Hash key for the assessment | binary(32) | PK, HK | |
| AssessmentBk | Business key for the assessment (e.g., MATH-AA-HL-IA) | varchar(60) | BK | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: LnkSectionOffering (Link)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| SectionOfferingHk | Hash key for the link | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| CourseHk | Foreign key to HubCourse | binary(32) | FK | HubCourse |
| AcademicTermHk | Foreign key to HubAcademicTerm | binary(32) | FK | HubAcademicTerm |
| SchoolHk | Foreign key to HubSchool | binary(32) | FK | HubSchool |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: LnkSectionTeacher (Link)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| SectionTeacherHk | Hash key for the link | binary(32) | PK, HK | |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| TeacherHk | Foreign key to HubTeacher | binary(32) | FK | HubTeacher |
| TeacherRole | Role of the teacher in the section | varchar(20) | | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: LnkStudentProgramme (Link)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| StudentProgrammeHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| ProgrammeHk | Foreign key to HubProgramme | binary(32) | FK | HubProgramme |
| SchoolHk | Foreign key to HubSchool | binary(32) | FK | HubSchool |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: LnkEnrollment (Link)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| EnrollmentHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: LnkAttendance (Link)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AttendanceHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| AttendanceDate | Date of the attendance event | date | | |
| PeriodNumber | Period number of the attendance event | tinyint | | |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: LnkAssessmentResult (Link)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AssessmentResultHk | Hash key for the link | binary(32) | PK, HK | |
| StudentHk | Foreign key to HubStudent | binary(32) | FK | HubStudent |
| AssessmentHk | Foreign key to HubAssessment | binary(32) | FK | HubAssessment |
| CourseSectionHk | Foreign key to HubCourseSection | binary(32) | FK | HubCourseSection |
| LoadDts | Load date timestamp | datetime2(7) | Metadata | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatStudentPersonal (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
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

**Table: SatStudentAcademic (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| StudentHk | Foreign key to HubStudent | binary(32) | PK, FK | HubStudent |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| GradeLevel | Student's grade level | varchar(10) | | |
| IbCandidateCode | IB candidate code | varchar(20) | | |
| EnrollmentStatus | Student's enrollment status | varchar(20) | | |
| AdmissionDate | Student's admission date | date | | |
| HouseOrHomeroom | Student's house or homeroom | varchar(30) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatTeacherDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| TeacherHk | Foreign key to HubTeacher | binary(32) | PK, FK | HubTeacher |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| FirstName | Teacher's first name | varchar(100) | | |
| LastName | Teacher's last name | varchar(100) | | |
| Email | Teacher's email address | varchar(255) | | |
| Department | Teacher's department | varchar(100) | | |
| IbWorkshopCertified | Flag indicating if the teacher is IB workshop certified | bit | | |
| IsActive | Flag indicating if the teacher is active | bit | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatCourseDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| CourseHk | Foreign key to HubCourse | binary(32) | PK, FK | HubCourse |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| CourseName | Name of the course | varchar(200) | | |
| ProgrammeCode | Programme code for the course | varchar(10) | | |
| SubjectGroup | DP subject group (1-6) | tinyint | | |
| SubjectArea | Subject area of the course | varchar(100) | | |
| CourseLevel | Level of the course (HL, SL, Standard) | varchar(10) | | |
| LanguageOfInstruction | Language of instruction for the course | varchar(50) | | |
| TeachingHours | Recommended teaching hours | smallint | | |
| IsCore | Flag indicating if the course is a core requirement | bit | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatCourseSectionDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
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

**Table: SatSchoolDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| SchoolHk | Foreign key to HubSchool | binary(32) | PK, FK | HubSchool |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| SchoolName | Name of the school | varchar(200) | | |
| CountryCode | Country code of the school | varchar(2) | | |
| City | City where the school is located | varchar(100) | | |
| TimeZone | Time zone of the school | varchar(50) | | |
| AuthorizedProgrammes | Authorized programmes offered by the school | varchar(50) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatAcademicTermDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AcademicTermHk | Foreign key to HubAcademicTerm | binary(32) | PK, FK | HubAcademicTerm |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| TermName | Name of the term | varchar(50) | | |
| AcademicYear | Academic year of the term | varchar(9) | | |
| StartDate | Start date of the term | date | | |
| EndDate | End date of the term | date | | |
| InstructionalDays | Number of instructional days in the term | smallint | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatProgrammeDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| ProgrammeHk | Foreign key to HubProgramme | binary(32) | PK, FK | HubProgramme |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| ProgrammeName | Name of the programme | varchar(100) | | |
| AgeRange | Age range for the programme | varchar(20) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatAssessmentDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AssessmentHk | Foreign key to HubAssessment | binary(32) | PK, FK | HubAssessment |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| AssessmentName | Name of the assessment | varchar(200) | | |
| AssessmentType | Type of the assessment | varchar(20) | | |
| IsInternal | Flag indicating if the assessment is internal | bit | | |
| MaxScore | Maximum score for the assessment | decimal(8,2) | | |
| WeightPercent | Weight of the assessment in percentage | decimal(5,2) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatEnrollmentDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| EnrollmentHk | Foreign key to LnkEnrollment | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| EnrollmentStatus | Status of the enrollment | varchar(20) | | |
| CourseLevel | Course level chosen by the student | varchar(10) | | |
| EnrollDate | Date of enrollment | date | | |
| DropDate | Date of dropping the course | date | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatStudentProgrammeDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| StudentProgrammeHk | Foreign key to LnkStudentProgramme | binary(32) | PK, FK | LnkStudentProgramme |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| CandidateType | Type of the candidate | varchar(30) | | |
| StartDate | Start date of the programme | date | | |
| ExpectedGraduationDate | Expected graduation date | date | | |
| ProgrammeStatus | Status of the programme | varchar(20) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatAttendanceDetails (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AttendanceHk | Foreign key to LnkAttendance | binary(32) | PK, FK | LnkAttendance |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| AttendanceStatusCode | Attendance status code | varchar(10) | | |
| MinutesLate | Minutes late for the class | smallint | | |
| AbsenceReason | Reason for absence | varchar(200) | | |
| RecordedBy | Person who recorded the attendance | varchar(100) | | |
| RecordedDts | Timestamp when the attendance was recorded | datetime2(7) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: SatAssessmentResult (Satellite)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AssessmentResultHk | Foreign key to LnkAssessmentResult | binary(32) | PK, FK | LnkAssessmentResult |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| HashDiff | Hash difference for change detection | binary(32) | Metadata | |
| RawScore | Raw score of the assessment | decimal(8,2) | | |
| IbGrade | IB grade (1-7) | tinyint | | |
| PredictedGrade | Predicted IB grade (1-7) | tinyint | | |
| ResultType | Type of the result | varchar(20) | | |
| AssessedDate | Date of assessment | date | | |
| AssessedBy | Person who assessed the result | varchar(100) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

**Table: RefAttendanceStatus (Reference)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| AttendanceStatusCode | Code for the attendance status | varchar(10) | PK | |
| StatusName | Name of the attendance status | varchar(50) | | |
| IsPresent | Flag indicating if the status means present | bit | | |
| IsExcused | Flag indicating if the status is excused | bit | | |

**Table: BvSatAttendanceSummary (Business Vault)**
| Column Name | Column Description | Data Type | Key Column Flag | Referenced Table Name |
| :--- | :--- | :--- | :--- | :--- |
| EnrollmentHk | Foreign key to LnkEnrollment | binary(32) | PK, FK | LnkEnrollment |
| LoadDts | Load date timestamp | datetime2(7) | PK, Metadata | |
| LoadEndDts | Load end date timestamp | datetime2(7) | Metadata | |
| DaysPresent | Number of days present | int | | |
| DaysLate | Number of days late | int | | |
| DaysAbsentExcused | Number of excused absent days | int | | |
| DaysAbsentUnexcused | Number of unexcused absent days | int | | |
| AttendancePercent | Attendance percentage | decimal(5,2) | | |
| RecordSource | Source of the record | varchar(100) | Metadata | |

### Relationship Inventory

| Table Name | Column Name | Relationship Type | Referenced Table Name | Referenced Column Name |
| :--- | :--- | :--- | :--- | :--- |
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

### Documentation Gaps

*   **Business Descriptions**: While table and column names are generally descriptive, explicit business definitions are not available in the DDL. These should be sourced from business stakeholders to ensure a shared understanding.
*   **Unclear Terminology**: Some terms, while likely understood within the IB context, could benefit from explicit definitions (e.g., "HouseOrHomeroom", "IbCandidateCode").
*   **Missing Business Rules**: The DDL does not contain information about business rules, data quality checks, or validation logic.

### Data Profiling Summary

A data profiling analysis was not performed as part of this initial DDL review. It is recommended to perform data profiling on the source data to identify data quality issues, understand data distributions, and validate the assumptions made in the model. The `IB_Data_Profiling_File.pdf` was not analyzed.
