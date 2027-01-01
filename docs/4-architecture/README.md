# Lab 4 — Architecture

The model is in [workspace.dsl](workspace.dsl) (Structurizr DSL). Both diagrams are views of that same model.

## System context view

![System context view](context.svg)

## Container view

![Container view](containers.svg)

| Container | Technology | What it is responsible for |
|---|---|---|
| **Web App** | HTML, JavaScript in a browser | Lets learners find tutors, inspect available slots and request lessons; lets tutors publish availability and manage lessons. |
| **API** | Python | Enforces booking and lesson rules, stores notifications, contacts the Video-call Service and retries failed room requests. |
| **Database** | SQLite | Stores marketplace data, lesson history and pending room-creation retry jobs. |

## ADR-001 — Persist video-room retries in SQLite

**Status:** accepted

**Context.** UC2 step 6 asks the Video-call Service to create a meeting room. Extension 6a requires the system to keep
the lesson Requested and retry room creation later if that service is unavailable. An in-memory retry could be lost
when the API restarts, while a separate message broker would add another service to deploy and operate for this MVP.

**Decision.** The API stores failed room-creation attempts as retry jobs in SQLite and processes them in the background.

**Consequences.**

- ✓ Pending retries survive API restarts without adding a broker container; the lesson stays Requested as required by extension 6a.
- ✗ The API must manage retry scheduling and job state, and SQLite's write throughput limits how far this design scales.

**Alternatives that were rejected.** An in-memory retry was rejected because it is not durable. A separate message broker
was deferred because its operational cost is not justified for this small MVP.
