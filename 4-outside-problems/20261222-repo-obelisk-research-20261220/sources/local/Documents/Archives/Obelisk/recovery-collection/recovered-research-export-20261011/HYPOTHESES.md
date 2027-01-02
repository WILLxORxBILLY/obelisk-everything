# Hypotheses: testable claims the theory suggests

**Draft 1, 2026-10-11. Every entry has status HYPOTHESIS.** None is Obelisk's theory, and none is Will's except where his words are quoted (H1 is his, G25/S50). A hypothesis is not asserted. It is a claim about systems that observation could count against.

**Each entry gives:**
- the statement, plain and formal;
- the part of the theory it comes from;
- the added assumptions it needs, labelled ADDED;
- what observation would count against it, and in which kind of system;
- its status.

A hypothesis can be tested only where an application declares how the gap, L2 and work are measured (§8; S28 item 3). "Which phenomena?" stays the empirical question (S14).

| ID | Hypothesis | From | Needs |
|---|---|---|---|
| HY1 | Near the surface, the fraction of the gap removed per window stays bounded below 1 | H1 (Will); E4 | Continuous moments; a declared gap |
| HY2 | No free shrink: across a window with no supplied work, the gap does not shrink | §5 (S30); PW26 | A declared work measure |
| HY3 | Where stigmergy holds, shrinking windows tend to follow shrinking windows | Stigmergy conjecture; E5 | E5 holding; repeated windows |
| HY4 | An agent with a cycle as its reference makes L3 swing with the cycle's period | E1 (if adopted) | E1; a drawing rule |
| HY5 | Enclosing agents change more slowly than the agents inside them | Nesting (G27/S48); PW21 | Identified nested agents |

---

## HY1. Approach slows in proportion near the surface

**Statement.** Take windows of equal length in a history where the gap shrinks toward zero. The fraction of the remaining gap removed in each window stays below some fixed bound short of 1, however small the gap becomes.

**Formal:**

```
gap(t) / gap(t′) ≥ e^(−L·(t − t′))   for some fixed L and every window (t′, t] in the run
                                      each window keeps at least a fixed fraction of the gap it started with
```

**From:**
- H1 (Will, G25/S50): "the surface is an asymptotic limit";
- E4: this bound is the record-level signature of a rate law that never changes infinitely sharply, and under it H1 holds.

**ADDED:** moments are continuous, and windows of equal length can be compared.

**What would count against it:**
- a history in which the fraction removed per window climbs toward 100% as the gap gets small;
- that is, the gap reaches the record's resolution in finitely many windows, with the *relative* shrink speeding up near the end;
- for example, a square-root law, g′ = −c√g.
- Where to look: any system with a declared gap measured against a fixed reference shape, at regular moments. Physical relaxation and construction toward a target form are candidates.

**Note:** "exactly zero" cannot be observed directly, because a gap below the record's resolution looks like zero. HY1 is stated through the relative shrink, which can be observed.

**Status:** HYPOTHESIS.

---

## HY2. No free shrink

**Statement.** Across a window in which no work is supplied, the residual volume does not shrink.

**Formal:**

```
suppliedWork(W) = 0  ⇒  rawChange(W) ≤ 0, so L3(W) ≤ 0 whenever a reading is defined
```

**From:**
- §5 (S30): "Density describes the energy required to reduce a unit of residual space";
- the thermodynamic direction noted in PW26: ordering costs work.

**ADDED:** a declared measure of supplied work.

**Conflict note:**
- S30 keeps L2, capacity, supplied work, required work and change in residual volume distinct, and selects no law linking them.
- HY2 is such a link. So it can be held only as a hypothesis. Adopting it as a law would be an extension needing Will's yes.

**What would count against it:** a well-formed reading with L3 > 0 over a window whose recorded supplied work is zero, in a system with a declared work measure. One example would be a gap that shrinks spontaneously, with no work done.

**Status:** HYPOTHESIS.

---

## HY3. Stigmergy makes shrinking persist

**Statement.** In a system where work leaves traces in a shared state, and those traces decide later work, shrinking windows tend to follow shrinking windows.

**Formal:**

```
corr( L3(W_k), L3(W_{k+1}) ) > 0   over successive windows of equal length
                                    shrink tends to follow shrink
```

**From:**
- the retained stigmergy conjecture (S34, S37), stated formally as E5;
- the literature's self-reinforcing building (Theraulaz & Bonabeau; PW23).

**ADDED:** E5 holds; a run of successive well-formed readings.

**What would count against it:**
- zero or negative correlation between successive L3 values in a system where stigmergy is independently established;
- examples: collective construction coordinated only through the structure (PW23);
- the test must rule out a common trend, e.g. by comparing with shuffled windows.

**Status:** HYPOTHESIS. It depends on E5.

---

## HY4. A cycling reference makes L3 swing

**Statement.** Suppose the agents that dominate a system's state space have a cycle as their reference (E1). Then readings on windows shorter than the cycle show L3 changing sign with the cycle's period. Readings on windows of exactly one period show L3 near zero.

**From:** E1 (if Will adopts it); the cycle literature (PW24).

**ADDED:**
- E1;
- a drawing rule under which those agents' expressions move the gap.

**What would count against it:** no periodic sign change in L3 on short windows, in a system whose agents independently show a stable cycle. A rhythm with a known period, measured against a fixed reference, is an example.

**Status:** HYPOTHESIS. It depends on E1.

---

## HY5. Enclosing agents change more slowly

**Statement.** Where agents nest, the enclosing agent's pattern returns to its reference more slowly than the patterns of the agents inside it.

**From:**
- nesting (G27/S48: "Agents may contain smaller agents");
- Simon's near-decomposability and Haken's slow order parameters (PW21, PW14).

**ADDED:**
- a way to identify the nested agents;
- E2, a distance for measuring return times.

**What would count against it:** an enclosing agent whose return time after a disturbance is shorter than those of its component agents, in a system where the nesting is independently established.

**Status:** HYPOTHESIS.
