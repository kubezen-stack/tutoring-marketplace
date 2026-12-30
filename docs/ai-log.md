# AI log

One short entry per lab — a few honest lines are enough.
If you did not use AI in a lab, write one line instead: "Lab 2 — AI not used."
Never give an AI tool passwords, keys or other people's personal data.

## Lab 1 — 2026-12-30

| | |
|---|---|
| **Tool** | Gemini |
| **What I asked** | After drafting `use-case-diagram.puml` and the UC2 specification for `Tutoring Marketplace`, I asked for a consistency review against the four classic use-case mistakes and extension completeness. |
| **What I accepted** | Kept `Video-call Service` on the right side of the system boundary and added extension `6a` for a Video-call Service outage fallback. |
| **What I rejected, and why** | Rejected adding a separate `Log In` use case and a `Time` actor for lesson expiry. Login is a precondition, and expiry is a business rule, not an actor's goal. |

<!-- Copy the block above for Lab 2, Lab 3, Lab 4 and Lab 5. -->
