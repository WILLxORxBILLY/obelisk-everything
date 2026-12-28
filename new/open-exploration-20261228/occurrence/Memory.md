# Can a continuing expression count its own acts?

[Reachability theorem](Majority.md) · [native cases](Cases.obl) · [finite verification](verify.py)

Here the population at birth has one copy of each vector in a binary nondegenerate alternating space V of size N ≥ 4. This specialization includes Enacted.one_pair and two_pairs. Use the **entire** strict majority display as the view in sources/spec/F21 and F22. A suffix uses legal pairs from the archived rule. The permanent starting population allows the same suffix from every history. The claims below are written proofs.

For each nonzero x let n(x) count acts producing x. Let S be the support of n, the set of products ever made. Three readings have different powers.

| Reading | Exactly what it distinguishes |
|---|---|
| Present yes answers | Whether the vote margin m(y) is positive for each nonzero y |
| Which whole displays remain possible | S |
| What each particular continuation will display | All counts n(x) |

The second row is [proved in Lean](Majority.lean). The first two rows are incomparable. With one pair, [1] and [1,1] agree on both yet adding 2 separates them at probe 2. Products [1,2] and [1,1,2] agree on support but differ at probe 2. Conversely, [1] and [1,1,1,2] both say yes exactly at 2 and 3, with different supports.

## The third row and an exact horizon

The interchange of sums in the reachability proof gives, for x nonzero,

    sum over y with B(x,y)=1 of m(y) = (N/2) n(x).
    sum over y nonzero of m(y) = number of acts.

The second identity follows because each product has N/2 positive votes against N/2 − 1 negative votes on that domain. No birth terms enter either sum. At each y ≠ 0 one can shift its margin by any integer j using |j| acts. Repeat a product other to y for a positive shift or y itself for a negative one. Thus for two margins a < b the shortest suffix distinguishing this probe has length the distance from 0 to the integer interval [1−b,−a]. Each act changes the margin by one, which proves optimality. Minimize over differing probes.

Consequently identical responses to all suffixes mean identical margins and hence identical counts. Conversely the counts determine the entire population up to order and future updates add counts. **The space of F22 states here is exactly the set of nonnegative integer lists indexed by nonzero products.** All lists are realizable. Every positive act advances a clock by one, including acts invisible on the current display. A state can encode the exact number of past acts and still supply no reason for a next act. Order and the choice of producing pair are lost.

For histories with at most H positive acts, H ≥ 1, **H−1 further acts suffice and are sometimes necessary** for a distinguishing experiment. Within [−H,H], only −H and −H+1 remain indistinguishable by shifts of size at most H−1. A discrepancy there requires histories of lengths H and H−1 by magnitude and parity. All probes then differ by parity, so failure to distinguish would require *every* margin of the longer history to be −H, impossible by the sum identity. For sharpness compare H and H−1 copies of the same product. Each positive coordinate needs H−1 negative shifts, each negative coordinate needs H positive ones. This is a bound on a witness for a specified pair of states.

**Price of a singleton.** If only a says yes, every product is other to a by reachability. For x nonzero silent to a, n(x)=0. All terms on the left of the first identity for x are nonpositive, hence vanish. Every y distinct from zero and a occurs in one such sum by tell. Thus all margins away from a vanish on nonzero probes. The counts are exactly k copies of every x other to a and zero elsewhere, k ≥ 1. Conversely those batches work. The first such display costs N/2 acts and the only possible lengths are its positive multiples.

## The cost of preserving all options

Suppose S is **known**, nonempty, with counts unknown and unbounded. This information is supplied for the question, with no assumption that the display gives it. Require every currently attainable whole display to stay attainable. By reachability the only permitted additions are repeats from S. Does observing the display while doing so recover all the old counts?

**The answer is yes exactly when S is not a translate of a linear subspace** (an affine flat). If S is such a translate, two positive count lists on S are indistinguishable under every preserving suffix iff they differ by the same integer at every member of S. Permitting just one act producing any new nonzero z outside S always restores exact recovery, after which repeats suffice. The display of all nonzero probes silent to z is one option necessarily sacrificed by that act. The cost here counts new product types, not total acts or number of displays lost.

**Proof.** Call a probe mixed if its votes on S include both signs. A constant probe can never change its answer under repeats, whichever positive counts one starts with. At a mixed probe any shift is available. Equality under preserving futures therefore means equality of initial margins on exactly the mixed probes, with no further constraint from the constant probes.

Extend the difference f of two count lists by zero off S. The mixed constraints say

    sum over x of f(x) (−1)^B(x,y) = 0  for every mixed y.

Fix s in S and put D = span of all x+s for x in S. The constant probes are exactly the vectors perpendicular to D, including zero. Thus only characters constant along D can occur in the expansion of f. For completeness the characters form an orthogonal basis since for two different indices translation by a vector distinguishing them negates their inner product sum. Each character has squared norm N. It follows that f is constant on every translate of D. Its support lies in S contained in s+D. If S misses even one point there, f vanishes. If S fills s+D, exactly the constant differences survive. Both directions follow since a mixed character sums to zero on a full translate. In the latter case add a known z outside S. The old difference vanishes at z, so it cannot be a nonzero constant on the enlarged translate. Such z exists since a proper affine flat has at most N/2 points and zero is excluded. ∎

**One evolving population suffices.** There is no need to reset for the mixed-probe tests. Visit mixed probes successively. If a probe currently says yes, repeatedly add a negative voter until the answer changes. The margin at that instant is zero. Starting from no, use positive voters until it becomes one. Subtract the net known shifts from *all* acts since the start of the test to recover the original margin for this probe. Each crossing takes finite time. Solve the linear equations above, subtracting any known extra product. This is a conditional experimental protocol using complete displays after each act. It does not assert autonomous testing or access to stored transcripts inside the original system.

## Checks

Run `python3 -B verify.py` here, Python 3.12.14, exit 0. Tests use Enacted.B1 and the direct sum of two copies, via bit comparisons. All 56 and 15,504 histograms through five acts respectively passed the inverse identities, detector, singleton and bounded horizon tests. For N=4 direct continuation enumeration through length t+6 checks all targets from each length-t histogram (the fill proof gives that bound). Exact integer elimination checked the mixed row rank on all 7 and 32,767 nonempty supports. The exceptional counts were 6 and 240. All 9 and 2,835 possible single extensions of the exceptions gave full column rank on the old unknowns.

The script regenerates all ten numeric columns of [Cases.obl](Cases.obl) for comparison. [cases.py](cases.py) using the build described in [README](README.md) accepted eight judgments here and rejected each reversed individually. The first collision of the current answers for the continuation test is rows 1 and 2. These are force tests of supplied finite tables. The general proofs are independent of the evaluator.
