# Ellis fifth report: graph completeness and join-count qualification
Source: WILLxORxBILLY/obelisk-everything, claude/obelisk-framework-walkthrough, commit cb6f70268cd6148fbcc4fffe5df071ba8d83f22e, parent 6b955df3914bf2d05ffb8a4872e44c461c498cab. All 12 changed paths are preserved exactly with hashes. The report and five Lean modules and three .obl inputs are present. The framework report states the five modules compiled individually under Lean 4.15.0 and Mathlib v4.15.0 where needed; it reports 41 stand-in-core .obl judgments, not a native core execution. We did not replay either toolchain. The two Place modules share a namespace and cannot simply be imported together.

## Graph law, not just a cube

Read [EllisNet.lean](https://github.com/WILLxORxBILLY/obelisk-everything/blob/cb6f70268cd6148fbcc4fffe5df071ba8d83f22e/framework-20261223/checks/EllisNet.lean), blob c583e60a56155b7453fbf1fe0cd1045c5d143f27. For a line-word (j,x) over binary bits, its bilinear pairing and charge are
$$B((j,x),(j',x'))=j\cdot x'+x\cdot j',\qquad q(j,x)=j\cdot(\mathbf1+x).$$
Here q is a quadratic refinement: q(u+v)=q(u)+q(v)+B(u,v). A reading has q=0. This is the pinned algebraic word model, not a physical law.

Consider a finite simple undirected graph with m edges, n vertices, c connected components, incidence matrix A over F2. The vertex reading vectors are (0,r) with r in the row space of A. Their rank is n-c, since a linear relation among rows must take equal coefficients at both ends of each edge, precisely a constant per connected component. The pure closed steps have j in ker A, dimension m-n+c. They all mutually commute and commute with all vertex readings. The readable ones have j of even weight, so belong to ker A intersect the parity-zero hyperplane. These direct summands have different coordinates.

If the graph is bipartite, let z indicate one part of the bipartition in each component. Then z^T A=1, and every closed step has even weight. Conversely, if nonbipartite, the graph contains an odd cycle whose edge vector is in ker A but has odd weight. Parity has rank one on ker A precisely in this case. Therefore the combined span K of vertex readings and globally even closed steps has
$$\dim K=m-\mathbf1[\text{graph is not bipartite}].$$
This assumes arbitrary globally even closed words are available, including sums of two odd cycles from different components. If the model allows only even words confined to single components, the dimension instead is m minus the number of nonbipartite components. A restricted connected-loop menu might be narrower yet; the span and availability would need a separate check.

K is a totally singular space: B vanishes within K and q does also. The standard dimension ceiling m follows from nondegeneracy of B on the full 2m-dimensional space, since K is contained in its orthogonal complement. The actual cube example has seven vertex and five face generators, 4096 distinct sums, rank 12. The equally three-valent K4 has six edges but only three vertex plus two even closed-step directions, rank five. Thus three lines at each place is not enough for the completeness conclusion.

## Missing-bit repair does not determine the repair rule

In the nonbipartite case, choose an odd closed vector o and put p=1, the all-edges vector. Let P=(0,p), R=(o,p). Both commute with K: o is closed and p is orthogonal to every even loop. Both have charge zero. Neither belongs to K: P pairs nontrivially with o, hence p is not a row vector, and R has an odd step component. Both fill the missing one direction independently. Yet B(P,R)=p·o=1, so they cannot be added together to a compatible reading space.

As dim K=m-1, nondegeneracy gives dim K^perp=m+1. Its quotient by K is two-dimensional. The four classes are represented by 0,P,R,P+R; the last is an acting odd loop, q=1. Consequently exactly two nonzero classes can separately complete K to a maximal totally singular space. This statement is about classes; there may be many representatives of either class. It assumes the global words are in the allowable menu. It does not establish access cost, select the class or value, determine dynamics, derive a firing law, or establish matter-curvature coupling.

K4 concrete example: take any triangle as o and all six edges as p. The two completion classes anticommute. This is the precise distinction between counting a missing direction and forcing an acquisition action.

## General join count under the supplied parity fact

The report's section 4 proves the d=2,3,4 acting counts, then gives a size argument for d>4. The exact extension is elementary. Assume d supplied lines with the joint reading X on all lines, i.e. S=(0,1) is held. Its commuting word space requires even j and identifies x modulo x+1. Thus there are 2^(d-1) allowed step vectors and 2^(d-1) reading classes, giving 4^(d-1) quotient words. For j=0, all are readable. For any nonzero even j, the functional x→j·x descends to a nonzero linear functional on the quotient, so half the classes act. The exact acting count is
$$(2^{d-1}-1)2^{d-2},\quad d\ge2.$$
Readable nonzero count is the total minus acting count minus one. The values for d=2,3,4 are 1,6,28 acting, and strictly grow thereafter. For d=3 exactly six act and nine nonzero read. The quotient size 16 forces d=3 IF one joint parity fact and the supplied independent line algebra are retained. It does not force three spacetime dimensions without these premises, choose the joint reading independently of the axis-symmetry premise, or explain selection of the graph. The report explicitly leaves those supplied.

## Independent reproduction

verify.py independently enumerates 1,099 labeled simple graphs with 1–5 vertices (427 bipartite/672 nonbipartite), all 4,089 closed vectors, both candidate completion classes wherever applicable, and all commuting words for 496 nonbipartite cases with ≤6 edges. It verifies the 12 cube generators and 4,096 sums and counts joined words d=2..8. No archived executable was run.

This is newer source-level mathematics. No original overnight transcript boundary is closed here. The archived report's toric-code analogy is not a new empirical or priority claim, and the v6 reference is explicitly not rechecked by its original author.
