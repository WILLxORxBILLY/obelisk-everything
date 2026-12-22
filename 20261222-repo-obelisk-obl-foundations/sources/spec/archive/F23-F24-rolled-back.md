# Rolled back from SPEC.md (2026-12-18, author request: "roll it back to f22")

## F23. Memory is state
Memory is a collection of retained outputs:

$$R(h) = (q_1(h), \ldots, q_k(h)).$$

**Three conditions, separated (session cell 42, 400 random machines ≤ 5 states, random retained tuples)**
| Condition | Meaning | Count |
|---|---|---|
| Sufficient | `R ⊢ Q_h`: R determines every future outcome (F15 + F21) | 296 / 400 |
| Exact | `R(h) = R(h') ⟺ h ~ h'` | 53 / 400 |
| Update-closed | `R(h) = R(h') ⇒ R(ha) = R(h'a)`, so `R(ha) = u(R(h), a)` | all sufficient cases in this sample |

**Reading.** "Memory is state" holds in the precise form: **state is the minimal memory.** Any sufficient R refines `~` (F15 minimality); the coarsest sufficient R *is* `Trace/~` (F22). Most sufficient memories retain more than state (243 of 296 here).

**Caution on update closure.** The sample's features were all update-closed, so the 0 failures are a sampling artefact. In general sufficiency does **not** imply update closure. Counterexample: `R(h) = (state(h), [len(h) = 3])` is sufficient, but traces of length 1 and 2 in the same state share R while their one-step extensions differ. A memory an agent can maintain step by step must be both sufficient and update-closed; `~` itself always is (F22).

**Requirements**
- A memory declares its update map `u(r, a)`; the checker verifies `R(ha) = u(R(h), a)` and `R ⊢ Q_h`. Both decidable on finite systems.
- Retained outputs need canonical equality (F15). Memory cost = number of retained outputs k (or their total width), a component of C.

## F24. Minimum memory
If there are N distinct required future profiles, the minimum unrestricted fixed-width memory is

$$\boxed{M = \lceil \log_2 N \rceil}$$

assuming arbitrary encoding and decoding are permitted. For an existing record R that must also recover a target q, the minimum supplementary alphabet size is

$$K = \max_r \lvert q(R^{-1}(r)) \rvert,$$

and the necessary additional binary memory is `⌈log₂ K⌉` for a nonempty domain.

**Verified (session cell 45, 400 random (R, q), |X| ≤ 6, |Z| ≤ 3, |Y| ≤ 4, exhaustive search over supplements):** the smallest supplement s with `(R, s) ⊢ q` has alphabet exactly K in every case; `⌈log₂ N⌉` is the least width injectively encoding N profiles in every case.

**Reading.** K is the worst-case number of distinct outcomes F16 calls *Undetermined* within one retained value: the supplement must split each fiber `F_r` by its compatible outcomes. K = 1 iff `R ⊢ q` (no extra memory). M is F24's first formula applied to State (F22): N = |Trace/~| over required futures.

**Supplement vs re-encoding (finding).** Keeping R fixed and adding `⌈log₂ K⌉` bits is not always optimal overall. In 84 of 400 cases, `⌈log₂|R|⌉ + ⌈log₂ K⌉ > ⌈log₂|{(R(x), q(x))}|⌉`: re-encoding the joint record from scratch saves bits. Cause: ceilings do not add, and fibers need not all use K values. So the formulation (F12) must state whether the existing record is **frozen** (supplement only; cost `⌈log₂ K⌉`) or **re-encodable** (cost from the joint profile count).

**Requirements**
- N = 1 gives M = 0 (nothing to remember); K is defined only over occupied r (F_r ≠ ∅), matching Infeasible in F16.
- Encodings and decodings are part of the program and must be canonical (e.g. profiles numbered in a fixed order), or two implementations store different bits for the same state.
- Widths are bit counts in C; under "fixed-width" no variable-length or entropy coding is implied.
