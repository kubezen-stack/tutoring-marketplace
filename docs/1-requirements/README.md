# Lab 1 — Requirements

## Use case diagram

![Use case diagram](use-case-diagram.svg)

Source: [use-case-diagram.puml](use-case-diagram.puml)

| Actor | Kind | What they want from the system |
|---|---|---|
| **Learner** | primary, a person | find a suitable tutor, book a lesson and cancel a booking |
| **Tutor** | primary, a person | publish availability, confirm lesson requests and manage a lesson |
| **Video-call Service** | supporting, an external system | create a meeting room for a confirmed lesson |

## Use case specification: UC2 Book Lesson

| Field | Content |
|---|---|
| **Primary actor** | Learner |
| **Level** | user goal |
| **Precondition** | The learner is signed in and the tutor profile is active. |
| **Success guarantee** | A Lesson with status Requested is stored for this learner, tutor and time slot. A notification for the tutor is stored and will be sent. |

**Main success scenario**

1. Learner chooses a tutor and an available time slot.
2. System shows the tutor, subject, lesson duration and price.
3. Learner confirms the lesson details and submits the booking request.
4. System checks that the learner has no duplicate active request for this tutor and slot and that the slot is still available.
5. System stores the lesson with status Requested.
6. System asks the Video-call Service to reserve a meeting room for the lesson.
7. System stores the tutor notification and shows the learner the lesson and its status.

**Extensions**

- **4a.** The learner already has an active request for the same tutor and time slot: System refuses the new request and shows the existing lesson. The use case ends.
- **4b.** The slot was booked by another learner while this page was open: System says that the slot is no longer available. The use case continues at step 1.
- **6a.** The Video-call Service cannot create a meeting room now: System keeps the Requested lesson and schedules meeting-room creation for later. The use case continues at step 7.

**Words used above.** An available slot is a time interval that the tutor has published and that has no confirmed or pending lesson. An active lesson request is a Lesson whose status is Requested or Confirmed.
