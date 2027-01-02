# Opposite infinite extensions of the same finite evidence

Let V be a countably infinite-dimensional nondegenerate alternating binary space, using **every** nonzero vector as exactly one act. The probes also range over the full space, including zero. A positive pair a,b can produce z=a+b. A partial explanation is a finite forest of such arrows, with at most one chosen parental pair per output, at most one child per input and no cycles. Each component has one tip, the act with no child yet. Below an act means reached by following its parent links. A branch includes its top parent and all acts below it.

Keep the timing-free requirements from the [previous study](../intrinsic-order/TREE.md). In a completion every act has two parents and one child. The graph must be connected and acyclic. The finite forest fixes positive assignments only. It does not certify that its open leaves have no earlier explanations.

**Theorem.** A finite forest extends to such a completion in which *every child is hidden from each entire parent branch separately* if and only if, at each assigned product, the child is outside the span of each current parent branch separately. Moreover **every** finite forest, including any satisfying that condition, extends to a completion in which each branch contains two readings sufficient for *any* requested profile. These readings can be taken at a positive pair strictly inside the branch.

Thus the [same seven-product example](FORK.md) can have these opposite limits on the very same comparison space. No clock, act copies, preinstalled private bit, random seed or lower boundary is used. The choices in the existence proof are not asserted to be a canonical physical selection.

## Why linear separation works here

If z belongs to the finite span of a branch, XOR of a finite set of that branch's answers already recovers z. This persists under extension and proves necessity. For finitely many independent profiles, the map taking a probe to the list of their comparisons is onto. Otherwise a nonzero linear combination of those profiles would vanish against all probes. Thus any consistent finite system of comparisons admits a solution, and its solution set is a translate of an infinite-dimensional kernel. A solution can be chosen outside any prescribed finite-dimensional span.

For an infinite branch, mere absence of a finite expression need not imply failure of recovery from the whole tuple. We will preserve a **single actual probe difference** d at every side of every split, with B(d,z)=1 and B(d,w)=0 for every w ever added below that side. The two probes v and v+d then have identical whole-branch records and opposite target answers, for every v. This remains valid for arbitrary postprocessing and infinite records. No uniform distribution on V is used.

## Completing with permanent separation

For each side already present choose such a separating probe successively, each outside the span of all assigned acts and all earlier separators. The finite condition guarantees feasibility. The separators are mathematical witnesses. They need no additional copy of the act carrier.

Maintain the following invariant for each open leaf t. Its profile is outside the span of the separators of branches containing it. This holds initially by the freshness rule. The only operation enlarging an existing branch downward is the following.

* **Split an open leaf.** Choose u silent on the finitely many inherited separators but positive to t. This is possible by the invariant. Choose u outside the span of all allocated profiles and separators. Put v=t+u. Both parents are fresh, meet each other, and are silent on all inherited separators. Each lies outside the span of those separators. Assign fresh separating probes to the two new sides. Adding probes independent modulo all assigned profiles and previous probes preserves the invariant for each open leaf.
* **Join two components.** For tips a,b, take u fresh and positive to a. Take v fresh, positive to b and satisfying B(a+u,v)=1+B(a+u,b). This is consistent since b and a+u are independent. Form a+u and b+v, then their positive product. At the first two joins the new helper lies outside the old branch span. At the final join the two fresh independent directions ensure that neither tip lies in the other's branch span. All new outputs are distinct and fresh. Assign separators by the same rule. Extending a tip upward by a single fresh positive helper works identically.
* **Include an arbitrary missing act x.** It may lie in the span of the entire old tree or even coincide with an old separating probe. Join the old tip a to a new two-leaf tree x,v by first choosing v fresh with B(x,v)=1 and B(a,v)=1+B(a,x). Now x+v is outside the old span and a is outside span{x,v}. The old separators only constrain their original branches. The new leaf x has no inherited separators before the new joins.

Join the finite components, starting with a singleton for empty input. Enumerate all nonzero profiles. At each stage insert the next one if absent, split it if still open and extend the current tip with a fresh helper. These operations respect every older assignment. At the union all profiles occur, every act has two parents and serves as a parent once, and no cycle is possible since it would occur at a finite stage. Every pair of vertices eventually lies in a common finite tree. Each fixed separating probe survives forever. This proves sufficiency.

## Completing with a shortcut inside every branch

Drop the separation constraint. Use the same insertion and tip operations. In addition enumerate every ordered request (y,x), ensuring y and x have already entered the tree when serviced. The goal is to recover x from two strictly earlier acts below y.

Select an open leaf t below or equal to y with t≠x. If the only leaf is y=x, split it once first. Choose fresh a positive to t, outside the span of the current labels. Put b=t+a. Then a,b,x are independent because x≠t is already present. Choose fresh u satisfying

    B(u,a)=1,     B(u,b)=1+B(x,b),     B(u,x)=1.

Write w=x+u. Assign the three splits

    t ← a,b       a ← u,u+a       b ← w,w+b.

All are positive. The four new leaves differ because their offsets from u are 0,a,x,x+b, pairwise distinct. The choice of u outside the augmented span ensures freshness. The two leaves u,w lie below y, meet and produce x. The pair is a **potential alternative recovery**, not an extra chosen causal edge. No parent is used twice in the assigned graph. Servicing all requests and all ordinary insertion obligations by a fair enumeration gives a connected tree of the required kind.

This second construction is deliberately stronger than a failure of privacy at one node. Under a single-read-only contract even here neither of these two strict ancestors individually determines x when x is the act above its branch. The shortcut matters only for a site granted two readings in that branch.

## Finite construction audit

[limits.py](limits.py) begins with the same [native hidden seed](data/fork.json) in both cases. The ambient space begins with the eight coordinates acquired from the Rust evaluator and continues with independent paired axes. Gaussian elimination supplies witnesses with fresh coordinates. The first extension checks 24 enumerated obligations, 137 acts, 68 products and 136 live separating probes. The other checks all 36 ordered requests on the first six labels and contains 249 acts and 124 products. [Separation ledger](data/private.json) · [Shortcut ledger](data/rich.json).

These high-dimensional audits are exact Python checks on finite prefixes. The common cube seed and two depth-three alternatives are replayed directly in .obl. The infinite conclusion uses the extension proof, never an extrapolation from those prefixes. With m constraints on d coordinates, elementary elimination takes O(m d²) bit operations using dense row XOR. The conservative allocator here uses one unused coordinate pair per fresh choice. Its dimension cost is an upper bound for the experiment.
