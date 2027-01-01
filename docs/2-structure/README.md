# Lab 2 — Structure and data

## Class diagram (domain model)

```mermaid
classDiagram
    direction LR
    class Learner {
        name
        email
    }
    class Tutor {
        name
        email
        hourlyRate
    }
    class Subject {
        name
        level
    }
    class TimeSlot {
        startsAt
        endsAt
        isPublished
    }
    class Lesson {
        createdAt
        status : LessonStatus
        meetingLink
    }
    class LessonStatus {
        <<enumeration>>
        Requested
        Confirmed
        Cancelled
        Completed
        Expired
    }
    Tutor "1" -- "0..*" TimeSlot : offers
    Tutor "1..*" -- "0..*" Subject : teaches
    Learner "1" -- "0..*" Lesson : requests
    Lesson "0..*" -- "1" Tutor : is assigned to
    Lesson "0..*" -- "1" TimeSlot : uses
    Lesson ..> LessonStatus
```

How to read it:

- A Tutor offers any number of TimeSlots; a time slot belongs to exactly one tutor.
- A Tutor teaches one or more Subjects; a subject can be taught by any number of tutors.
- A Learner requests any number of Lessons; a lesson belongs to exactly one learner.
- A Tutor is assigned to any number of Lessons; a lesson is assigned to exactly one tutor.
- A TimeSlot can be referenced by any number of historical Lessons; each lesson uses exactly one time slot.
- A time slot can have at most one active lesson (Requested or Confirmed); cancelled, completed and expired lessons do not block it.
- A Lesson has one value of LessonStatus; LessonStatus lists the states of a lesson.

A rule the diagram cannot show: at most one active lesson can use a time slot; this also prevents duplicate active
requests by the same learner for the same tutor and slot.

## ERD

```mermaid
erDiagram
    tutors ||--o{ time_slots : offers
    tutors ||--|{ tutor_subjects : teaches
    subjects ||--o{ tutor_subjects : groups
    learners ||--o{ lessons : requests
    tutors ||--o{ lessons : "is assigned to"
    time_slots ||--o{ lessons : uses
    learners {
        integer id PK
        text name
        text email UK
    }
    tutors {
        integer id PK
        text name
        text email UK
        real hourly_rate
    }
    subjects {
        integer id PK
        text name
        text level
    }
    tutor_subjects {
        integer tutor_id PK, FK
        integer subject_id PK, FK
    }
    time_slots {
        integer id PK
        integer tutor_id FK
        text starts_at
        text ends_at
        boolean is_published
    }
    lessons {
        integer id PK
        integer learner_id FK
        integer tutor_id FK
        integer time_slot_id FK
        text created_at
        text status
        text meeting_link
    }
```

## From the class diagram to the ERD

| In the class diagram | In the ERD | Rule used |
|---|---|---|
| class `Learner` | table `learners` | a class becomes a table; the table name is plural and snake_case |
| class `LessonStatus` | `lessons.status` | an enumeration becomes a text column with a fixed list of values |
| `Learner "1" -- "0..*" Lesson` | `lessons.learner_id` FK | one-to-many: the foreign key is on the "many" side |
| `Tutor "1" -- "0..*" TimeSlot` | `time_slots.tutor_id` FK | one-to-many: the foreign key is on the "many" side |
| `Tutor "1..*" -- "0..*" Subject` | join table `tutor_subjects(tutor_id, subject_id)` | many-to-many: a join table with two foreign-key primary keys |
| `Lesson "0..*" -- "1" TimeSlot` | `lessons.time_slot_id` FK | each lesson references exactly one time slot; the slot can have historical lessons |

**A rule the ERD cannot express — and where it will be enforced:**

- At most one active lesson for a time slot: a database partial unique index on `time_slot_id` should enforce it for statuses `Requested` and `Confirmed`. This also prevents duplicate active requests by the same learner for that tutor and slot.
- The lesson states must be exactly `Requested`, `Confirmed`, `Cancelled`, `Completed`, or `Expired`: enforced by a database `CHECK` constraint or application validation.
- A tutor can confirm a lesson only while its time-slot reservation is valid and no other active lesson uses the slot: enforced in the code in `Lab 5`, at the moment the status is changed.
