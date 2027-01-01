# Lab 3 — Behavior

## Sequence diagram: UC2 Book Lesson

```mermaid
sequenceDiagram
    actor Learner
    participant Web as Web App
    participant API
    participant DB as Database
    participant Video as Video-call Service

    Learner->>Web: Choose tutor and time slot
    Web->>API: GET tutor, subject, price and availability
    API->>DB: Read tutor profile, published slots and active bookings
    DB-->>API: Tutor details, slots and booking status
    API-->>Web: Tutor details and available slots
    Web-->>Learner: Show lesson details
    Learner->>Web: Submit booking request
    Web->>API: POST /lessons
    API->>DB: Check duplicate request and slot availability
    DB-->>API: Existing request and slot status
    alt Duplicate active request (extension 4a)
        API-->>Web: 409 Conflict with existing lesson
        Web-->>Learner: Show the existing lesson
    else Slot is no longer available (extension 4b)
        API-->>Web: 409 Conflict: slot unavailable
        Web-->>Learner: Explain and return to step 1
    else Booking is allowed
        API->>DB: Insert lesson with status Requested
        DB-->>API: Lesson created
        API->>Video: Create meeting room for lesson
        alt Meeting room created
            Video-->>API: Meeting link
            API->>DB: Save meeting link
            DB-->>API: Lesson updated
        else Video-call Service unavailable (extension 6a)
            Video-->>API: Temporary failure
            API->>DB: Schedule meeting-room creation retry
            DB-->>API: Retry scheduled
        end
        API->>DB: Store tutor notification
        DB-->>API: Notification stored
        API-->>Web: 201 Created with Requested lesson
        Web-->>Learner: Show lesson and status
    end
```

How it follows the use case:

| Use case | In the diagram |
|---|---|
| steps 1–4 | Tutor/slot selection, details display, request submission and duplicate/availability checks |
| extension 4a | The duplicate-request branch returns the existing lesson and ends the use case |
| extension 4b | The unavailable-slot branch explains the conflict and resumes at step 1 |
| steps 5–7 | The system stores a Requested lesson, handles meeting-room creation, stores the tutor notification and responds |
| extension 6a | The system keeps the Requested lesson and schedules a retry when the service is unavailable |

## State machine: Lesson

```mermaid
stateDiagram-v2
    direction LR
    [*] --> Requested : booking accepted
    Requested --> Confirmed : tutor confirms [reservation is valid]
    Requested --> Cancelled : learner cancels
    Requested --> Expired : after(30 minutes) [still Requested]
    Confirmed --> Cancelled : learner cancels
    Confirmed --> Completed : tutor marks lesson complete
    Cancelled --> [*]
    Completed --> [*]
    Expired --> [*]
```

The states are the values of `LessonStatus` in the [class diagram](../2-structure/README.md).
The 30-minute timer applies only while a lesson is Requested and is cleared when it leaves that state.
A Requested lesson reserves its time slot; confirmation checks that this reservation is still valid and that no
other active lesson uses the slot.

## State-event table

Every state meets every event. A cell says what happens: **→ State** (a transition), **reject** (the user gets an
error, nothing changes), **ignore** (nothing changes, no error) or **n/a** (the event cannot occur in this state).
No cell stays empty.

| State \ Event | tutor confirms | learner cancels | tutor completes | after(30 minutes) |
|---|---|---|---|---|
| **Requested** | → Confirmed if the reservation is valid; else reject | → Cancelled | reject: lesson is not confirmed | → Expired |
| **Confirmed** | reject: already confirmed | → Cancelled | → Completed | n/a: timer was cleared |
| **Cancelled** | reject: terminal state | reject: already cancelled | reject: terminal state | n/a: timer was cleared |
| **Completed** | reject: terminal state | reject: terminal state | reject: already completed | n/a: timer was cleared |
| **Expired** | reject: terminal state | reject: terminal state | reject: terminal state | n/a: timer already fired |

## Findings

| # | Cell | What the table showed | Decision |
|---|---|---|---|
| **F1** | **Requested × tutor confirms** | A Requested lesson already reserves its slot, so “slot is available” could incorrectly prevent its own confirmation. | Clarified the guard: the lesson's reservation must remain valid and there must be no other active lesson for that slot. Updated BR-2. |
| **F2** | **Cancelled/Expired × after(30 minutes)** | A slot must become bookable again when its active lesson is cancelled or expires, even though the old lesson remains in history. | Changed the Lesson–TimeSlot multiplicity to allow historical lessons to share a slot, while BR-5 limits each slot to one active lesson. |

## Tests that follow from the model

| Test | Events | Expected | Covers |
|---|---|---|---|
| TC1 | request → confirm → complete | Requested → Confirmed → Completed | the main lifecycle |
| TC2 | request → confirm again | Second confirmation is rejected; status stays Confirmed | a reject cell |
| TC3 | request → after(30 minutes) | Requested → Expired; the slot can be booked again | timeout and slot release |
| TC4 | request → cancel; another learner books the slot | First lesson is Cancelled and the new lesson becomes Requested | cancellation and one-active-lesson-per-slot rule |
