# 01 · Observable memory under conditioning and reuse

[Interactive study](visual/index.html) · [Rust](src/lib.rs) · [Lean](lean/Memory.lean) · [Native program](native/Memory.obl) · [Replay](REPLAY.md)

**The result.** The minimum information in a checkpoint depends on the
permitted future questions and the quantity returned. There are two
different merging problems. A pair of hidden states can share a bin
when their unit responses agree. Two complete records can agree even
when those bin sums differ. Conditioning can remove this second freedom.

## 1. The smallest crossing example

![Filter, restore and reuse the same stop](visual/pipeline.svg)

Start with five zero sites and one uniformly labelled length j in
0 through 3. At site 2, prefixes from origins 0,1,2 return the parity
of j. Keep that response and repeat the use to restore the word.
Call the resulting records even and odd. A reads site 2 after a reuse
at origins 0,2. B reads it after a reuse at origin 1.

| Record | Stops | Total | A=1 | B=1 | A=1 then B=1 | A=1 then B=0 | Force B after A=1 |
|---|---|---:|---:|---:|---:|---:|---|
| Even | 0,2 | (2,2) | (1,1) | (1,1) | (1,1) | (0,0) | Is |
| Odd | 1,3 | (2,2) | (1,1) | (1,1) | (0,0) | (1,1) | Isnt |

Each entry is (count, mass). Undo A before B. The retained equation
survives the undo. Setting the weight of length 2 to zero removes its
mass but leaves the positive witness and its Force verdict intact.

These are the two diagonals of a square whose endpoints are the A and B
values. For a simple bipartite table with known margins, four possible
cells are the minimum for a hidden cycle. With fewer, peeling a leaf
fixes its only cell, and repetition fixes the table. A distinct, smaller
question is whether **any** hidden memory is necessary. Already two
unit records at lengths 0 and 1 restored to the same word give opposite
answers after a reuse at site 0.

## 2. The exact quotient of a whole record

Fix a protocol L consisting of legal pairs (finite plan, terminal test).
A plan is a sequence of supplied weighted menus, including deterministic
uses and filters. A terminal test has a condition C and a question Q.
The two sides are C ∧ Q and C ∧ ¬Q. In particular the negative side
never includes a history that failed the condition.

For output convention O define

    t ≡[L,O] u    iff    O(t after p, r) = O(u after p, r) for all (p,r) in L.

After a permitted step s the legal suffixes are those (p,r) for which
(s followed by p,r) was legal. This relation is adequate for immediate
tests and stable under a step to its suffix language. Conversely any
relation with those properties preserves every permitted answer by
induction on plan length. This is the **coarsest stable adequate quotient**.
It also covers adaptive inquiry when the next permitted inquiry depends
only on the answers already received. Equal transcripts give the same next
decision. Private information controlling a transition must instead be
included in the underlying state and its legal transition.

[Memory.lean](lean/Memory.lean) proves these claims for legal plans, the
induced reads and transitions on equivalence classes, and the finite
signature test. For an explicit menu [Book](src/menu.rs) stores answers
keyed by plan, question and requested observable. It never stores hidden
histories. Each resume consumes one legal step and keeps only matching
suffixes. A new question outside the menu is rejected. At fixed contract
and fixed menu, equality of these objects is precisely agreement on that
menu. This finite implementation precomputes answers. It does not infer
all legal operations from a few examples.

## 3. Merging individual hidden states

For each observed side e, start with coefficient 1 on the event and 0
elsewhere. Work backwards through the declared plan. At each key, sum
the responses of all outgoing occurrences for count. For mass, multiply
each by the supplied edge weight before adding it. Write these unit
responses as cₑ(k) and wₑ(k). Reuse has weight one. A failed filter
contributes no occurrence. For a supplied record with counts nₖ and
masses mₖ the exact answer is

    Countₑ = Σ nₖ cₑ(k)                 Massₑ = Σ mₖ wₑ(k).

| Output | Sufficient statistic in one class | Unit responses that must agree in that class |
|---|---|---|
| Count | sum of counts | cₑ |
| Mass | sum of masses | wₑ |
| Parity | XOR of count parities | cₑ mod 2 |
| Support | OR of positive counts | cₑ > 0 |
| Force | support on both conditioned sides | cₑ > 0 on both sides |

The criterion in the last column is necessary and sufficient **for every
supplied input table**, over all permitted experiments and observed sides.
For necessity compare singleton records of unit count and mass at two
keys in the same proposed class. Their summaries agree. If any observed
unit response differs the merge loses an answer. For sufficiency group
the sums above, using mod-two arithmetic or OR of nonempty contributions
on the appropriate track. These are `read_response`, `factors_iff` and
`unit_key_iff`. The joint requirement for all five quantities is just
the pair of exact count and mass responses.

If each class has a legal indicator response at the requested precision,
then the aggregate summary is itself recoverable. This gives equality
with the whole-record quotient by `joint_iff`. Isolation is sufficient,
not required. Linear combinations of nested tails also recover bins.
Without recovery, different aggregates can have identical answers. In
section 1, A and B together distinguish every singleton, even when only
the two separate queries are permitted. Yet the two aggregate records
agree on those queries.

## 4. Distinguishing the outputs

Count determines parity, support and, given both sides, Force. The support
pair (yes,no) gives Is, Isnt, Both and Neither at (1,0), (0,1), (1,1)
and (0,0). Thus two-sided support and Force have the same quotient.
Positive-side support alone need not determine Force. With a fixed
positive witness, adding a zero-weight negative witness changes Is to Both.

* Counts 1 and 3 agree in parity and support. Counts 0 and 2 agree in
  parity but disagree in support. Counts 1 and 2 agree in support but
  disagree in parity.
* A unit witness with mass zero and an empty bin have the same mass.
  A unit witness of mass one and one of mass zero have the same count.
  With arbitrary weights neither exact track determines the other.
* A normalized share is undefined at zero total mass. Equality of defined
  shares is weaker than equality of both masses.

The [native test](native/README.md) uses two lengths for each response
pair. Three weight tables and four prior filters give 12 starting inputs.
The following numbers count equivalence classes of those inputs.
The first menu asks A and B separately. The second also permits keeping
either A result, undoing A and asking A or B.

| Returned answers | Separate | Including conditioning |
|---|---:|---:|
| Count | 3 | 4 |
| Mass | 6 | 7 |
| Parity | 1 | 1 |
| Two-sided support | 2 | 4 |
| Force | 2 | 4 |
| Count and mass | 8 | 10 |

All admitted length classes here have two witnesses, hence the single
parity class. [Rust](examples/native.rs) checks the six pairs of
class counts. The interactive table recomputes the partitions from the
72 concrete output rows. The finite results make no assertion about
the number of classes for other menus.

## 5. Which missing information matters?

![A hidden square and its repaired split](visual/support.svg)

Use the other session's [split graph at d412c188](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d412c188ebbf05616f29aebd6e2b5ac403a3c130/new/hidden-return/CYCLES.md).
It assumes an admissible table on past a and last stop k, known margins,
and an explicitly supplied feedback code c(a). Split each stop by the
**joint** code value. This describes a controller with access to a.
The ordinary last-stop receiver cannot recover a discarded past register.
For section 1 use the graph of the two responses instead, because those
are the actual margins known in that question.

Let Z collect the signed fundamental cycles left after the split and
let F contain the future response rows from section 3 for one exact
coefficient. Then

    all requested totals are determined    iff    F Z = 0
    missing real linear dimensions               rank(F Z).

The first equality tests the alternating sum of each target on every
cycle. A target adding one value at each endpoint of an edge is already
known from the margins. A target asking for one corner of the square
changes along its cycle. A forest guarantees every target. Some requested
totals are already fixed on graphs with cycles.

The dimension claim assumes all nonnegative real tables fitting the
measurements with an interior point on the supported edges. The same
dimension counts additional unrestricted scalar measurements. Under a
restricted menu R of measurements require ker(RZ) ⊆ ker(FZ). If joint
labels are available, refine the split and test the remaining cycles.
This makes the cost of a label different from the number of scalars.
When count and mass vary on different supports, apply the relevant
criterion separately. [Target-specific proof, including stability](graph/OBSERVABLE.md).

**Integer refinement.** [Integer observations](INTEGER.md) proves that
the alternating-sum criterion survives arbitrary fixed integer margins
when every feasible integer table is admitted. For parity test evenness
of those sums. A cycle need not be one feasible table difference. It is
a difference of sums of equally many feasible tables. That is the step
that allows the integer and parity results. To test support, check
feasibility with all contributing edges removed, and separately check
whether a positive response is possible. The finite census found nine
3×3 mask-cycle pairs where a single difference cannot realize the cycle.
See [the data](graph/integer.json) and [the Lean lifting lemma](lean/Integer.lean).

## 6. Recovery costs and adaptation

For four past values and two stops write xₐ for the mass at stop one.
The row sums fix stop zero. At known margins, a linear answer is governed
by its stop-one minus stop-zero contrast as a function of a. For a list
of targets group equal vectors of contrasts. The number of groups is
the least joint alphabet. On any two pasts of different contrasts a
within-class exchange would evade recovery. Conversely each grouped sum
computes all its contributions. The affine dimension of the contrast
vectors gives the scalar cost.

| Requested mass | Linear scalars | Joint labels | Separate binary settings | Threshold settings |
|---|---:|---:|---:|---:|
| x₀ | 1 | 2 | 1 | 1 |
| Σ a xₐ | 1 | 4 | 2 | 3 |
| Both bit marginals | 2 | 4 | 2 | 3 |
| All cells | 3 | 4 | 3 | 3 |

The table assumes complete 4×2 support with positive interior. The
weighted target is a supplied linear question. These counts do not
grant the ordinary receiver new private gates. With the same fixed menu,
adaptivity cannot improve worst-case exact recovery on that real family.
Follow the path at an interior table. A small invisible perturbation
would have reproduced every earlier answer and therefore the same choices.
The stack used on this one path must already suffice on the entire family.

Under a different promise, exactly one of four pasts has stop one,
and each past has one witness. Three thresholds are necessary if fixed
in advance, while **two adaptive thresholds suffice**. Ask the middle
cut, then the appropriate outer cut. This is an interrogation of exact
records, with no hidden history selected. [Five reduced trees and
36,608 event/menu checks](graph/records.json).

## 7. When the explicit receiver stays small

In [Memory](src/lib.rs) the current projected word is part of each key.
For a choice of length j, each use u and declared absolute site x
contribute one bit

    effect[j,u,x] = XOR over origins l in u of [l ≤ x < l+j].

Two lengths can share a response vector even if separated by other
lengths on the line. On a full checkpoint the visible word is fixed.
A reuse adds its response by XOR. A keep deletes incompatible rows.
Another identical use undoes the visible change without restoring a
deleted row. A fresh draw replaces the remembered length and carries
both current totals forward. Grouping by current bits and response vector
is therefore stable. Every such class can be isolated when keep is
available on all declared sites and each use can be repeated. Test the
current bits and each response, undoing every use. This proves necessity
for the jointly accessible contract. A narrower contract can merge
classes again via `narrow`. Finite menus with fewer compositions can
use `Book` instead.

Let b be the number of visible sites, u the number of uses, s the number
of origin occurrences and N the explicit menu length. Each effect entry
can change only when a threshold is crossed. There are at most bs such
thresholds. For g distinct effects and R occupied rows,

    g ≤ min(N, 1 + bs, 2^(bu))
    R ≤ g at a complete word
    R ≤ 2^b g during an arbitrary continuation.

Each key holds b(1+u) bits conceptually, with vector and container
overhead in Rust. A step reusing one mask needs b XORs per row plus a
sort, with O(R log(R+1)) key comparisons. A keep or ask scans rows.
A fresh draw handles at most NR contributions, builds N effect vectors
and inserts into a sorted map. With explicit inputs and coefficient
width B, arithmetic is polynomial in B. A draw of N choices, maximum
weight W, increases the bit bound by at most ceil(log₂ N) plus
ceil(log₂ max(1,W)) for nonzero incoming totals. Weight zero needs
no logarithm. Saved integers therefore have polynomial bit length in
the explicit program and supplied tables.

For constant or logarithmic b these bounds give polynomial work and
storage after a supplied checkpoint. A bounded number h of fresh draws
between known complete words also suffices with wide observations.
At most g initial keys branch into at most g N^h different keys.
An explicit finite question list costs the sum of its simulation costs,
plus the stored plans and answers. A finite protocol by itself does
not guarantee polynomially many residuals. Constructing the original
checkpoint must be charged separately, using the prior
[population sweep assumptions](../blueprint-width/README.md).

## 8. Measured scale and the failure case

![Stored bins](visual/states.svg)
![Coefficient bits](visual/bits.svg)
![Continuation time](visual/runtime.svg)

There are 64 independent uniform draws, each fully restored. For N
available stops, A tests the middle half and B the upper half. There
are N^64 histories. Each joint cell contains N^64 / 4. The old record
stores N pairs of coefficients N^63. The reduced record stores four.
The following are [measured sizes and times](evidence/scaling.csv).

| N | Saved bins, old → new | Sum of coefficient bit lengths | Saved JSON bytes | Median continuation ns |
|---:|---:|---:|---:|---:|
| 4 | 4 → 4 | 1,016 → 1,016 | 304 → 521 | 7,643 → 793 |
| 64 | 64 → 4 | 48,512 → 3,064 | 4,499 → 656 | 21,620 → 822 |
| 4,096 | 4,096 → 4 | 6,201,344 → 6,136 | 467,094 → 859 | 2,386,042 → 4,453 |

At N=4,096 the shared checkpoint build took 227,766,257 ns, and the
conversion cost another 18,535,406 ns. The local median saving repays
that extra cost after approximately eight uses. This estimate assumes
those timings recur. It does not include the common setup twice. The
old sweep peaked at **three working states** for the positive query at
every size. The gain is in stored bins and repeated processing of the
record. Bit sums exclude metadata. JSON encodes 32-bit limbs with many
short zero entries. Serialized bytes are a separate measurement.

![The explicit representation loses on independent sites](visual/limit.svg)

Give each of b sites its own independent binary stop with weights 1 and
0. Every one of the 2^b words is reachable and a full reading can
separate each word. The explicit map keeps them all. At b=10 it uses
743,563 serialized bytes. Wide stores independent factors in 813 bytes
and peaks at two working states on each full-word question. All 2,046
queries across b=1 through 10 matched, including the 1,023 words of
mass zero at b=10. [Data](evidence/limit.csv). This witnesses a limit
of the layout. The input can still be stored compactly.

## 9. Evidence boundary

The [verification log](evidence/verification.log) covers the original
equations, reloads, repeated and overlapping uses, conditions, fresh
draws, the graph examples, both Lean developments, concrete native
judgments and the explorer. The graph decomposition and complexity
estimates are written arguments. Lean proves the general protocol and
merge laws and the algebraic lifting step. The Rust adapter and emitted
circuits are tested implementations. The archived core stand-in and
single import adjustment are described in [REPLAY.md](REPLAY.md).
Nothing here decides which permitted action is taken.
