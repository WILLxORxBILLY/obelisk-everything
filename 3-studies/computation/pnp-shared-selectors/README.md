# Two exceptional configurations in one circuit

[Diagram](count.svg) · [Counting lemmas](Collision.lean) · [Lean log](collision.log) · [Finite checks](verify.py) · [Core and language receipts](receipts.json)

## Claim and scope

Take a simple bipartite graph G on m vertices with n active vertices and maximum matching size M. Charge binary ANDs, with XOR, constants, arbitrary wiring and reuse free. The scalar target on independent bits is

    F = x·y + H,     H = Σ_{ij in E} xᵢ xⱼ wᵢ wⱼ.

Put b = floor(M/6). The argument below gives

    m+n−b+ceil(b log₄(16/7)) ≤ MC(F) ≤ m+n.

In particular MC(F)=m+n when M≤17, including all n≤35. Two exceptional configurations cannot together consume fewer than their full budget. Their gates may be shared. This claim concerns total cost, not disjoint physical wires. Three configurations still allow a deficit of one in this argument. No general separation or literature priority is claimed.

## 1. Preserve the gates between exceptions

Use the [pairing extraction](../pnp-factored-exact/README.md) and [failed-slice argument](../pnp-six-closure/README.md). Removing m gates leaves a necessary program for H with final weights affine in x. Every ordinary removal consumes one control dimension and one product. We need a refinement of the accounting because gates retained at different times may interact.

Keep a residual control space D. Previously retained parameters comprise selector pairs, leaf bits and ordinary parameters. In the remaining program each available raw reading is a constant linear form on D plus an offset computed from x and retained parameters using earlier retained wires. The domain of original w is a translate of D, depending on these parameters. No nonzero translation in D preserves the target identically. Initially delete isolated controls. For a program with no gates left, dependence on D has slopes affine in x. H vanishes at zero and every singleton x regardless of offsets, forcing all slopes to vanish, so D must be zero.

Process the earliest product, retaining its wire and charging it to the final joint program if neither operand involves D. If the linear parts span one dimension, take the actual value of one nonconstant operand as a new ordinary parameter and remove that dimension. Keep both rows for the period test. At the end fix all ordinary parameters to constants, so each such product reduces to an affine reading. If the forms are independent, try fixing either operand or their XOR to either constant. Whenever absence of periods survives, the AND reduces to an affine function. Every substitution here is linear in remaining coordinates plus XOR of available offsets. In particular no arbitrary function involving earlier leaf bits is being provided for free.

When all six restrictions fail, use the following facts from the previous argument. For each of the three forms ν=s,t,s+t in the actual operand bits, and each b=0,1, a witness v in the common kernel has

    Δᵥ H = (ν+b) Pᵥ(x),

where Pᵥ is a nonzero sum of edge monomials. The six witnesses are independent. For clarity, the polar contraction of v is its form times Pᵥ. The two supports in one group cannot share an edge. On such an edge the two independent coordinate forms would force identical two-bit witness values, contradicting opposite first differences on that edge alone. Reciprocity then puts every witness in both kernels because the two P's for each form differ. At an edge supporting one witness, all other witnesses vanish on its endpoints by independence of the coordinate forms and zero contraction there. Supports from different groups cannot share a vertex because its coordinate form would have to equal both groups' forms. Edges from opposite witnesses of one group cannot share a vertex either. That vertex would be fixed by both witnesses, and activating the three vertices would make both first differences equal its bit, impossible in a bipartite graph.

Choose one edge per witness. Its active endpoint i has vᵢ=1 and its other endpoint j has vⱼ=δ in {0,1}. Use the two actual operand values s,t and the six actual endpoint values wᵢ as eight new independent parameters. This is possible since the six witness vectors give the identity on the six chosen i coordinates and are zero on the two operand forms. Use a fixed linear section, translating by the existing offsets. The product st is selector-only. Every remaining control direction vanishes at all twelve endpoints because the j coordinate form equals δ times the i form plus the corresponding operand form on D. Old parameters remain independent. No period has been introduced since the original domain is still covered.

In any later stage an edge touching an active endpoint has dependent endpoint forms by the radical argument of the previous study. The other endpoint either is active too or has zero form. Thus the h exceptional events furnish a matching of 6h distinct edges and h≤b.

After the sweep, n−8h ordinary gates and h exceptional gates have been removed. All remaining gates, including ones retained before later exceptions, form one ordered circuit on 6h leaf bits k, selectors p with 4^h settings, and the state x. Its raw readings are sums of linear forms in k, functions of x alone and functions of p alone. This follows by back-substitution after fixing ordinary parameters. Selector-only products are free in this relaxation. The original final weights remain affine in x. There are no free mixed readings. The transformed target need not be globally affine in k.

## 2. Which tests survive cross-edges?

Choose any subset of witness edges with at most one per group per event. Set x to one exactly at their endpoints. On this state the transformed target equals

    C(x,p) + Σ_{selected e} kₑ (νₑ(p)+bₑ).

Here C can depend arbitrarily on the selectors. It is independent of all leaf bits. The following details justify this assertion even for staggered gates.

An endpoint changed by a chosen witness cannot touch another chosen pair in the same event. A neighbor in the other group would have form equal to the first group's form by contraction, yet be fixed by its own group's witnesses, forcing the other group's distinct form. A changed endpoint cannot touch any later chosen pair. On the residual space all its neighbors have zero forms, whereas later chosen pairs require independent forms. Thus cross-edges run only from an earlier fixed endpoint (δ=0), or between fixed endpoints in the same event.

Proceed in chronological order. On the selected state Pᵥ evaluates to one for each selected witness. The own edge contributes one, no other same-event edge contributes, and an edge towards an earlier endpoint has zero contraction since that earlier coordinate form is already zero. For any edge in the support of a current witness, both endpoints are permanently excluded from every future supporting pair, by exactly the same radical argument as for its selected edge. Thus no edge involving a future chosen endpoint can occur in Pᵥ. Earlier endpoints have zero coordinate form. On the selected vertices Pᵥ therefore has exactly the one chosen edge.

The first difference at the selected state gives

    wⱼ + δ kₑ + δ + (sum of incident earlier fixed bits at i,
                       plus δ times those at j) = νₑ(p)+bₑ.

This is the Boolean product rule including the simultaneous flip term. Inductively every fixed endpoint is selector-only on this state. For δ=1 the second endpoint equals the first plus a selector-only function. Therefore H is affine in the selected leaf bits with the displayed coefficients, and no unselected leaf occurs. These are identities after all substitutions even when the offsets in other states are nonlinear. The target is also zero at x=0 and every singleton.

For an ordered pair p,q of selector settings differing in j groups of two selector bits (j events), exactly 2j edges are on at p and off at q. They belong to distinct forms within each event. Every subset of these edges supplies the test above. Thus for any linear combination of these 2j leaf coordinates there is a state at which the p target has exactly that slope and the q target is leaf-independent.

## 3. Adaptive gate elimination with a common branch tree

In the retained circuit, the first gate touching the remaining leaves has an operand with a nonzero constant linear part in the remaining leaf coordinates. Branch on its actual value c=0,1, solving for one leaf. Its product is zero or the other operand. Both substitutions cost no further gate. If neither operand touches remaining leaves, keep its value as an offset and mark this gate. At each node offsets can be arbitrary functions of x,p built by the marked gates. The linear embedding of remaining leaves is constant at that node, though it may depend on previous branch choices. Always choose pivots by these constant coefficients, never by a state or selector value.

Every path has exactly d=6h binary pivots. Indeed if a nonzero leaf direction remained at termination, a single-edge test where that leaf is on and another selector setting where it is off give different slopes. Final affine combinations of leaf readings with weights depending only on x give the same slope for both settings. Substitutions only translate the leaves and restrict their linear directions, so cannot remove this discrepancy. Write the retained circuit cost as d+q₀. Every path then uses exactly q₀ marked gates.

Fix a path. Partition selector settings according to the selector parts of the two operands of each marked gate, refining each current cell separately. Before any marked gate every offset on a cell is state-only plus selector-only. Fixing the two selector bits makes that gate's output state-only within the cell. Linear substitutions at pivots preserve the decomposition. At most 4^q₀ cells result. Within a terminal cell two selector settings have output difference affine in x. At zero and singleton states it vanishes, so it must vanish everywhere. This accounts for reuse through the full DAG.

## 4. Collision bound

For fixed p,q project the remaining leaf directions onto the 2j coordinates on at p and off at q. Initially the rank is 2j. At each pivot it stays unchanged or drops by one. At a drop there is a linear combination of the projected coordinates nonzero on the parent directions and zero on the child kernel. Use its subset test from section 2. At p the output on this test becomes fixed for the whole child and the two child values differ by one, since the two slices are opposite cosets. At q the value is independent of every leaf. At most one child can still lead to a collision. Later adjustments cannot change this test. The rank and witness may depend on the path. Induction gives at most 2^(d−2j) colliding paths, including adaptive pivots.

For N=4^h selectors, each path has at least N²/4^q₀ ordered collisions by Cauchy–Schwarz. The average is at most

    N Σⱼ binom(h,j) 3^j 4^(−j) = 7^h.

Consequently 16^h ≤ 4^q₀ 7^h. The total residual price is at least n−7h+6h+q₀. Substituting h≤b yields the claimed bound, since h−ceil(h log₄(16/7)) is nondecreasing.

For h=2, q₀=1 would require 64 collisions on average against a maximum 49. For h=3, q₀=2 requires 256 against 343, so these inequalities alone do not settle three events.

## A limit of pairwise counting

[Sixteen explicit partitions](partitions.json) of the 64 three-event selectors achieve 256 ordered collisions each while respecting every individual upper bound. For each generator pair a,b, take the 16 cosets of {0,a,b,a XOR b}. Repeat the sixteen partitions equally often. This is possible with 2^18 paths. [The checker](limits.py) tests all 4,096 ordered pairs. Distance-one pairs coincide in four partitions, distance-two pairs in zero or one and distance-three pairs in none. This only models partitions and pairwise bounds. It does not implement the adaptive gate tree.

## Reproduce

Run bash check.sh, python3 -B verify.py, python3 -B limits.py and python3 -B figure.py. Lean checks the abstract adaptive tree estimate, numerical contradiction for h=2, and a rational lower estimate. The transformation from actual circuits to that tree and the graph proof above are written mathematics. The Core and .obl checks exercise the canonical two-block selector and endpoint tables, not all DAGs. No solution to P versus NP is claimed.
