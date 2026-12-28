# Distinguishable futures can still share a path

[Signed-state model](Signed.md) · [Lean proof](Agreement.lean) · [Tests](verify.py) · [Five-source example](Fibre.obl)

The pinned language result `Futures.tell_apart` says that distinct good states differ in what replies **can** occur to some question. A possible reply on only one side can witness different future sets. It need never be the reply that occurs. Here is the exact additional condition needed for certain identification of a pair.

## A pair theorem using only the signed operations

Let states (L,s) and (M,t) obey `Futures.good`. Fix the menu of all charges in the carrier with own change zero. At each node choose one such question, observe just its reply and continue from the updated state. Both replies on a free question are admitted. No access to a flag saying whether the reply was forced. Require success on **every** legal path.

**One question or no finite strategy.** A pair admits guaranteed discrimination iff s and t disagree on L ∩ M. The conflicting charge itself suffices. Conversely, if their signs agree there, every question has at least one common reply after which they still agree on their new intersection. This implication is general for the additive carrier and sign laws of Futures.lean. No amplitudes, finite dimension or distribution are needed.

**Proof.** Write c for the next question. For every v in L with v+c in M consider

    r(v) = s(v) + t(v+c) + β(v,c)     (binary sums).

All these values coincide. For two such v,w the sum v+w lies in both supports. Expand its two equal signs by fusion, using v+w=(v+c)+(w+c). The β(v,w) terms cancel. Also β(c,c)=0, and β(c,w)=β(w,c) since w,c,w+c have own change zero. What remains is r(v)=r(w).

Use this common bit if present and either bit otherwise. Taking v=c or v=0 shows it respects each forced reply. A new common charge can be old on both sides, shifted by c on both, or shifted on just one side. In the first two cases agreement follows from the old common sign and identical fusion rule. In the mixed cases it is precisely the equation for r(v), using β(v+c,c)=β(v,c). This proves closure. Follow a common reply down any adaptive tree. The resulting common leaf prevents certain discrimination. Conversely if signs conflict, returning the answer to that charge separates immediately. See `Agreement.keep`, `sharedOutcome` and `iff_all_tests` in [Agreement.lean](Agreement.lean). The charge zero, if included, is always forced false and may be dropped.

## A geometric reading of the same obstruction

Specialize to n wires. On a real basis indexed by binary strings b let W(x,z)e_b = (−1)^(z·b)e_{b+x}. Thus W(u)W(v)=(−1)^β(u,v)W(u+v). Every nonidentity word has trace zero, by a shift or cancellation of diagonal signs. Set

    P(L,s) = (1/N) Σ_{v in L} (−1)^s(v) W(v),     N=2^n.

Fusion makes the signed summands a group. Averaging gives an idempotent, symmetric since q vanishes on L, of trace one. It projects onto the common signed line. Multiplying two averages and taking traces leaves only matching v, so

    tr(P(L,s) P(M,t)) = (1/N) Σ_{v in L∩M} (−1)^(s(v)+t(v))
                      = 2^(−k) if signs agree, 0 otherwise,

where k=n−dim(L∩M). A nonzero linear difference cancels in pairs. Thus for these lines orthogonality, a single opposite forced sign and guaranteed adaptive pair discrimination are equivalent. In the [distance formula](Signed.md), the surcharge of two occurs **exactly at orthogonality**. Positive squared overlap determines distance k. Zero overlap loses k. For n≥2, changing the sign on one shared basis charge and replacing any k of the other n−1 marks by swaps realizes every distance 2 through n+1 at zero overlap. This is the usual projector calculation specialized to the signed law. It asserts no hardware realization.

## What does one predecessor fibre cost?

Fix a destination Y=(L,s) and a known legal letter (c,s(c)) with c nonzero in L. Ask about the source **before** the move. By [the hyperplane proof](Signed.md), it is Y itself or one of two sign choices over each H=ker h, h(c)=1. There are 1+2ⁿ sources. The question below compares four different permitted forms of access to those sources. After the move alone all are identical.

| Access to the precursor | Exact worst-case cost for full identification |
|---|---|
| Unrestricted binary supplement given the destination and letter | n+1 bits |
| Fixed list of individual pre-move question statuses (0,1,free) | 2^(n−1) statuses |
| Adaptive lookups of those same unchanging statuses | n statuses, two batches suffice |
| Actual question replies on one evolving precursor | Impossible for the full fibre |

The first line counts labels, with no restriction on how to acquire them. The middle lines use the individual status columns of the same kind as `51-Futures.obl`. They do not permit arbitrary combined predicates as single lookups.

**Fixed.** A charge inside L never distinguishes the two signs over one H. A charge v outside L forced on an alternative support determines H uniquely as the kernel on L of B(v,·), since the kernel contains H and L is its own orthogonal complement. Thus an external probe can separate at most one such pair. Conversely choose one v from each alternative support outside L. It is free everywhere else and gives opposite forced signs on its pair. All free identifies Y.

**Adaptive.** Complete c to a basis of L. Read the statuses on the n−1 other basis elements. Free reports h=1 and forced reports h=0 on an alternative. The all-forced record is also compatible with Y. One external probe for the resulting candidate hyperplane resolves the remaining pair and Y. For sharpness, follow the branch giving Y's statuses. After b interior queries the functionals with h(c)=1 vanishing on all those queries might be empty if c is in their span. In particular **asking c first** eliminates all alternatives on this branch. A lower bound must allow a different adversarial branch.

Instead count alternatives only. At each interior query retain a largest class of surviving hyperplanes, keeping both sign choices for each. At an exterior query take free to lose at most one hyperplane while at least two remain. From m≥2 pairs either move leaves at least m/2 intact. After n−1 probes at least one intact pair survives, so one more query is necessary. This also handles n=1 with no preliminary probes.

**Execution.** Y agrees with every alternative on the intersection. Even two alternatives belonging to distinct hyperplanes agree wherever both are forced, since any shared external charge would determine the same H. Thus the only certainly distinguishable pairs are the two signs within one alternative support. The largest perfectly discriminable subset has size two. This obstruction already holds before erasure.

For n=2 the [native experiment](Fibre.obl) uses one external probe for each of the two hyperplanes. For n=3 the independent search finds four fixed versus three adaptive. The formulas above are general written proofs. The pair criterion is also machine checked.
