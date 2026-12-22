# Which readings can become inputs?

[Rotate the five-site example](boundary.html) · [Lean](Boundary.lean) · [Census](test_boundary.py) · [Results](boundary.log)

## Cross-session decision, December 17

The local history inventory reconciled 672 rollout segments with 664 indexed session IDs. The screen included 331 compressed and 30 archived segments, continuation files and agent work. The topic search matched 118 segments. I checked the latest available summaries for the 42 indexed sessions updated since December 13 at 20:40 UTC and sampled three turns from the 28 most recent other app threads. This screens for related work and leaves most proofs unaudited. The live v7 checkout was read only.

* [Realization and identity](../origin-survival/Identity.md) distinguishes identity under possible comparisons from identity under realized comparisons. Empty realization cannot preserve a nontrivial identity quotient. This gives a conditional consistency test. It does not select one nonempty realization. [Circular support](../origin-survival/Circular.md) still admits the empty solution.
* [Pair dependence](../continuation-readout/dependence/README.md) and [the completion bridge](../Otherness-Actuality/SessionBridge/README.md) specify what makes a distinction available as a comparison. They do not specify which local equation must be run. [Positional substitution](../anonymous-continuation/relational-substitution/README.md) separates a shared position from a continuing participant.
* [Reciprocity](../SignArrow-3e80/Reciprocity/Proof.md) gives mutual references under stated hypotheses. [Acquisition precision](../exchange-visibility/Precision.md) separates finite sites from finite effective capacity. The bit counts below require binary variables.
* [Our externality result](externality.md) preserves complete feasible sets under clamps of original sites. It leaves the mechanism and physical selection unresolved. [Our return test](return.md) assumes an operational boundary where a connection can be opened. Those are different observation models.

The zero vector in a homogeneous equation system, an empty realized relation on a carrier, and a silent comparison row are three different objects. Every homogeneous comparison system admits zero. If the solution space has dimension d, excluding zero leaves 2^d−1 candidates, unique only for d=1. A nonlinear support equation or a demand for distinguishable participants cannot be substituted silently.

## The Boundary Exchange Theorem

Let n binary sites obey one homogeneous comparison equation per site, with equations indexed by their outputs. Write Mx=0, K=ker M and d=dim K. A set P of d sites is a reading basis if observing it identifies every feasible state. Then every assignment to P occurs once by counting. Fixing P instead deletes its equations and imposes their chosen values. Let J be the remaining sites.

**For every assigned value of a reading basis P, the number of completions after fixing it is exactly 2^δ, where**

    δ = rank M − rank M[J,:] = nullity M[J,J].

Indeed deleting equations leaves the larger space L=ker M[J,:]. Projection onto P stays surjective since K is contained in L. Every fibre on L has dimension dim L−d, giving the first formula. Differences at fixed P vanish on P, so the remaining variables are precisely the kernel of the square principal block M[J,J]. This gives the second formula. Equivalently P is safe to fix exactly when the omitted equations are consequences of the retained ones. This last equivalence holds even for arbitrary deterministic constraints if passive projection onto the chosen ports is bijective, as checked in Lean.

Apply **Obelisk.recovery_iff_constant_on_fibres** with worlds L, reading the values of P and target the complete state. Whenever δ>0 the readings collide. On the augmented reading, the same theorem requires and suffices that extra labels distinguish all members of every fibre. Exactly δ additional bits recover the state. Choose δ coordinate rows independent on the difference kernel. Reading these bits does not change the equations. Fixing them would define a new experiment.

A second description gives the next classification problem. A reading basis allows control exactly when it is also a reading basis for ker Mᵀ. Indeed the latter space has dimension d. A nonzero element of it vanishing on P is precisely a dependence among the n−d retained equations. Thus the test compares two spaces, feasible states and dependencies among the producing equations.

## The Five Site Theorem

Both systems have A=B⊕C, B=A⊕C, D=C⊕E and E=C⊕D. In the left system C=A⊕B. In the right system C=D⊕E. Passively both satisfy exactly A⊕B⊕C=0 and C⊕D⊕E=0. All five coordinate profiles over these states are distinct and active.

Read A,B,D. They determine every state. Fix A,B,D. On the left C and E are unique. On the right C is free and E=C⊕D. In particular 00000 and 00101 agree on the fixed readout 000. **Obelisk.recovery_iff_constant_on_fibres** certifies the failure and that one extra reading C is necessary and sufficient. The additional reading distinguishes completions, not implementations.

This is the smallest such example with distinct active profiles and comparisons of two distinct other inputs. Three sites give only the single parity constraint, retained when any two are fixed. Four sites have at most two solution dimensions by the [closure size bound](externality.md), hence at most three distinct nonzero coordinate profiles. The census covers all 7,858 labeled networks of sizes three through five. For the 30 five-site networks with distinct active profiles, 60 of 240 reading bases lose one bit when fixed.

## The Odd Closure Theorem

At the minimum size n=ceil(3d/2) for d≥2 independent ports, **every reading basis controls for even d. For odd d at least one reading basis fails in every minimum construction.**

Select a basis of n−d equation rows. Each has weight three and together they cover every column. For even d their supports are disjoint triples. No sum of two or more has weight three. Every actual equation must be its own triple's equation. Any reading basis uses two coordinates per triple and leaves one full constraint per triple.

For odd d≥3 the sum of the basis weights is n+1, so exactly two triples intersect in exactly one site and every other triple is disjoint. A sum using both overlapping rows has weight four, never three. Including any disjoint rows cannot reduce weight. Thus each actual equation is one of these basis triples. In the overlapping component the shared site must choose one of the two triples as its equation. Up to naming it is exactly the five-site example. Choose the two outer sites on the opposite triple and one outer site on the chosen triple. This reads all three local degrees of freedom but fixing the three sites loses one constraint. On all other triples read two sites. The resulting basis loses one bit globally. ∎

## The Three Bit Obstruction Theorem

No additional sites restore universal control for d=3 with all site profiles active and distinct. Each site is a nonzero linear functional on the three-dimensional state space, so there are at most seven sites. The lower bound gives at least five. Choose coordinates for the state space and order the sites by their distinct nonzero three-bit columns. For every subset of five through seven columns, the only permitted gate at i uses two columns whose sum equals column i. Enumerate all such choices, require constraint rank n−3, and test every independent triple by deleting its rows. This covers every implementation up to labeling and basis choice, with repetitions between equivalent coordinate descriptions.

| Sites | Valid descriptions | Reading bases each | Fewest failing bases |
|---:|---:|---:|---:|
| 5 | 42 | 8 | 2 |
| 6 | 448 | 16 | 6 |
| 7 | 2,166 | 28 | 7 |

This is a finite computational proof with [source](test_three_bits.py) and [output](three_bits.log). Run `python3 test_three_bits.py` to replay. It is not kernel checked.

## What to attack next

For general sizes classify when every passive reading basis remains a control basis. In particular find the minimum extra sites, if any suffice, for d=5 beyond the odd bound when distinct active profiles and control for every reading basis are both demanded. A companion question is how to infer the equation-dependency space from restricted interventions. This is about simultaneous feasible states, with no implied convergence, unique dynamical attractor or physical choice of an initial state.

Run `sh verify.sh` and `python3 test_boundary.py`. Lean checks the general set-theoretic criterion and the two five-site models including the repair. The linear rank formulas and parity classification are handwritten. No literature priority claim is intended.
