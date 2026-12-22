# The six surviving domains on which a correct exchange can lose phase undetectably

The seven-site parity obstruction and the nine-site repair in [the independent calculation](sixcheck.md) concern a deterministic label action. They leave open a different question. **Given that the delivered labels are exactly right, which comparisons certify that coherence between the survivors has also arrived?** The following result assumes the indicated Hilbert space and tests. No coherent lift of a classical word is implicit.

## One common device and the exact test

Use [the six occurrences](origin.md) with a named balanced split. Let V be the even subsets modulo complement. Every nonzero label has a unique representative pair. Call the nine mixed pairs U, and the remaining six fermionic in this finite quadratic chart. A survivor set R is any intersection of conditions B(x,r)=1 with r in U, including the unrestricted case. Let g be a prescribed injection on R.

Supply a fixed quantum channel on the span of the labels in R, with fresh, identically prepared apparatus on trials, delivering precisely the pure output |g(x)⟩ for each basis input. In an isometric dilation the pure-output assumption forces

    |x⟩ ↦ |g(x)⟩ ⊗ e_x,     ‖e_x‖ = 1.

Indeed every component orthogonal to the required output has zero squared norm. Trace out the environment. Each matrix unit |x⟩⟨y| acquires the factor ⟨e_y,e_x⟩. This includes a label-dependent phase, leakage to a path record, and combinations of both. It covers the selected subspace under a deterministic channel. An input-dependent success probability for a postselected operation would require an additional test.

A test on x,y prepares their normalized plus superposition and reads the probability of the corresponding plus superposition of the outputs, using the same calibrated phase convention. This probability is (1+Re⟨e_y,e_x⟩)/2. It is one exactly when e_x=e_y. For a signed target include its known phases in the output projector. Merely reading squared absolute visibility would lose the sign.

Hence a tested graph certifies the prescribed channel exactly iff connected, for nonempty R. On a disconnected graph flip the sign on one component or write the component into a private orthogonal record. Every tested edge still passes. With c components the exact minimum repair is c−1 unrestricted intercomponent pair tests. Even adaptively the all-pass path needs connectivity. An individual-edge menu needs |R|−1 total tests when connected. A test here means an exact probability, with no claim of certainty from one finite sample.

On V an entire direction setting r supplies the tests x,x+r at all eight pairs. A panel works iff its directions span V, since components are cosets. Thus the very same **81** bases of four mixed directions from [the charge proof](origin.md) certify this coherent target with complete settings. For individual tests, a depth-two tree uses the nine edges from zero and one extension to each of the six same-side labels via their decomposition into two mixed labels sharing an opposite occurrence. Its fifteen edges attain the lower bound. If each probability is at least 1−ε, each edge gives distance ≤2√ε between environment vectors. Every vector is within 4√ε of e₀. Orthogonality of the g(x) bounds the operator-norm distance to the ideal isometry with environment e₀ by the same quantity, also after adjoining an arbitrary reference system. Output trace distance (half trace norm) is therefore at most min(1,4√ε) for every input, by pure-state trace distance and contraction under tracing out.

## What the fusion filter changes

Allow only mixed directions and require both inputs to survive. For a nonempty R, let D=R+R, its translation space. The usable directions are D∩U. The number of components is |D| divided by the size of their span. Direct enumeration gives the following full result.

| Survivors | Mixed directions inside D | Components | Domains |
|---:|---:|---:|---:|
| 1 | 0 | 1 | 15 |
| 2 | 1 | 1 | 45 |
| 2 | 0 | 2 | 6 |
| 4 | 3 | 1 | 18 |
| 4 | 2 | 1 | 18 |
| 8 | 5 | 1 | 9 |
| 16 | 9 | 1 | 1 |

Together with the empty domain this accounts for 113. Reproducible enumeration in the four-bit chart of the preceding study follows. The search adds one constraint at a time and terminates at closure, thus contains every intersection and only intersections.

```python
from collections import Counter
def q(x): return (((x>>3)&(x>>1)) ^ ((x>>2)&x)) & 1
def B(x,y): return q(x)^q(y)^q(x^y)
U={x for x in range(1,16) if q(x)==0}
R=[set(range(16))]
for A in R:
    for r in U:
        C={x for x in A if B(x,r)}
        if C not in R: R.append(C)
table=Counter()
for A in R:
    if not A: continue
    D={x^y for x in A for y in A}
    L={0}
    for u in D&U: L |= {x^u for x in L}
    table[len(A),len(D&U),len(D)//len(L)] += 1
print(table)
```

**Identify the six by hand.** Pick i in either triple, with j,k its two partners. Impose the three mixed tests from i to the other triple. In a representative with bit i equal to one, the opposite triple must be zero, and exactly one of j,k is one by even parity. Hence R={ij,ik}. The sole difference jk is fermionic. These six distinct domains exhaust the exceptional row. On each, any prescribed odd within-split permutation can be matched on those two labels by an even permutation, by composing on the input with a transposition of two opposite-triple occurrences, which fixes both survivors. Yet the correct unsigned action and the same action with one surviving sign reversed agree on every permitted in-domain test. **One** direct same-side pair comparison is necessary and sufficient in the expanded pair menu. Alternatively, if this very channel has a calibrated extension to a common input z, two mixed comparisons through z suffice and are necessary in that expanded mixed menu. Take z=ia for any opposite a, so the differences are ja and ka. Such z fails the original filter. A new device that works only on a separate preparation cannot certify this one's phase.

This exposes a sharp difference between restricting a wiring to its surviving inputs and certifying it there. The restriction can remove a permutation obstruction while simultaneously removing the only accessible route to ruling out private leakage.

## Where the question came from

* [PHASE](codex://threads/01a26738-42df-77d1-a7a3-7a5bf5beb57b), source segment 348 in [the ledger](../source/segments.json), lines 132–2344, starts with a failure of random discard as an optimum and develops collective compression, the cost of charged flags and growing-order laws. Lines 2574–5458 move through reservoir shells, mobile particles and the three-mode mixed-state problem. Lines 5759–9938 record the progression from a local coherence penalty to failed stationarity surrogates and a pivot away from weighted traces. Line 11931 and [the pressure proof, lines 3–19 and 39–43](../../lowrank-three-reduction/nine-flags/pressure.md#L3) give the clearest concrete separator. Both parity spectra are (246,244,6,4)/1000, all squared overlaps are 1/4, yet phases 1 and i give optimized pressure margins near 0.25994 and 0.20356. On that circle one minor modulus squared recovers the margin because conjugation preserves it. This is a dual margin, with both endpoints on the same side of the occupation bound.
* Lines 12669–24776 progressively restrict spectral and stationary alternatives, including a false global curvature hypothesis at 19406 and interrupted work at 23685. Lines 25275, 25768, 26211 distinguish continuation rank, strict curvature at a minimum-rank maximizing state and hidden-rank reduction. [Transverse proof, lines 50–77](../../lowrank-three-reduction/transverse-weave/proof.md#L50) gives a second exact failure of a restricted observation family. A determinant vanishes on every pure ray but survives at a rank-two center. Those abstract quadratics need not be physical Majorana examples. The later entropy-difference objective differs from the earlier reservoir-minus-joint one.
* [MODES](codex://threads/01a283f2-a1be-76d0-b6ee-441f88046835), segment 676 lines 1263–5026, moves from the even norm endpoint to a cubic bound, failed stationary inequalities, and sorted product domination through four modes. Lines 6142–23449 move from projections to signed fourth moments and dyadic inequalities through eight modes. Lines 24756–33539 continue into nine modes, with interruptions at 32959 and 33284 before corrected chirality. Continuation 1369 lines 105, 1038, 1880 distinguish the rank-sixteen bound, its conditional rigidity and testing the actual operator family. [Updated review, lines 60–81](../../fourth-moment-all-n/overlap-01a283f2/README.md#L60) separates the failed entropy multipliers from the projection proof and identifies the duplicate dual rows. The score 64 is a trace score.
* [Seed proof, lines 7–20 and 49–53](../../fourth-moment-all-n/overlap-01a283f2/Seed.md#L49) flips the sign of one high-occupation transition in both directions. Short vacuum words and the compression Gram agree while an accessible anticommutator defect has squared norm four. This is a predecessor for testing a matched coherent return at a reachable location. Its ten odd involutions and prefix tests differ from our label-channel menu. [Return witness](../../return-witness-3e80/Proof.md) separately prices coherent control over words and the ability to receive a later challenge. None of those preparations follows from the unsigned Bq permutations.

Coverage on this pass consists of decoding and digest-checking all 932 user and assistant records at the shared snapshot, reading all final-answer openings, selected extended passages and the indicated proof sections. It excludes a word-by-word rereading of the full 875,698 characters, independent checks of the inherited spectral certificates, and any engine execution. I directly enumerated the survivor table and exceptional labels. The channel result above is a written derivation.
