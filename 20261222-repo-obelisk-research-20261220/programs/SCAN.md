[All programs](README.md) · [Reversible evolution](../obelisk-reductions-20261220/sharp.md) · [Original ranking](../obelisk-revised-20261220/Report.md#pSCAN)

**Rank 49 · SOTA-NEW · Needs Audit Closure**

Use as the constructive language example · Theoretical Computer Science

# SCAN · Right congruence and shortest witnesses for an iterated pair scanner

In the aligned scanner, equal pairs vanish, a differing pair emits its first letter, and an odd last letter is pending. Completion means no pending letter at any iteration. All appended-suffix tests classify a word by its sequence of pending letters, including the blank value. For any nonempty raw tail \(u\), encode each letter as the unequal pair that emits it. Placing one equal pair first or last realizes either first-pair event with the same nonempty successor and the same freely chosen pending letter. Iterating backwards realizes all \(6^d\) joint patterns and all \(2^d\) event patterns inside every exact completion-profile fibre. Empty completion profile has a nonempty representative \(AA\), which is essential when a literal empty raw tail would force the last event to zero. The joint record from just the final completion profile costs exactly \(6^d\) labels. I independently generated all joint tapes through depth three with raw tail \(AB\). H31 predecessor classification · Joint theorem and Lean proof · Independent finite check

For a particular fixed-tail tape, the exact shortest raw word length sharpens the local worst-case length statement. At a pass with successor length \(L'\), event \(f\in\{0,1\}\) and remainder \(r\), at least \(2L'\) letters emit the successor and two extra are needed if the first pair must tie. One final symbol is needed exactly when the remainder is occupied. These are simultaneously attainable by omitting the extra equal pair when \(f=1\). Hence the exact length is \(2^d|u|+\sum_{j=0}^{d-1}2^j(2[ f_j=0]+[r_j\ne\mathrm{blank}])\). The maximum gives the written \(2^d|u|+3(2^d-1)\). The novelty is the explicit prescribed-event product inside every right language class. Myhill–Nerode classification and Bennett's history recording are established. The 2019 reversible transduction work treats reversible machine classes and closure. I found no exact prior occurrence of this aligned scanner and every-fibre product, including recent targeted searches. Lead with the formal transition language, the sharp alphabet and length, and the alignment restriction. **6/6/5/8/4/5/+1.** [Nerode, 1958](https://www.jstor.org/stable/2033204) · [Bennett, 1973](https://ieeexplore.ieee.org/abstract/document/5391327) · [Reversible transductions](https://www.sciencedirect.com/science/article/pii/S0304397519304128)

Check the alignment convention and combine it with D10



Use as the constructive language example · Theoretical Computer Science

- **Novelty 6** The exact fixed-tail optimum refines an existing worst-case bound
- **Hardness 6** A matching backward construction must realize every pending symbol
- **Domain 5** A specific formal language limits broad impact
- **Obelisk 8** Connects suffix experiments to a minimal observation record
- **Scoop 4** Low pressure on this exact pair rule
- **Supersession 5** A transducer classification could generalize it quickly
- **Wait 1** Check the alignment convention and combine it with D10
