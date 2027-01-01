# Tutoring Marketplace

Tutoring Marketplace is a small platform where learners find tutors and request individual or group lessons.
Learners can compare tutor profiles and choose a suitable time slot; tutors publish their subjects and manage their
availability. Today this is usually coordinated through chat, social networks and spreadsheets, where double
bookings and missed messages are common. The system centralizes requests, lesson statuses and notifications so
that both sides have one reliable plan.

| | |
|---|---|
| **Author** | Романюк Максим, Група ІПЗ-33 |
| **Roles** | Learner, Tutor |
| **Main use case** | UC2 Book Lesson |
| **Entity with a life cycle** | Lesson: Requested → Confirmed, Cancelled, Completed or Expired |
| **External system** | Video-call Service |

## Labs

| Lab | What is in it | Page |
|---|---|---|
| 1 — Requirements | use case diagram; the specification of one use case | [docs/1-requirements](docs/1-requirements/README.md) |
| 2 — Structure and data | class diagram; ERD; how one maps to the other | [docs/2-structure](docs/2-structure/README.md) |
| 3 — Behavior | one sequence diagram; one state machine with its state-event table | [docs/3-behavior](docs/3-behavior/README.md) |
| 4 — Architecture | C4 model: system context and container views; one decision record | [docs/4-architecture](docs/4-architecture/README.md) |
| 5 — Build and check | the code of the main use case, and the code compared with the models | [docs/5-build](docs/5-build/README.md) |

How AI was used: [docs/ai-log.md](docs/ai-log.md).

## Business rules

The rules of your subject area that the system must keep, whoever uses it. Write two in Lab 1; add a row whenever
you find another one (a guard or a time event of your state machine in Lab 3 is a business rule too).

| # | Rule |
|---|---|
| BR-1 | A learner has at most one active lesson request for the same tutor and time slot. |
| BR-2 | A tutor can confirm a Requested lesson only while its time-slot reservation is valid and no other active lesson uses the slot. |
| BR-3 | An unconfirmed lesson request expires after 30 minutes, allowing the learner to choose another slot. |
| BR-4 | A learner can cancel a lesson while it is Requested or Confirmed. |
| BR-5 | A time slot can have at most one active lesson (Requested or Confirmed); cancelled, completed and expired lessons do not block it. |
