## F16. Force
Given a retained value r, the compatible cases are `F_r = {x : R(x) = r}`. Then

$$R=r \Vdash q=y \iff F_r \neq \varnothing \;\wedge\; \forall x\in F_r,\ q(x)=y.$$

| Compatible outcomes | Status |
|---|---|
| None | Infeasible |
| Only 0 | Forced false |
| Only 1 | Forced true |
| Both | Undetermined |

A checker that runs out of resources reports **unknown**. These statuses concern possible completions; their relationship to the four charge names of F5 requires an explicit translation.

Discharges the D6 row "Force" (restricted preservation test).

**Verified (session cell 30, 3000 random R, binary q, |X| = 7):** `R ⊢ q` iff no retained value r is Undetermined. Force is preservation read one record value at a time; Infeasible values impose nothing.

**Structure.** The status is the set of compatible outcomes `q(F_r) ⊆ {0,1}`: ∅, {0}, {1}, {0,1}. Ordered by inclusion this is the four-element lattice of a Belnap-style logic (background, not source-checked). For general Y (F15) the status is any subset of Y; "forced y" = the singleton {y}.

**Proposed translation to the F5 charges (for author confirmation).** Restrict to the frame F = {a, b} and record the set of outcomes the profile attains:
| F5 charge | profile on (a,b) | status on F |
|---|---|---|
| is | (0,1) | Undetermined |
| isn't | (1,0) | Undetermined |
| both | (1,1) | Forced true |
| neither | (0,0) | Forced false |
| — | (empty frame) | Infeasible |
The map is **not** a bijection: *is* and *isn't* collapse (they differ only in which probe yields 1), and Infeasible has no charge. So charges are ordered profiles and statuses are unordered outcome sets; the names must not be identified. This supports the author's caution.

**Requirements (determinism)**
- *Unknown must be reproducible.* The resource bound is a component of C (F12) measured in deterministic units (evaluation steps, cases examined), never wall-clock time or memory pressure. Same formulation ⇒ same Unknown.
- *Status is a five-valued result* {Infeasible, Forced false, Forced true, Undetermined, Unknown}. Unknown is a property of the checker under C, not of (R, r, q); the spec must keep the two apart in traces.
- When Undetermined, the canonical witness is the least pair x, y ∈ F_r with q(x) ≠ q(y) (consistent with F15).

