## F22. State emerges
The state is the equivalence class of traces with identical observable futures:

$$\boxed{\mathrm{State} = \mathrm{Trace}/\!\sim}$$

The state update follows from the definition: `Q_{ha}(t) = Q_h(at)`. The continuation query updates recursively. This is the exact sense in which queries become mechanical states.

**Open (author):** the stronger claim that every recursively generated comparison query necessarily enacts itself as a trace.

**Why the update is sound**
- `Q_{ha}(t) = view((ha)t) = view(h(at)) = Q_h(at)`: it is associativity of trace concatenation (F20), nothing more.
- *Well defined on states:* if `h ~ h'` then `Q_{ha}(t) = Q_h(at) = Q_{h'}(at) = Q_{h'a}(t)`, so `[h]·a = [ha]` does not depend on the representative. This is the right-congruence property verified in session cell 39 (300/300 machines).
- So `(Trace/~, [ε], [h]·a = [ha], view)` is a deterministic machine, and it is the minimal one (cell 39). Determinism of state update is a theorem, not an assumption.

**Making the open claim precise (proposal).** F21 maps traces to queries (`h ↦ Q_h`, probes = continuations). The open claim is the converse: every query of F4/F9 (probes = items of U) is `Q_h` for some trace h under some admitted execution law. Two readings to separate:
- *Realizability (weak):* for each q there exists a law and an h with `Q_h ≅ q` under an encoding of probes as continuations. Plausible and testable once A1 exists.
- *Necessity (strong, as stated):* the comparison algebra itself forces such an enactment, with no additional law. This conflicts with the D6 amendment ("execution requires an actual law … not a consequence of static comparison alone") unless the law is itself derivable. Recorded as **O22.1**.

---

