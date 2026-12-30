# Which details of a retained stop are observable?

Assume a **known complete visible word** and an already supplied table of
last lengths 0 through L. Each bin carries an exact pair (count, mass).
The total is available. A reuse charges no new weight. All observations
below start from the same checkpoint unless they explicitly retain a prior
test. We ask which tables can be distinguished, independently of the work
needed to obtain the table. No operation selects a hidden history.

## A single reuse at origin zero

A probe compares site x with its known value after reusing the last stop j.
The two values differ precisely for j > x. Write T(k) for the sum of bin
pairs from k onwards. The disagreement returns T(x+1), even when the old
bit was one. T(0) is the total and T(L+1) is zero.

Take the ordered distinct cuts 0, the available x+1, and L+1. Between
consecutive cuts a and b, retain the pair T(a) − T(b). This is the sum
over exactly a ≤ j < b. It is recoverable from the answers. Conversely,
adding these block sums from any cut to the end gives that answer.
**Equality of the allowed answers is equivalent to equality of the block
sums.** This describes the information, without specifying a representation
or a byte lower bound.

* Every site available gives every bin. If no probe can see the old stop
  before it is replaced, just the total suffices under these assumptions.
* Missing site x hides the difference between unit records at x and x+1.
  To realize either record, draw at zero, keep the corresponding full
  prefix, then repeat the use to restore the all-zero word. Thus the
  ambiguity can occur on reachable checkpoints.
* A supported length with weight zero still counts. For the original
  [0000 row](../blueprint-width/evidence/readings.json) the four bins are
  (4,28), (2,0), (2,4), (2,36). Probes at sites 0 and 2 reveal exactly
  the three blocks (4,28), (4,4), (2,36). Site 1 can split the middle.

[Lean](lean/Probes.lean) proves this for finite natural columns, then for
count and mass together. See `count_mass_iff`, `missing_cut` and
`distinguish_iff`. [Rust](../blueprint-width/tests/probes.rs) verifies
all eight probe subsets on each of 16 previous checkpoints against a census
of 64 labelled triples, 37 of weight zero. It checks 320 block sums and
192 single-site probes in both directions. [Log](evidence/probes-rust.txt).

## Separate questions versus a sequence of questions

For other permitted uses, fix a list of probes and let p(j) be their
joint response vector at length j. The following criterion requires
two specific capabilities.

1. Each response vector can be tested as a conjunction on the same stop.
   One way is to apply a use, keep a bit, and undo the use by repeating it.
   The retained filter survives the undo.
2. No later operation sees the old stop except through this vector.
   In particular, any later reuse, weighting or filter must respect it.
   Even a newly available origin can violate this premise.

Then the pair sums per response vector are sufficient and recoverable.
A conjunction reads that vector's bin. Any continuation on the projected
record preserves equality by the existing substitution theorem. All the
original bins are recoverable for every table exactly when p distinguishes
every pair of lengths. Two lengths with identical vectors give indistinguishable
unit records. The criterion applies to an interface that actually permits
those joint tests. [Lean](lean/JointProbes.lean) proves the projection
identities, continuation result and equivalence. Compatibility of a proposed
operation with the projection is a separate premise, as in
[Joint.lean](../blueprint-dec21/lean/Joint.lean).

### A reachable counterexample for marginals alone

Take one uniform stop 0 through 3 on a five-site word. Apply it at origins
0,1,2. Site 2 reads the parity of the length. Keep either the even or odd
answer, then undo the use. Both visible words are 00000 with total (2,2).
Probe A reads site 2 after reusing at origins 0,2. Probe B reads the same
site after reusing at origin 1.

| j | Retained by | A | B |
|---:|---|---:|---:|
| 0 | even | 0 | 0 |
| 1 | odd | 1 | 0 |
| 2 | even | 1 | 1 |
| 3 | odd | 0 | 1 |

A alone and B alone each have (1,1) on **each side** in either record.
The four vectors distinguish the four lengths. Yet separate answers lose
their association. Keep A=1, undo A and apply B. B is now forced true
on the even record and forced false on the odd record. The same test on
the same visible word has opposite answers. The retained condition is
essential.

[Native source](native/Probes.obl) · [16 native judgments](evidence/probes.json)
· [Rust on saved and reloaded checkpoints](../blueprint-width/tests/joint_probes.rs)
· [Lean with prefix masks and conditioning](lean/JointProbes.lean).

The single-origin threshold case works with separate totals because all
its disagreement sets are nested. The crossing sets in this example lack
that property. Giving only separate responses does not license the
joint criterion. None of these tests adds a rule to the language.

## Native block arithmetic

[Blocks.obl](native/Blocks.obl) uses the same saved four-site data. Each
case supplies a measured tail pair at each end of a block. The circuit
subtracts each coordinate bit by bit. Two judgments check the absence of
a final borrow and agreement with the independent triple census. A third
checks that every zero-count block has mass zero. A fourth shows that the
zero-mass cases split between reachable and unreachable. Of 320 block
occurrences across all subsets, 76 have positive count and zero mass,
and 172 have zero count. The same interval may occur in several subsets.
[Generator](native/blocks.py) · [native log](evidence/blocks-native.txt).
