# AI log

One short entry per lab — a few honest lines are enough.
If you did not use AI in a lab, write one line instead: "Lab 2 — AI not used."
Never give an AI tool passwords, keys or other people's personal data.

## Lab 1 — 2026-12-30

| | |
|---|---|
| **Tool** | Gemini |
| **What I asked** | For `Tutoring Marketplace`, I used Gemini as a reviewer after completing my first draft of `use-case-diagram.puml` and the `UC2 Book Lesson` specification. I asked it to point out goal-level use cases, actor placement, and missing or malformed extension cases. |
| **What I accepted** | Gemini confirmed that the external actor should remain outside the system boundary. I clarified the `6a` fallback so that a Video-call Service outage does not discard an already requested lesson. |
| **What I rejected, and why** | I did not accept the suggested `Log In` use case or a separate `Time` actor for expired lessons. Sign-in belongs in the precondition of `UC2`, while lesson expiration is a domain rule enforced later by the state model rather than a goal initiated by a person or system. |

<!-- Copy the block above for Lab 2, Lab 3, Lab 4 and Lab 5. -->
