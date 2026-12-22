# A shared reading and a shared outcome

For every available probe p, ask whether it tells a and b apart. The set

    Δ(a,b) = {p | reading(a,p) differs from reading(b,p)}

is the same from either direction. No motion is required. A name for this profile need not exist. In the completed nondegenerate binary comparison space its unique representative is c=a+b, by bilinearity and separation of rows. See the [third reading](../Otherness-Foundations-2036/input/Plane/README.md). The static table does not require either participant to become c.

## A counterexample even when the pair changes

Take four names, with inequality as the only comparison. Replace any unordered pair of different names by the two names left over. This deterministic rule respects every permutation, changes the pair, is reversible, and gives two distinct results. There is no privileged participant. Even a change of the unordered pair does not force agreement from bare otherness.

## What the completed model changes

Start with a positive pair B(a,b)=1. Allow **two** active outputs, possibly equal. Forget their order but retain multiplicity. Suppose the unordered result depends deterministically on the unordered input and respects all comparison-preserving relabelings. There is no additional state, random choice or external axis. These are extra specifications. They allow the two outputs to disagree, and impose no law of motion on either one.

**The only possible results are**

    {a,b}    or    {a+b,a+b}.

Consequently, the following are equivalent on this input.

* The unordered pair changes.
* The single mutual comparison changes from 1 to 0.
* The two outputs agree.
* Both outputs represent exactly the probes distinguishing the inputs.

This uses no premise that silent charges generally coincide. Distinct silent pairs exist in larger spaces. Symmetry excludes them as outputs here. A swap remains possible if all that changes is which participant holds which charge.

### Proof

Every comparison symmetry preserving the input pair must preserve the output pair. Use the mathematical relabelings T_d(u)=u+B(u,d)d. These are involutions preserving B by cancellation of the two cross terms. They need never be executable.

The positive plane P spanned by a,b is nondegenerate. Write a candidate output u=v+w with v in P and w perpendicular to P. Explicitly v=B(u,b)a+B(u,a)b. If w is nonzero, there is a t perpendicular to P pairing positively with w. Take a distinguishing probe for w and subtract its plane component. Both T_t and T_(w+t) fix the two inputs. They send u respectively to v+w+t and v+t. Together with u these are three distinct charges, which cannot all fit into two outputs. So both outputs lie in P.

The active options are now a,b,c=a+b. The relabeling T_c interchanges a and b and fixes c. The only unordered pairs with repetitions invariant under this swap are {a,b} and {c,c}. Both rules are realized globally because comparison-preserving bijections respect addition by uniqueness of comparison rows. Positive pairs form one orbit by the [alignment argument](Persistence.md), so one observed change suffices for every positive pair under these hypotheses.

### What the result leaves open

Equal labels do not prove that two physical carriers have become one. Allowing a neutral output admits {0,c}. Allowing three active outputs admits {a,b,c}. A random choice between {a,c} and {b,c} with equal probabilities is symmetric in law and always changes the pair without agreement. These examples explain the output and determinism assumptions.

The [earlier simultaneous update](Absorption.md) gives the two branches exactly. Overwrite swaps the participants and exchange makes both labels c. If a positive pair must change as an unordered pair, the shared outcome follows. If their mutual positive comparison must instead persist, the unordered pair cannot change under this specification. That is different from transporting two targets by the same fixed controller.

### How much history survives?

For N elements including zero and a promised positive unordered input, c identifies exactly N/4 possible input pairs. Indeed choose a with B(a,c)=1, which gives N/2 choices, and b=a+c. Each unordered pair is counted twice. Thus exact recovery requires and suffices to keep N/4 side states by indexing within that set. For N=4 the result already identifies the pair. For N=16 four side states are needed. The [earlier count](Absorption.md) concerned ordered inputs including equal ones.

[Lean](Shared.lean) checks the abstract three-image obstruction, final swap classification and symmetry of binary disagreement. The geometric reduction is a written proof. [Enumeration](shared.py) tests all positive unordered inputs against the specified relabelings in dimensions 2, 4 and 6, and all permutations stabilizing a bare four-name pair. Run `bash verify-probe.sh` and `python3 shared.py`. [Proof log](probe.log) and [counts](shared.log).
