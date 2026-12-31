# r3-cost: what the write-up (v15) is missing on cost

Agent-written, 2026-12-23. Numbers like 018 mean `r3-cost-018` in the jsonl file.

## Short answer

The write-up says "`other` is free and `change` is paid" and stops. The record says more. It is the standard AND-gate count. It joins P versus NP in two exact ways. And three different "costs" are mixed under one word.

## 1. Free and paid is the standard gate count, and the record knows it

- XOR free, AND paid is multiplicative complexity. The Dec 18 transcript: "At width one, this equals multiplicative complexity" (023). The HC4 paper defines it and names Schnorr, Mirwald-Schnorr and Boyar-Peralta (032, 033).
- Beal's overnight result (Dec 21, UI 8:27 AM) is the same count: the sum over used blocks of (block size minus one), with any sharing and reuse (007, 008). That is the plain AND count of a conjunction (my reading). Status: reported Lean-checked. The Dec 22 23:06 synthesis says the Lean source "remains a source recovery obligation" (002). Reported, not re-found. (Dec 31: the Dec 21 source is still absent; a Codex study gives a new Lean proof of the count, "No equality to the unavailable historical implementation is claimed.", `../BACKFILL-20261231.md` §3.8.)
- Small exact counts: a full binary adder needs one paid change (022). The seven-state witness needs one, with an unpriced extra observation (015, 006).

## 2. P versus NP through Force

1. A true switch is possible exactly when the formula is satisfiable. "The switch is forced false precisely when the formula is unsatisfiable" (024). A Lean source exists (13 lemmas); I did not rebuild it. The Dec 13 19:07 UTC answer states it (039).
2. So deciding "is the switch forced" on every formula decides SAT (040). With 3-SAT NP-complete (standard), this is exact.
3. Compact does not mean easy. The overnight blueprint gets polynomial Force only on a stated interval family, "not a universal polynomial-time theorem for arbitrary mathematical predicates" (009, 003). Both "Force is polynomial" and "Force decides SAT" are true, of different inputs.
4. Dec 13: two compiled procedures need at least 2^m steps on one family (041). "The cost is the issue" (042). That bounds those programs, not all algorithms. Open.
5. Two routes to a separation, neither closed. Uniform: P = NP iff some panel stage has zero worst-pair uncertainty (written; Lean for the abstract part, the general orthogonality theorem; 053, 054, 044). Dec 31 (corrected after audit N12-06): the collection also states the characterization in Lean (`fundamental-9d56c052/lean/StandardComplexity.lean`, assuming `NPComplete L₀`), but it does not build as tracked ("The original import chain failed."; `PanelEntropy.lean` is missing). A Codex study rebuilt the chain with its own replacement module and reports a proof of the equivalence for a fixed language satisfying the archive's NP-completeness (`AllPanels.lean`), not rerun here (`../BACKFILL-20261231.md` §3.8). Circuit: a super-polynomial AND count for one NP language would put it outside P/poly (035); the converse fails, because zero-gate advice defeats the nonuniform class (037).
6. Search-prefix criterion: one polynomial record rule would decide SAT. Written equivalence, no rule built (038).

## 3. The finite counts: 31-AND and HC4

- S4 is the satisfiability indicator of the complete four-variable 3-CNF template, 32 activation coordinates (026). So its AND count is the circuit price of the switch on that template (my reading; the file does not say it so).
- Billy ordered the 31-AND attack himself (025, Dec 18 08:39 UTC). A parity argument gives at least 31 (written, 028). No 31-AND circuit and no proof of 32 was found (027, 029). Open.
- HC4 is a different function: parity of six directed 4-cycle terms on twelve bits. Lower bound 9 is Lean (030). Upper bound 14 has a Lean source `hc4_in_14_ands` in the repo, not rebuilt. The interval 9 to 14 is open (031). HC4 is not the force switch.

## 4. Three costs the write-up merges

- Gates: sections 1 to 3.
- Requests: Task 85's 2, 3 and 6 are one per request; hardware and menu cost are "outside this unit" (020, 021). Not AND gates.
- Memory: the minimum record. The cost of one distinction is not the cost of keeping all; the exact minimum 2L+1 is memory (057). Billy's Dec 20 12:48 prompt asks whether "1+2L" is forced (016): memory, not gates (my reading).

## 5. "The critical binary exponential"

By the record: if d binary marks are the least that keep every required distinction, all 2^d - 1 nonzero reports must occur (055, 011, 049). At d = 2 there are three nonzero charges; with three, NAND (all Boolean functions) is reachable, with two it is not (051, 052).

Billy's uses:
- Dec 12, 21:17 UTC: asked what it is; then "this is a foundational theory of computation". 21:48: "my hypothesis is that it does up to the point of the binary critical exponential" (050). The answer: a threshold where a third kind of difference is forced (049).
- Dec 13, 18:49 UTC: "critical binomial exponent" (key 7020). The session defined it as minimum binary width, apart from the solver's visited states (045, 046). The bound is on the record; decision time is the missing step (047).
- Dec 19 to 20: he says it is being ignored (058, 010).

It counts record size or reports, not time and not gates (019, 034, 036, 056). One exception: Dec 20 09:24 UTC, k paid crossings separate at most 2^k configurations (018). That ties 2^d to AND count under stated hypotheses. Reported kernel-checked, not rebuilt.

## 6. Exponential-29199 and entropy

Billy, Dec 20 13:02 UTC: "What about critical binary exponential? What about our grand unification of entropies?" (013). Answer 13:11 (012): the exponential can be fully saturated while Shannon entropy grows only like the log of the width.

Plain words: take a poset of m states. Every nonzero m-bit difference occurs exactly when the order has height at most two, giving 2^m patterns. Under a fair independent switch law, entropy is the sum over states of 2^(-number above), and its minimum is log2 m + O(1) (005). So huge latent distinguishability and tiny entropy coexist. Study caveats: the law is supplied (014); the extra gate moves into acquisition (006); "State count, difference saturation, and weighted entropy must not be equated" (004).

## 7. "p orthogonal to np via entropy"

- Dec 12, 14:40 UTC, Billy: "p is orthogonal to np". Two minutes later: every fixed question eventually goes blind to the pair; Lean for the general theorem, written for the complexity use (053, 054).
- Dec 13, 19:01 UTC: for one satisfiable and one unsatisfiable formula at equal weight, one bit of uncertainty remains if the records agree, none if they differ (043, 044).
- Dec 20 12:48 UTC: Billy names it again (017). Dec 21: "orthogonality is entropy" has content only if pairing, question and probability law are kept (059).
- Dec 22 23:06: the quantity is a Boolean obstruction index, not automatically Shannon entropy (001).

My reading: "via entropy" is the P-versus-NP test written as a one-bit failure indicator. It adds no bound. The critical exponential enters only as a record-size bound on implementations.

## Where my priors moved

1. "The Dec 13 switch" is the Dec 13 re-find. An AI-written timeline puts the first source at Dec 11 20:10 Chicago, Dec 12 02:10 UTC.
2. I expected 2, 3, 6 to be gate counts. They are request counts.
3. I expected Force on compact inputs to be hard everywhere. It is polynomial on stated families.

## Not checked

No Lean or code was rebuilt. The timeline is an AI study. Slurs in some Dec 13 messages are left out. Not every newest Drive zip was opened.
