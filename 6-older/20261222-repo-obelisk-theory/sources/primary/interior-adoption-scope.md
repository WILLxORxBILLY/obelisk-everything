# Questions for Will

**Decisions only Will can make, put one at a time, each with a recommendation.** A recommendation is PROPOSED. It becomes a ruling only on Will's words, which are recorded here verbatim.

| ID | Question | Recommendation | Asked | Answer |
|---|---|---|---|---|
| Q1 | Can an agent's reference be a repeating cycle, not only a single state? (E1) | Yes, option 2: "a reference state, or a repeating cycle of states" | 2026-10-11 | — |
| QB1 | Scope of the ruling on the deep-pass winner | Option 1: core as theory; outside links conditional | 2026-10-12 | "this is all right…" **RULED: option 1** |

**Queued, not yet asked** (order may change with Will's answers):

| ID | Question | Recommendation | Source |
|---|---|---|---|
| Q2 | Which kind of "true scale" is height: absolute (both ends fixed, identity only) or interval? | Absolute, since both ends are fixed by ruling | PW7 |
| Q3 | May an agent's reference drift slowly over moments? | Yes, as a separate clause after Q1 | E8; PW20 |
| Q4 | What form does work take, so that stigmergy can be stated? | Ask after Q1–Q3. Needed for E5 and HY2 | E5; S34, S41 |
| Q5 | Should a drawing rule (hull or shadow) be recorded as a candidate, as the cylinder was? | Shadow rule as the first candidate, not theory | E3 |
| Q6 | Should the theorems the rulings already imply (E7) be added to the approved Lean project? They are already proved in the research copy. | Yes, in a separate file marked "consequences" | E7 |
| Q7 | Should the sufficient condition for H1 (E4), already proved in the research copy, be recorded as a conditional result? | Yes, labelled conditional and outside the general theory (S31) | E4; PW25 |

---

## Q1. Can an agent's reference be a repeating cycle?

**Your wording (G27, recorded as S48):** "an agent is a cluster of content whose expressions together form a pattern with a reference state as an attractor: the pattern tends toward that state and returns to it when disturbed."

**What the prior work shows:**
- In the mathematics of change, an attractor is not always a single state (Milnor 1985; PRIOR-WORK PW18).
- A ball in a bowl settles to one resting point. That is a single-state attractor.
- A pendulum clock, a beating heart or a chemical clock settles into a repeating cycle. Nudged, it returns to the same rhythm, not to a point.
- Both are standard attractors.
- As worded, your sentence covers only the first kind, because it says "a reference state".

**Options:**
1. **Keep it to one reference state.** Systems that cycle are not agents on the cycle alone. Cycles stay with "internal motion" for later.
2. **Allow a reference state, or a repeating cycle of states.** Recommended.
3. **Allow any attracting set of states.** This also admits irregular, chaotic attractors, where "return" means only coming back somewhere near a set.

**Formal versions (one gloss per line):**

```
x_g(s): the agent's own expressions at moment s
Option 1:  ∃ r,  Stable(r) ∧ Attractive(r)
           one reference configuration that the pattern stays near and converges to
Option 2:  ∃ R ∈ { {r},  a cycle r₀ → r₁ → … → r_{p−1} → r₀ },  Invariant(R) ∧ Stable(R) ∧ Attractive(R)
           one configuration, or a loop the pattern keeps going round; disturbed, it returns to the loop
Option 3:  ∃ R closed,  Invariant(R) ∧ Stable(R) ∧ Attractive(R)
           any set the pattern settles into, however irregular
```

**Recommendation: option 2.**
- Cycles are the most common attractor besides a single point.
- The record already lists "endogenous cycles" and "internal motion" as strong unproved implications (S34). Option 2 gives them a home without a new primitive.
- Option 3 would weaken "tends toward that state" more than any example so far needs.

**Cost:**
- It changes your S48 wording, so it stays PROPOSED until you say yes.
- Testing any of the options still needs a distance between configurations (E2), which stays an application matter.

**Will's answer:** —

---

## QB1. Scope of the ruling on the deep-pass winner (asked 2026-10-12)

**Will's words (verbatim):** "okay i want to rule on this now. this was a valid pass and it belongs in the theory formally"

**Question:** which parts enter the theory?
- **Option 1 (recommended): the core enters as theory.** That means the pairing, the dual interior, the interior residual and its share, zero exactly at the surface, the two-routes law and the certificate (W1–W11). The section-6 answer is "yes". The links to the outside gap (W12–W17) enter as *conditional* theorems: they hold under the hull or shadow drawing rule, which stay candidates (§12, S50). The share ι is never a reading and never enters L3 or V.
- **Option 2:** everything, including the hull and shadow rules as theory. This would select a drawing rule, against §12 and S50.
- **Option 3:** the definitions only (W1–W4); the theorems come later.

**Will's answer (2026-10-12, verbatim):** "this is all right. send the prompt over yourself then we do another deep research pass"

**RULED, not ratified: option 1, the recommended package.**
- The core (W1–W11) enters the theory.
- The outside links (W12–W17) enter as conditional theorems under the hull or shadow rule, which stay candidates.
- ι is never a reading and never enters L3 or V.
- The section-6 answer is "yes".
- The four ADDED items become ruled: the common unit; "opposes" = more than a right angle at A; A10 across moments; the §2 replacement sentence (exact wording to be shown to Will by the formalization session).
