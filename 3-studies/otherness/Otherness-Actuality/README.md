# Can otherness force an occurrence?

[Explore the four-element graph](Triangle.html) · [Formal obstruction](Enact.lean) · [Conditional theorem](Triangle.lean) · [Certificate bounds](Evidence.lean)

## Two worlds with one algebra

Work in the existing V6 binary vector space V with alternating bilinear form B over F₂. Assume at least one pair satisfies B(x,y)=1. This already grants a concrete algebra of comparisons. No trajectory, clock, evaluation, initial state or update occurs in the hypotheses.

Let E(x,y) mean the interaction is realized. Require E to imply B=1. Even impose the stronger demand that E itself be invariant under every simultaneous relabeling by Tq(x)=x+B(x,q)q. A law can have this symmetry even when individual realizations break it.

* Frozen world — E is empty.
* Full world — E(x,y) holds exactly when B(x,y)=1.

Each Tq preserves B, so both worlds qualify. The underlying structures are identical. Any readout depending on B alone is equal in the two worlds, while the existential assertion that some E holds changes truth value. This is a failure of identifiability. Adding more identities true of that same algebra cannot resolve it. Any fixed extra static record can also be copied unless a rule ties its presence to realization.

For nondegenerate B these exhaust the invariant possibilities. To see why, choose G(u,v)=u+v on E and u elsewhere. Invariance makes G equivariant. At any realized positive pair the sum differs from zero and from either input. The earlier V6 theorem Memory.oneWitness transports this choice to every positive pair. There the sum differs from u, so E must hold. Enact.lean formalizes this argument. The dichotomy concerns invariant sets of realized pairs only.

## What the algebra forces

Take z=x+y for B(x,y)=1. Alternation and bilinearity give B(y,z)=B(z,x)=1. For any single global assignment f of one bit per element put

    R(u,v) = B(u,v) XOR f(u) XOR f(v).
    R(x,y) XOR R(y,z) XOR R(z,x) = 1.

Each label cancels twice. The odd residual cannot be removed by changing these labels. This is a static relation among three entries. The triangle is a set of comparisons with no traversal implied.

**Additional premise P.** There is a single f such that every unrealized positive pair has B(u,v)=f(u) XOR f(v). Equivalently the graph of unrealized positive comparisons, ignoring orientation, admits a two-coloring.

Under P, every residual positive edge must be realized. Hence E(x,y) or E(y,z) or E(z,x). With the full symmetry and nondegeneracy above, every positive pair is realized. P is a restriction on what can exist passively. Under those symmetry hypotheses and with a positive witness, P is actually equivalent to nonemptiness of E, since in the full world it holds vacuously. Thus it cannot serve as independent evidence for occurrence without a separate justification.

A direct challenge to P is the static plane with B((a,b),(c,d))=ad XOR bc. Its three nonzero vectors have distinct two-bit names. Even simple inequality of those names explains all three positive comparisons on those vertices. A printed four-by-four table supplies every value forever with E empty. The one-bit XOR restriction does real work. Defining interaction as the irreducible relation itself would answer a structural question and leave the occurrence question open.

## How many exceptions does P require?

In a finite nondegenerate space of N=2^d elements each nonzero vertex has N/2 positive neighbors by linearity. There are N(N−1)/4 undirected positive edges. Each belongs to exactly one canonical triple {x,y,x+y} since any two determine the third. Thus P forces at least N(N−1)/12 distinct unordered realized pairs. For symmetric E without relabeling invariance the exact minimum is the edge count minus the maximum cut. Every same-color edge is forced, and taking just those edges suffices. These counting arguments are written deductions. The exhaustive checks below give exact small cases.

| N | positive edges | canonical triples | minimum under P alone | largest constant rectangles (0, 1) |
|---|---:|---:|---:|---:|
| 4 | 3 | 1 | 1 | 4, 2 |
| 16 | 60 | 20 | 24 | 16, 8 |

## Comparing evidence with occurrence

Separate input constraints A,C certify a bit when B is constant on their nonempty product. Put H=span A and fix y in C. Then C−y lies in the orthogonal complement of H. Nondegeneracy gives |H||H⊥|=N, hence |A||C|≤N. For bit one, fix x in A. A and A+x lie in H and are separated by evaluating against y. Therefore 2|A||C|≤N. Evidence.lean proves the bounds. They are attained by {0} × V and {x} × {v | B(x,v)=1} for nonzero x respectively. Even maximally precise constraints can describe a frozen entry.

## Reproduction

From this directory run `bash verify.sh` with V6 set to a built v6 checkout with its pinned Lean and mathlib. The default is ~/Developer/obelisk-v6. The script rebuilds the local proof chain, prints dependencies of the 15 new theorems, checks for sorryAx and runs the existing kernel replay. See verify.log.

Run `python3 check.py` in the worktree with the sibling macOS obelisk-core installation. The source archive includes the cases and receipts, excludes the installed executable and external Lean packages. The script exhausts binary labelings modulo complementation and searches rectangles by saturating the second set for each first set. It also submits four finite recovery problems to Obelisk. For each size the target is flag times B(x,y). Observing the entire pair with B fixed produces a collision. Revealing the world flag supplies a decoder. This tests identifiability in the model, with no claim of empirical detection. See cases.json, core.json and finite.log.
