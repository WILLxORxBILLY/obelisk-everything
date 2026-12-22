# Can the completed algebra recover which objects were original?

**No.** The completed algebra determines what can be reconstructed from named objects. A given profile can be supplied as an original and also reconstructed from the others. The two descriptions can apply to the very same object.

The distinction that survives is **indispensability relative to a specified set**. That distinction leads to a sharp lower bound on the number of originals needed to stay binary.

## 1. Exactly what is retained

Let $D$ be a symmetric yes-or-no comparison with a zero diagonal. Regard each object as an open question about a probe. Compare two questions by testing whether their answers on the same probe differ. Allow finite expressions and identify two expressions if they answer every probe identically.

The resulting profiles form a space $W$ with comparison $B$ and join $+$ satisfying

$$
B(x+y,t)=B(x,t)\oplus B(y,t),\qquad B(x,y)=B(y,x),\qquad B(x,x)=0.
$$

The profiles separate one another. These equations give all the binary vector space laws by testing against arbitrary probes. For example, $x+x$ answers zero everywhere, and associativity holds because each answer is an XOR. The induced form is alternating and nondegenerate. This is the open-question construction in [Terms.lean](../recursive-otherness/Terms.lean). Treating the answers as open questions, allowing their composition and identifying equal profiles are choices of what information to keep. A bare positive edge can live on only two original objects.

An **original set** $S$ is the collection of distinct profiles initially supplied. By [Identity.lean](../identity/Identity.lean), the possible presentations of this completion are exactly its generating sets. Full comparison and full composition on $W$ are retained. Unless stated otherwise the designation of $S$ is forgotten. Raw syntax, multiplicities and time of introduction would be additional records.

## 2. No intrinsic order of construction

Choose a nonzero $x$ and any $y$ detected by it. Then $x,y,x+y$ are three distinct nonzero profiles. All three pairs compare positively, and any one member is the sum of the other two. This proves decomposability in the completion. It does not prove that a decomposition can be made using any specified original set with $x$ removed.

For each profile $v$ define a relabeling

$$
T_v(x)=x+B(x,v)v.
$$

It is its own inverse. On expanding $B(T_v x,T_v y)$ two cross terms cancel and the last term contains $B(v,v)=0$. Every comparison is therefore preserved. Every surjective comparison-preserving map also preserves $+$ by separation.

If $B(x,y)=1$, then $T_{x+y}$ exchanges $x$ and $y$. For any two nonzero profiles there is a common detecting probe. Take a detecting probe for each, and if neither already works for both, add the probes. Two exchanges through this common probe suffice to send $x$ to $y$.

Consequently a property of a **single** profile invariant under every relabeling can distinguish only silence from activity. It may assign one value at zero and one value everywhere else. The profiles themselves remain distinguishable by comparisons. [Origin.lean](Origin.lean) proves this without a finite-dimensional assumption.

Two consequences follow for a nontrivial completion.

* If the designation of the original set is required to survive **every** symmetry, every nonzero profile must be original. Zero is optional. This is a requirement on a particular set. Invariance of the *family of possible sets* is automatic and much weaker.
* If one active profile is omitted, transport the designated generating set by symmetries. Every active target occurs in some transported presentation and is absent in another. Even the indexed comparison table of the generators can be preserved if the assignment of its indices to $W$ is forgotten.

Requiring only the exchanges centered on originals to preserve the set is exactly closure under sums of positively paired originals. That closure would already put the third member of each edge triangle into the set. [Presentations.lean](Presentations.lean) proves these statements.

## 3. What an anchor fixes

For a finite set $K$ of named profiles put $K^\perp=\{u:B(k,u)=0\text{ for every }k\in K\}$. Then

$$
\boxed{\operatorname{Fix}(\operatorname{Aut}(W,B)_{(K)})
=K^{\perp\perp}=\operatorname{span}_{\mathbb F_2} K.}
$$

The subscript means that each name is fixed individually. The left side consists of profiles fixed by all such symmetries. This concerns identification by expressions with named ingredients. A single vector of readings on $K$ can still have multiple realizations when $K$ fails to span $W$.

To prove the double perpendicular claim, add the names one at a time. If the new name $k$ vanishes on the old perpendicular it imposes no new restriction. Otherwise choose an old silent probe $u$ with $B(k,u)=1$. For each old silent probe $v$, the probe $v+B(k,v)u$ is silent on the enlarged list. If $x$ vanishes on that enlarged perpendicular, then $x+B(x,u)k$ vanishes on the old one. Induction eliminates the names. The converse follows by additivity.

Hence any $x$ outside the span has a witness $u$ silent on $K$ that detects $x$. The exchange $T_u$ fixes $K$ and moves $x$. Every sum of names is fixed. [Span.lean](Span.lean) and [Anchors.lean](Anchors.lean) also handle an infinite ambient space and classify the orbits outside the span.

In particular, for an original $x$ in a finite set $S$,

$$
x\text{ is indispensable}\quad\Longleftrightarrow\quad
\exists u\in(S\setminus\{x\})^\perp\quad B(x,u)=1.
$$

The probe $u$ can be a composite. A witness proves that no expression in the remaining originals can recover $x$.

## 4. A test for an odd cycle by deleting an edge's endpoints

Assume $S$ consists of $n$ distinct nonzero generators of a rank $r>0$ completion. An edge means $B(x,y)=1$. Call $S$ individually recoverable if deleting any one original leaves the same full span.

**Deletion theorem.** If $S$ is individually recoverable and its graph admits two colors, deleting **both** endpoints of any edge leaves the same full span.

For the proof, suppose some probe $u$ detects something but is silent on all remaining originals. It must detect both deleted endpoints, since otherwise one alone was indispensable. Split an expression for $u$ into the sum of its ingredients of each color. Only opposite colors interact. The two parts of $u$ therefore isolate the two endpoints separately, contradicting individual recovery. If the remaining originals failed to span, the double perpendicular theorem would supply precisely such a probe. See [Threshold.lean](Threshold.lean), especially `restrict_color` and `delete_edge`.

**Sharp count.** A rank $r$ space needs at least $r$ generators. Individual recovery requires $n\ge r+1$. A two-coloring now requires $n\ge r+2$ since an edge exists and we can delete both ends. Therefore at the minimum $n=r+1$ the originals must contain an odd cycle. Indeed in a graph without odd cycles, distance parity from one root in each component gives a valid coloring. Any violating edge would give an odd closed walk, which shortens to an odd cycle by splitting at repeated vertices.

The argument needs only the ability to delete one original at a time. It does not assume symmetry, closure of the originals under composition or the existence of a triangle. Without individual recovery a basis of $r$ generators suffices.

**Attainment in every positive even rank.** Use the comparison table of a cycle on $r+1$ vertices. In its binary adjacency matrix a null vector satisfies $z_{i-1}=z_{i+1}$ cyclically. The cycle is odd so all entries coincide. The rows have rank $r$ with their full sum as the only nontrivial relation. Any row can be removed. This gives examples in every possible positive rank. To see why these are the possible ranks, split off a pair $a,b$ with $B(a,b)=1$. Subtracting $B(x,b)a+B(x,a)b$ from $x$ makes it silent on both. Their common perpendicular is again nondegenerate, so repeating gives a basis of such pairs. This also identifies any two such completed spaces of equal finite rank.

## 5. Exactly where symmetry enters

One optional requirement is that **no nonzero profile of the whole space is fixed by every symmetry that preserves the original set**. Here symmetries may permute the originals. This is a condition on a presentation. Obelisk v6's `ConstitutiveDistinctions.NoPreferred` concerns a quadratic refinement on a single charge cell, a different object. The condition here has not been deduced from that definition.

The XOR of the whole original set is invariant under every such permutation. Under the optional requirement it must be zero. Thus each original equals the XOR of all others. In the two-color case, even the sum of each color class separately is zero. [Parity.lean](Parity.lean) and [Threshold.lean](Threshold.lean) give the formal implications. The odd cycles in the preceding paragraph satisfy this requirement. Rotation fixes only constant response words, and the only constant word of even parity in odd length is zero.

The requirement alone does not force an odd cycle of originals. [Six.lean](Six.lean) verifies a six-cycle with a symmetry moving every nonzero profile, all six originals interchangeable, and every original derivable from two others. The graph is bipartite. The sum of any adjacent pair lies outside the six. This attains the two-color lower bound at rank four.

## 6. The four named probes

Fix $A,B,C,D$ with positive comparisons $AB,BC,CD$. Their respective answers on those probes are 0100, 1010, 0101 and 0010. The four generate all sixteen profiles.

| Extra originals | Expression in the four names | Indispensable | Profiles after deleting A and B |
|---|---|---|---|
| 0011 | $A+C+D$ | B | 8 |
| 1100 | $A+B+D$ | C | 8 |
| 1001 | $A+B+C+D$ | None | 8 |
| 0001 and 1000 | $A+C$ and $B+D$ | None | 16 |

The first two presentations give the very same completed table under the identity map fixing all four names. Profile 0011 is original in only the first. The graphs on the five supplied objects are also isomorphic by reversing the path. This latter isomorphism permutes the four names. Retaining the fifth original's readings would distinguish the presentations immediately.

In the first presentation $A$ detects $B$ alone. Removing $B$ leaves exactly the eight profiles whose first bit is zero. Removing 0011 leaves all sixteen. Among the eleven available fifth profiles, the sole choice allowing every single deletion is 1001. With just one extra vector above a basis, its expression must use every basis element or an omitted one remains indispensable. This choice gives the five-cycle. The last row gives the six-cycle in the order $A,B,C,D,A+C,B+D$.

## Verification and scope

Run `bash check.sh` with Lean 4.36.0 and Python 3. The script accepts an optional checkout path containing a Lean toolchain. The package includes both earlier Lean dependencies. [Check log](check.log) lists the assumptions used by the printed theorems. The rank inequalities, odd-cycle argument and general cycle family above are written deductions. The algebra, symmetry, deletion theorem and six-cycle witness have Lean proofs.

[The finite check](verify.py) compares two constructions of all 720 symmetries and inspects all 65,536 subsets. It groups the 31,232 zero-free generating subsets into 136 symmetry classes for tests unchanged by relabeling. Of these subsets, 168 have size five and survive every individual deletion. Exactly 60 individually recoverable generating subsets are bipartite, all copies of the six-cycle. [Full counts](verify.log)

The completed comparison algebra specifies neither the original set nor a law requiring minimal size or individual recovery. The numerical threshold answers a conditional minimization question. No time ordering or physical selection was used.
