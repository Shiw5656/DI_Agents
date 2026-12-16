#### Data Domain: Student Management
**Description:** Covers the core student profile and lifecycle within the academic environment, including identity, academic standing, admissions-related dates, and participation in IB programmes.
| Entity Name | Entity Description |
|---|---|
| Student | Represents an individual learner, including personal identity and academic profile information used to track the student across school processes. |
| Student Programme Participation | Represents a student’s participation in an IB programme at a school, including candidate type, programme status, start date, and expected graduation date. |

#### Data Domain: Academic Organization
**Description:** Covers the organizational structures used to deliver education, including schools, programmes, academic terms, and the academic offerings that define where and when learning takes place.
| Entity Name | Entity Description |
|---|---|
| School | Represents an IB school or institution delivering academic programmes, including school identity, location, time zone, and authorized programmes. |
| Programme | Represents an IB educational programme such as PYP, MYP, DP, or CP, including programme name and age range. |
| Academic Term | Represents a defined instructional period within an academic year, including term dates and instructional days. |
| Course | Represents an academic course offered as part of an IB programme, including subject area, level, language of instruction, and whether it is a core course. |
| Course Section | Represents a scheduled instance of a course delivery, including section code, room, period, capacity, and status. |
| Section Offering | Represents the business concept of a course section being offered at a specific school during a specific academic term. |

#### Data Domain: Teaching Resources
**Description:** Covers instructional staff and their teaching assignments within the academic delivery model.
| Entity Name | Entity Description |
|---|---|
| Teacher | Represents a member of instructional staff, including identifying and professional details such as department, certification, and active status. |
| Section Teacher Assignment | Represents the assignment of a teacher to a course section, including the teacher’s role such as primary teacher, co-teacher, or substitute. |

#### Data Domain: Enrollment Management
**Description:** Covers the student’s formal participation in scheduled classes and supports tracking of enrollment status over time.
| Entity Name | Entity Description |
|---|---|
| Enrollment | Represents a student’s enrollment in a course section, including enrollment status, selected course level, enrollment date, and drop date. |

#### Data Domain: Attendance Monitoring
**Description:** Covers student attendance events and derived attendance performance measures used to monitor participation, identify absence patterns, and support operational follow-up.
| Entity Name | Entity Description |
|---|---|
| Attendance Event | Represents a recorded attendance instance for a student in a course section on a specific date and period, including attendance status, lateness, and absence reason. |
| Attendance Summary | Represents summarized attendance measures for an enrollment, including counts of present, late, excused absences, unexcused absences, and attendance percentage. |
| Attendance Status | Represents the reference classification for attendance outcomes, such as present, late, excused absence, or unexcused absence. |

#### Data Domain: Assessment and Academic Performance
**Description:** Covers academic assessment definitions and student assessment outcomes used to evaluate progress, performance, and predicted or final achievement.
| Entity Name | Entity Description |
|---|---|
| Assessment | Represents an academic assessment component, including assessment type, internal or external nature, maximum score, and weighting. |
| Assessment Result | Represents a student’s result for an assessment within a course section, including score, IB grade, predicted grade, result type, and assessment date. |