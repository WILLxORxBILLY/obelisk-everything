# 24 · Every wait loop loses

## 24.0 · What is forced

**Finite rank fails for two silent waits.** Under [Report 23's renewal contract](../23/WAIT.md), the first possible failure is scalar rank **three**. The example has a single binary read with both answers always at least $3/8$ probable. Every finite preparation and test table, even the whole infinite table at once, has a static three-state fit. Yet no finite-dimensional quantum instrument can implement the two updates exactly.

![One open preparation with different silent command sequences.](atlas/01.png)

Every fixed wait block repeated forever loses the initial signal. Under unrestricted switching there is no uniform loss. Sections 24.6–8 show why those facts cannot coexist for a finite quantum device with two independent predictive differences. Sections 24.9–14 build a computable example. The lower rank theorem and sharp change under damping follow in 24.15–18. **Even approximation has a price.** In 24.19–28 we prove that the infimum of the worst single-read error over all finite quantum devices is exactly the same as for finite classical devices, about **5.0718 percentage points**. Every finite horizon alone admits zero error.

<!-- page -->

## 24.1 · What is supplied

Use [Algorithm §4.1](../23/source/Protocol.md). The 32 words and D1–D7, F1–F22 retain their [pinned meanings](LEDGER.md). All other mathematics and descriptive language are adjacent language.

**F12.** $X$ consists of all finite command and answer histories from named open entrances on the 52-site ring. $S$ records site, gate, commands and reports. $T$ is the joint response law to each future command word. $\mathcal A$ supplies the following menu, transitions and conditional weights. $C$ counts real rank, deterministic record labels, stochastic states or complex Hilbert dimension separately. F14 equality requires every conditional response on support, including refusal and its successor. This tests sufficiency, transition and memory.

1. In an open frame either A or B gives a certain blank, keeps the site and appends that letter to the current word $w$. A move gives shift one with probability $p(w)$, two otherwise, advances by that shift modulo 52 and closes.
2. In a closed frame repair acknowledges, keeps the site and reopens with the empty-word law. Other offers in both frames refuse and idle. All future laws depend only on these data. Multiply conditionals in order. Action selection is external. The same rows therefore work for adaptive policies.
3. The comparison class permits stationary completely positive instruments and fresh fixed ancillas. All persistent memory counts. Noise is an interior margin on the supplied law. For a candidate uniformly nonsharp instrument require a positive lower bound on each read effect on the private open block.

Only one new **choice** relative to 23.18 is needed, a second legal blank. With one the positive theorem holds. Remove probabilities and the two gates at each site suffice for support. Supply a time-varying, history-indexed lookup and the memory can move into that lookup. No native contact, occurrence, Hilbert geometry, external clock or inverse right is implied.

<!-- page -->

## 24.2 · Minimum repair and a compositional witness

![The six balanced four-letter words in lexicographic order.](atlas/02.png)

At a common length and letter count, remove the common offset and positive scale. [Future.obl](native/Future.obl) tests the resulting integer columns. Present gives $1,2,3,3,5,5$. After A gives $3,5,5,7,8,7$. Least twins are cases 2 and 3. For the after-A threshold seven, present 3 gives Both, 1 forces false, 5 forces true and 4 is infeasible. The extra bit marking cases 3 and 5 splits both ambiguous pairs. One bit computed from the issued history is optimal here. No function of the present alone can supply it.

[Order.obl](native/Order.obl) tests AA, AB, BA, BB. At fixed weight one the upper-left gain above the unit unscaled baseline is free. It is the left bit XOR the joint product, one charged product with Boolean disagreement free. Repeating a reading comparison after composition is necessary. The entire unrestricted law instead needs $2^n$ different predictive records after $n$ waits, despite allowing a three-coordinate linear calculation. No finite enlargement in the specified quantum class repairs the dynamics.

<!-- page -->

## 24.3 · Next irreducible reduction

The open question of [23.3](../23/REPORT-23.md) has a negative answer. The counterexample separates three operations that a low-rank data table can obscure.

* A prepared mixture and a suffix-dependent effect can fit every entry. Transport by fixed channels requires simultaneous compatibility with both left extensions of tests.
* A fixed controller can produce an arbitrarily good finite-horizon fit by carrying more state. The quantifier in the obstruction is one finite device for every word.
* A real inverse matrix is useful in recovering an issued word from exact probabilities. It does not undo a move, supply a read without disturbance or certify the private point restored by repair.

**Further reduction.** The sharp error in 24.24 is an infimum over all stationary finite devices. For each positive excess we give a terminating construction. Does any finite device attain the infimum exactly? The lower argument passes to recurrent limits. The upper one truncates a tree. Equality of the two bounds alone does not answer the attainment question.

The proof also separates numerical input classes. It supplies an effective example over computable reals and makes no rationality claim. It does not decide realizability for arbitrary word tables.

**Historical scope.** The [December two-shift reconstruction](../23/source/Fork.md) supplies the support used here. The reset law and waits are declared mathematical extensions. No part of this calculation identifies a mechanism for physical measurement or a forced rule of motion.
