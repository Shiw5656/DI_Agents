Data Domain: Student Management
| Canonical Table Name | Column Name | Data Type | Data Vault Table Name | Data Vault Column Name | Data Type | Remarks |
|---|---|---|---|---|---|---|
| STUDENT | STUDENT_ID | STRING | HubStudent | StudentBk | varchar(50) | Direct mapping from student business key. |
| STUDENT | FIRST_NAME | STRING | SatStudentPersonal | FirstName | varchar(100) | Direct mapping. |
| STUDENT | MIDDLE_NAME | STRING | SatStudentPersonal | MiddleName | varchar(100) | Direct mapping. |
| STUDENT | LAST_NAME | STRING | SatStudentPersonal | LastName | varchar(100) | Direct mapping. |
| STUDENT | PREFERRED_NAME | STRING | SatStudentPersonal | PreferredName | varchar(100) | Direct mapping. |
| STUDENT | BIRTH_DATE | DATE | SatStudentPersonal | BirthDate | date | Direct mapping. |
| STUDENT | GENDER | STRING | SatStudentPersonal | Gender | char(1) | Direct mapping; coded domain not structurally enforced per review finding DV-007. |
| STUDENT | NATIONALITY | STRING | SatStudentPersonal | Nationality | varchar(2) | Direct mapping; ISO-style code noted in glossary, but reference enforcement gap exists per DV-007. |
| STUDENT | NATIVE_LANGUAGE | STRING | SatStudentPersonal | NativeLanguage | varchar(50) | Direct mapping. |
| STUDENT | EMAIL | STRING | SatStudentPersonal | Email | varchar(255) | Direct mapping; profiling for email format was NOT_RUN per glossary. |
| STUDENT | GRADE_LEVEL | STRING | SatStudentAcademic | GradeLevel | varchar(10) | Direct mapping. |
| STUDENT | IB_CANDIDATE_CODE | STRING | SatStudentAcademic | IbCandidateCode | varchar(20) | Direct mapping. |
| STUDENT | ENROLLMENT_STATUS | STRING | SatStudentAcademic | EnrollmentStatus | varchar(20) | Direct mapping; coded domain not structurally enforced per DV-007. |
| STUDENT | ADMISSION_DATE | DATE | SatStudentAcademic | AdmissionDate | date | Direct mapping. |
| STUDENT | HOUSE_OR_HOMEROOM | STRING | SatStudentAcademic | HouseOrHomeroom | varchar(30) | Direct mapping. |
| STUDENT_PROGRAMME_ENROLLMENT | STUDENT_ID | STRING | HubStudent | StudentBk | varchar(50) | Derived through LnkStudentProgramme.StudentHk -> HubStudent.StudentHk -> StudentBk; relationship traceable via glossary. |
| STUDENT_PROGRAMME_ENROLLMENT | PROGRAMME_CODE | STRING | HubProgramme | ProgrammeBk | varchar(10) | Derived through LnkStudentProgramme.ProgrammeHk -> HubProgramme.ProgrammeBk. |
| STUDENT_PROGRAMME_ENROLLMENT | SCHOOL_CODE | STRING | HubSchool | SchoolBk | varchar(20) | Derived through LnkStudentProgramme.SchoolHk -> HubSchool.SchoolBk. |
| STUDENT_PROGRAMME_ENROLLMENT | CANDIDATE_TYPE | STRING | SatStudentProgrammeDetails | CandidateType | varchar(30) | Direct mapping from student programme enrollment satellite. |
| STUDENT_PROGRAMME_ENROLLMENT | PROGRAMME_START_DATE | DATE | SatStudentProgrammeDetails | StartDate | date | Direct mapping. |
| STUDENT_PROGRAMME_ENROLLMENT | EXPECTED_GRADUATION_DATE | DATE | SatStudentProgrammeDetails | ExpectedGraduationDate | date | Direct mapping. |
| STUDENT_PROGRAMME_ENROLLMENT | PROGRAMME_STATUS | STRING | SatStudentProgrammeDetails | ProgrammeStatus | varchar(20) | Direct mapping. |

Data Domain: Academic Programme and Curriculum
| Canonical Table Name | Column Name | Data Type | Data Vault Table Name | Data Vault Column Name | Data Type | Remarks |
|---|---|---|---|---|---|---|
| PROGRAMME | PROGRAMME_CODE | STRING | HubProgramme | ProgrammeBk | varchar(10) | Direct mapping from programme business key. |
| PROGRAMME | PROGRAMME_NAME | STRING | SatProgrammeDetails | ProgrammeName | varchar(100) | Direct mapping. |
| PROGRAMME | AGE_RANGE | STRING | SatProgrammeDetails | AgeRange | varchar(20) | Direct mapping. |
| COURSE | COURSE_CODE | STRING | HubCourse | CourseBk | varchar(50) | Direct mapping from course business key. |
| COURSE | COURSE_NAME | STRING | SatCourseDetails | CourseName | varchar(200) | Direct mapping. |
| COURSE | PROGRAMME_CODE | STRING | SatCourseDetails | ProgrammeCode | varchar(10) | Direct mapping; review finding DV-005 notes structural ambiguity because ProgrammeCode is stored as free-text despite programme hub existing. |
| COURSE | SUBJECT_GROUP | INTEGER | SatCourseDetails | SubjectGroup | tinyint | Direct mapping with integer-compatible type alignment. |
| COURSE | SUBJECT_AREA | STRING | SatCourseDetails | SubjectArea | varchar(100) | Direct mapping. |
| COURSE | COURSE_LEVEL | STRING | SatCourseDetails | CourseLevel | varchar(10) | Direct mapping; coded domain not structurally enforced per DV-007. |
| COURSE | LANGUAGE_OF_INSTRUCTION | STRING | SatCourseDetails | LanguageOfInstruction | varchar(50) | Direct mapping. |
| COURSE | RECOMMENDED_TEACHING_HOURS | INTEGER | SatCourseDetails | TeachingHours | smallint | Direct mapping with integer-compatible type alignment. |
| COURSE | IS_CORE_REQUIREMENT | BOOLEAN | SatCourseDetails | IsCore | bit | Direct mapping with boolean-compatible type alignment. |
| COURSE_SECTION | COURSE_SECTION_ID | STRING | HubCourseSection | CourseSectionBk | varchar(120) | Direct mapping from concatenated section business key; review finding DV-004 notes business key is opaque and composed from SchoolCode||TermCode||CourseCode||SectionCode. |
| COURSE_SECTION | SECTION_CODE | STRING | SatCourseSectionDetails | SectionCode | varchar(20) | Direct mapping. |
| COURSE_SECTION | ROOM | STRING | SatCourseSectionDetails | Room | varchar(30) | Direct mapping. |
| COURSE_SECTION | SCHEDULE_PERIOD | STRING | SatCourseSectionDetails | SchedulePeriod | varchar(30) | Direct mapping. |
| COURSE_SECTION | CAPACITY | INTEGER | SatCourseSectionDetails | Capacity | smallint | Direct mapping with integer-compatible type alignment. |
| COURSE_SECTION | SECTION_STATUS | STRING | SatCourseSectionDetails | SectionStatus | varchar(20) | Direct mapping. |

Data Domain: Academic Operations
| Canonical Table Name | Column Name | Data Type | Data Vault Table Name | Data Vault Column Name | Data Type | Remarks |
|---|---|---|---|---|---|---|
| SCHOOL | SCHOOL_CODE | STRING | HubSchool | SchoolBk | varchar(20) | Direct mapping from school business key. |
| SCHOOL | SCHOOL_NAME | STRING | SatSchoolDetails | SchoolName | varchar(200) | Direct mapping. |
| SCHOOL | COUNTRY_CODE | STRING | SatSchoolDetails | CountryCode | varchar(2) | Direct mapping. |
| SCHOOL | CITY | STRING | SatSchoolDetails | City | varchar(100) | Direct mapping. |
| SCHOOL | TIME_ZONE | STRING | SatSchoolDetails | TimeZone | varchar(50) | Direct mapping. |
| SCHOOL | AUTHORIZED_PROGRAMMES | STRING | SatSchoolDetails | AuthorizedProgrammes | varchar(50) | Direct mapping; review finding DV-006 notes this is a comma-delimited multi-value attribute. If atomic canonical values are required, transformation must parse comma-separated codes. |
| ACADEMIC_TERM | ACADEMIC_TERM_CODE | STRING | HubAcademicTerm | AcademicTermBk | varchar(30) | Direct mapping from academic term business key. |
| ACADEMIC_TERM | TERM_NAME | STRING | SatAcademicTermDetails | TermName | varchar(50) | Direct mapping. |
| ACADEMIC_TERM | ACADEMIC_YEAR | STRING | SatAcademicTermDetails | AcademicYear | varchar(9) | Direct mapping. |
| ACADEMIC_TERM | START_DATE | DATE | SatAcademicTermDetails | StartDate | date | Direct mapping. |
| ACADEMIC_TERM | END_DATE | DATE | SatAcademicTermDetails | EndDate | date | Direct mapping. |
| ACADEMIC_TERM | INSTRUCTIONAL_DAYS | INTEGER | SatAcademicTermDetails | InstructionalDays | smallint | Direct mapping with integer-compatible type alignment. |
| SECTION_OFFERING | COURSE_SECTION_ID | STRING | HubCourseSection | CourseSectionBk | varchar(120) | Derived through LnkSectionOffering.CourseSectionHk -> HubCourseSection.CourseSectionBk. Section BK composition is opaque per DV-004. |
| SECTION_OFFERING | COURSE_CODE | STRING | HubCourse | CourseBk | varchar(50) | Derived through LnkSectionOffering.CourseHk -> HubCourse.CourseBk. |
| SECTION_OFFERING | ACADEMIC_TERM_CODE | STRING | HubAcademicTerm | AcademicTermBk | varchar(30) | Derived through LnkSectionOffering.AcademicTermHk -> HubAcademicTerm.AcademicTermBk. |
| SECTION_OFFERING | SCHOOL_CODE | STRING | HubSchool | SchoolBk | varchar(20) | Derived through LnkSectionOffering.SchoolHk -> HubSchool.SchoolBk. |
| TEACHER | TEACHER_ID | STRING | HubTeacher | TeacherBk | varchar(50) | Direct mapping from teacher business key. |
| TEACHER | FIRST_NAME | STRING | SatTeacherDetails | FirstName | varchar(100) | Direct mapping. |
| TEACHER | LAST_NAME | STRING | SatTeacherDetails | LastName | varchar(100) | Direct mapping. |
| TEACHER | EMAIL | STRING | SatTeacherDetails | Email | varchar(255) | Direct mapping; profiling for email format was NOT_RUN per glossary. |
| TEACHER | DEPARTMENT | STRING | SatTeacherDetails | Department | varchar(100) | Direct mapping. |
| TEACHER | IB_WORKSHOP_CERTIFIED | BOOLEAN | SatTeacherDetails | IbWorkshopCertified | bit | Direct mapping with boolean-compatible type alignment. |
| TEACHER | IS_ACTIVE | BOOLEAN | SatTeacherDetails | IsActive | bit | Direct mapping with boolean-compatible type alignment. |
| SECTION_TEACHER_ASSIGNMENT | COURSE_SECTION_ID | STRING | HubCourseSection | CourseSectionBk | varchar(120) | Derived through LnkSectionTeacher.CourseSectionHk -> HubCourseSection.CourseSectionBk; section BK composition is opaque per DV-004. |
| SECTION_TEACHER_ASSIGNMENT | TEACHER_ID | STRING | HubTeacher | TeacherBk | varchar(50) | Derived through LnkSectionTeacher.TeacherHk -> HubTeacher.TeacherBk. |
| SECTION_TEACHER_ASSIGNMENT | TEACHER_ROLE | STRING | LnkSectionTeacher | TeacherRole | varchar(20) | Direct mapping from link attribute. |

Data Domain: Enrollment Management
| Canonical Table Name | Column Name | Data Type | Data Vault Table Name | Data Vault Column Name | Data Type | Remarks |
|---|---|---|---|---|---|---|
| COURSE_ENROLLMENT | STUDENT_ID | STRING | HubStudent | StudentBk | varchar(50) | Derived through LnkEnrollment.StudentHk -> HubStudent.StudentBk. |
| COURSE_ENROLLMENT | COURSE_SECTION_ID | STRING | HubCourseSection | CourseSectionBk | varchar(120) | Derived through LnkEnrollment.CourseSectionHk -> HubCourseSection.CourseSectionBk; section BK composition is opaque per DV-004. |
| COURSE_ENROLLMENT | ENROLLMENT_STATUS | STRING | SatEnrollmentDetails | EnrollmentStatus | varchar(20) | Direct mapping. |
| COURSE_ENROLLMENT | SELECTED_COURSE_LEVEL | STRING | SatEnrollmentDetails | CourseLevel | varchar(10) | Direct mapping; coded domain not structurally enforced per DV-007. |
| COURSE_ENROLLMENT | ENROLLMENT_DATE | DATE | SatEnrollmentDetails | EnrollDate | date | Direct mapping. |
| COURSE_ENROLLMENT | DROP_DATE | DATE | SatEnrollmentDetails | DropDate | date | Direct mapping. |

Data Domain: Attendance Management
| Canonical Table Name | Column Name | Data Type | Data Vault Table Name | Data Vault Column Name | Data Type | Remarks |
|---|---|---|---|---|---|---|
| ATTENDANCE_EVENT | STUDENT_ID | STRING | HubStudent | StudentBk | varchar(50) | Derived through LnkAttendance.StudentHk -> HubStudent.StudentBk. |
| ATTENDANCE_EVENT | COURSE_SECTION_ID | STRING | HubCourseSection | CourseSectionBk | varchar(120) | Derived through LnkAttendance.CourseSectionHk -> HubCourseSection.CourseSectionBk; section BK composition is opaque per DV-004. |
| ATTENDANCE_EVENT | ATTENDANCE_DATE | DATE | LnkAttendance | AttendanceDate | date | Direct mapping from attendance link grain. |
| ATTENDANCE_EVENT | PERIOD_NUMBER | INTEGER | LnkAttendance | PeriodNumber | tinyint | Direct mapping with integer-compatible type alignment. |
| ATTENDANCE_EVENT | ATTENDANCE_STATUS_CODE | STRING | SatAttendanceDetails | AttendanceStatusCode | varchar(10) | Direct mapping; review finding DV-002 states no enforced foreign key to RefAttendanceStatus. |
| ATTENDANCE_EVENT | MINUTES_LATE | INTEGER | SatAttendanceDetails | MinutesLate | smallint | Direct mapping with integer-compatible type alignment. |
| ATTENDANCE_EVENT | ABSENCE_REASON | STRING | SatAttendanceDetails | AbsenceReason | varchar(200) | Direct mapping. |
| ATTENDANCE_EVENT | RECORDED_BY | STRING | SatAttendanceDetails | RecordedBy | varchar(100) | Direct mapping. |
| ATTENDANCE_EVENT | RECORDED_TIMESTAMP | TIMESTAMP | SatAttendanceDetails | RecordedDts | datetime2(7) | Direct mapping. |
| ATTENDANCE_STATUS | ATTENDANCE_STATUS_CODE | STRING | RefAttendanceStatus | AttendanceStatusCode | varchar(10) | Direct mapping from reference table. |
| ATTENDANCE_STATUS | STATUS_NAME | STRING | RefAttendanceStatus | StatusName | varchar(50) | Direct mapping. |
| ATTENDANCE_STATUS | IS_PRESENT | BOOLEAN | RefAttendanceStatus | IsPresent | bit | Direct mapping with boolean-compatible type alignment. |
| ATTENDANCE_STATUS | IS_EXCUSED | BOOLEAN | RefAttendanceStatus | IsExcused | bit | Direct mapping with boolean-compatible type alignment. |
| ATTENDANCE_SUMMARY | STUDENT_ID | STRING | HubStudent | StudentBk | varchar(50) | Unresolved: BvSatAttendanceSummary is keyed by EnrollmentHk and glossary does not provide a direct StudentBk column in the summary object. Mapping requires traversal BvSatAttendanceSummary.EnrollmentHk -> LnkEnrollment.StudentHk -> HubStudent.StudentBk. Traceable through relationships, but not a single source column. |
| ATTENDANCE_SUMMARY | COURSE_SECTION_ID | STRING | HubCourseSection | CourseSectionBk | varchar(120) | Unresolved: BvSatAttendanceSummary is keyed by EnrollmentHk and glossary does not provide a direct CourseSectionBk column in the summary object. Mapping requires traversal BvSatAttendanceSummary.EnrollmentHk -> LnkEnrollment.CourseSectionHk -> HubCourseSection.CourseSectionBk. |
| ATTENDANCE_SUMMARY | DAYS_PRESENT | INTEGER | BvSatAttendanceSummary | DaysPresent | int | Direct mapping from Business Vault summary. |
| ATTENDANCE_SUMMARY | DAYS_LATE | INTEGER | BvSatAttendanceSummary | DaysLate | int | Direct mapping. |
| ATTENDANCE_SUMMARY | DAYS_ABSENT_EXCUSED | INTEGER | BvSatAttendanceSummary | DaysAbsentExcused | int | Direct mapping. |
| ATTENDANCE_SUMMARY | DAYS_ABSENT_UNEXCUSED | INTEGER | BvSatAttendanceSummary | DaysAbsentUnexcused | int | Direct mapping. |
| ATTENDANCE_SUMMARY | ATTENDANCE_PERCENTAGE | DECIMAL | BvSatAttendanceSummary | AttendancePercent | decimal(5,2) | Direct mapping. |

Data Domain: Assessment and Achievement
| Canonical Table Name | Column Name | Data Type | Data Vault Table Name | Data Vault Column Name | Data Type | Remarks |
|---|---|---|---|---|---|---|
| ASSESSMENT | ASSESSMENT_CODE | STRING | HubAssessment | AssessmentBk | varchar(60) | Direct mapping from assessment business key. |
| ASSESSMENT | ASSESSMENT_NAME | STRING | SatAssessmentDetails | AssessmentName | varchar(200) | Direct mapping. |
| ASSESSMENT | ASSESSMENT_TYPE | STRING | SatAssessmentDetails | AssessmentType | varchar(20) | Direct mapping; coded domain not structurally enforced per DV-007. |
| ASSESSMENT | IS_INTERNAL | BOOLEAN | SatAssessmentDetails | IsInternal | bit | Direct mapping with boolean-compatible type alignment. |
| ASSESSMENT | MAX_SCORE | DECIMAL | SatAssessmentDetails | MaxScore | decimal(8,2) | Direct mapping. |
| ASSESSMENT | WEIGHT_PERCENT | DECIMAL | SatAssessmentDetails | WeightPercent | decimal(5,2) | Direct mapping. |
| ASSESSMENT_RESULT | STUDENT_ID | STRING | HubStudent | StudentBk | varchar(50) | Derived through LnkAssessmentResult.StudentHk -> HubStudent.StudentBk. |
| ASSESSMENT_RESULT | ASSESSMENT_CODE | STRING | HubAssessment | AssessmentBk | varchar(60) | Derived through LnkAssessmentResult.AssessmentHk -> HubAssessment.AssessmentBk. |
| ASSESSMENT_RESULT | COURSE_SECTION_ID | STRING | HubCourseSection | CourseSectionBk | varchar(120) | Derived through LnkAssessmentResult.CourseSectionHk -> HubCourseSection.CourseSectionBk; section BK composition is opaque per DV-004. |
| ASSESSMENT_RESULT | RAW_SCORE | DECIMAL | SatAssessmentResult | RawScore | decimal(8,2) | Direct mapping. |
| ASSESSMENT_RESULT | IB_GRADE | INTEGER | SatAssessmentResult | IbGrade | tinyint | Direct mapping with integer-compatible type alignment. |
| ASSESSMENT_RESULT | PREDICTED_GRADE | INTEGER | SatAssessmentResult | PredictedGrade | tinyint | Direct mapping with integer-compatible type alignment. |
| ASSESSMENT_RESULT | RESULT_TYPE | STRING | SatAssessmentResult | ResultType | varchar(20) | Direct mapping; coded domain not structurally enforced per DV-007. |
| ASSESSMENT_RESULT | ASSESSMENT_DATE | DATE | SatAssessmentResult | AssessedDate | date | Direct mapping. |
| ASSESSMENT_RESULT | ASSESSED_BY | STRING | SatAssessmentResult | AssessedBy | varchar(100) | Direct mapping. |