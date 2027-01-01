## F21. Trace becomes a query
One of the central reductions of Obelisk. Take a trace h and leave its future continuation t open:

$$\boxed{Q_h(t) = \operatorname{view}(ht)}$$

The trace now defines a query. Its probes are possible continuations; its outcomes are the observations resulting from those continuations. Two traces are mechanically equivalent precisely when

$$h \sim h' \iff \forall t,\ Q_h(t) = Q_{h'}(t).$$

**Verified (session cell 39, 300 random deterministic machines, ≤ 6 states, binary actions and views, traces up to length 6):**
- *Right congruence:* `h ~ h' ⇒ ha ~ h'a` for every action a. Extending equivalent traces keeps them equivalent, so `~` classes can serve as states.
- *Minimality:* the number of `~` classes equals the number of states in the minimal machine (reachable states merged by future behaviour). This is the Myhill–Nerode construction; the D4 "State" row is now a theorem, not a definition.
- *Bounded futures suffice:* with n states, continuations of length ≤ n already decide `~` (adding 3 more steps never split a class). On a finite system `~` is decidable.

**Reading.** F21 closes the loop with F15: State = the coarsest record R on traces with `R ⊢ Q_h` for all futures, i.e. Minimality applied to the trace query. Memory = the distinctions of h that `~` retains. Every construct in the D4 table is now derived.

**Requirements / open points**
- **view** is the first appearance of an observation map. It belongs to the formulation (F12) and must be a function of the trace with canonical equality on its outcomes (F15). Is it supplied by the execution law (A1), or separate?
- "∀t" ranges over *admitted* continuations. Until A1 states which interactions are admitted, `~` is defined relative to the free monoid of F20.
- Deciding `~` needs finitely many states (or a bound in C); otherwise it is reported Unknown (F16), with the bound in deterministic units.

