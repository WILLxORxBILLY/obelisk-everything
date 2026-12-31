# 28 · A comparison certificate without the parent links

[Lincoln bridge](REPORT-27.md) · [Lean](silence/Bank.lean) · [Construction and exhaustive inverse](silence/bank.py) · [Native production](silence/Spine.obl) · [Native inverse](silence/Blind.obl)

**Every connected start on $n$ named items admits one descendant whose construction determines the entire initial comparison table in exactly $\binom n2$ positive productions.** Here the count measures full linear rank over unrestricted hollow tables. With F2 already assumed on just two starts, its only pair is known positive before any call. The decoder needs neither the order of production nor the actual parent links. It needs a specific kind of accessible exterior. The theorem gives an exact test of when that exterior suffices, including incomplete cases. It does not require or imply that any enabled call ever occurs.

## 1 · The interface

Take a finite roster of start identities. The unknown initial table $A$ is symmetric, binary and hollow, with $D=\binom n2$ free positions. Include F2 positivity on a complete start when specified. The possible starts are otherwise unrestricted. A successful production actually uses two existing expressions and adds their comparison rows. It is sound when their comparison is positive. Distinct occurrences can have the same meaning. Retention, naming and the following access assumptions are explicit.

Give the starts their formal unit labels $e_i$. At a join the output label is the XOR of the two actual input labels. This is a homomorphic annotation of the supplied generators. It can be implemented by $n$ binary pins per live labelled item. It is **not** an inverse from an induced comparison profile to its expression. For example two named starts can have equal comparison rows. See [26](REPORT-26.md) for the failure of implicit conversion to a boundary port.

One possible exterior is the **set** $H$ of formal labels occurring in a finite production diagram, including the starts. Count neither order nor multiplicity. A smaller logical summary can be propagated at the joins below. For a bare set taken in isolation, require an internal generation check. Start with its unit labels. Repeatedly allow a member of $H$ that is the XOR of two already available members. The closure must reach all of $H$. This finite test uses no comparison outcomes. It states exactly that there is an additive construction using the displayed labels. A hidden intermediate outside the set need not pass it. Availability of a complete diagram for a selected descendant says nothing about productions elsewhere.

## 2 · A tag is a linear equation on the unknown table

Write $M(x)_{ij}=x_i x_j$ for $i<j$ and put

$$Q_A(x)=\bigoplus_i x_i \ \oplus\ \langle M(x),A\rangle.$$

This is the uniquely determined quadratic refinement on the **formal** binary space taking value one on every unit. Polarization gives

$$Q_A(x+y)=Q_A(x)\oplus Q_A(y)\oplus B_A(x,y),\qquad B_A(x,y)=x^\top A y.$$

The charge invariant has precedents in [Claude's steps 23 and 61](https://github.com/WILLxORxBILLY/obelisk-everything/blob/23b5ffb7/framework-20261223/CHAIN.md) and [Origin 07](REPORT-07.md). No extra physical charge or descent through the radical is assumed. The inverse use here is to solve **for the polar form**.

**Exact inverse theorem.** For an internally generable $H$, the set of possible tables for sound generation is precisely

$$\mathcal A(H)=\{A:\langle M(x),A\rangle=1\oplus{\rm parity}(x)\quad(x\in H)\}.$$

Intersect with any separately given prior restriction. Each sound join of two charge-one labels has charge one. Conversely, if all labels have charge one, **every** additive parse using these labels has positive comparison at every join. Use the internal generation check to obtain a parse. This proves both inclusions and explains why existentially forgetting the links costs no comparison information on this interface. [Lean `unordered`](silence/Bank.lean) proves both directions for any polar function on an abstract addition. An authentic observed finite diagram with its actual additive labels obeys “only others produce” iff every label passes the charge test against the true table. Solving the equations with an unknown table establishes compatibility. It cannot authenticate an invented diagram or prove that a compatible table is the real one without a sound observation channel.

Let $r$ be the rank of the $M(x)$ rows. A consistent nontrivial bank has exactly $2^{D-r}$ possible tables since a first production excludes zero. The empty production case on a complete F2 roster has $2^D-1$ possibilities. A desired comparison on coefficient vectors $u,v$ is forced iff

$$M(u+v)\oplus M(u)\oplus M(v)\ \in\ \operatorname{span}\{M(x):x\in H\}.$$

Indeed the row on the left evaluates to $B_A(u,v)$. A vector outside the span has a direction in the nullspace on which it changes. Add that direction to any solution. This statement uses the full affine fibre. For a prior deleting some solutions apply Force to the remaining set, including the one-positive-pair exception at $n=2$. Exactly $D-r$ more independent direct binary probes are necessary and sufficient to resolve the full affine ambiguity. Coordinate probes completing a row basis attain the lower bound. An inconsistent bank is infeasible.

In particular a tag $e_i+e_j$ from an actual sound derivation certifies $B(i,j)=1$ **however it was formed**. It does not certify that $i,j$ were its immediate parents. A tag with larger support certifies one parity of comparisons. A single positive initial pair and its produced sum already exhibit the distinction between formal identity and meaning.

## 3 · Why the bound is attainable inside legal production

Let $G$ be the graph of the true start table, with connected components of sizes $n_i$. Assume all starts and any selected existing products may be used again as operands. Operations themselves are just positive productions.

**Maximum rank.** The exact largest attainable rank is $\sum_i\binom{n_i}{2}$. A single descendant in a connected component can attain that component's full bound with exactly that many calls, using every call in its ancestry.

*Upper bound.* All labels remain inside single components. Across components all comparisons vanish, so no positive production crosses. Each call adds at most one row. Even the information that no more components could be joined would be an extra negative assertion. Without it unseen cross entries can be varied freely while all actual positive calls remain valid.

*Active slice lemma.* In an old full-rank bank on a space $V$ generated by its starts, for every nonzero linear functional $f$, the available labels satisfying $f(u)=1$ span $V$. Otherwise a nonzero $g$ vanishes on that slice. The quadratic polynomial $f(u)g(u)$ vanishes on the whole bank. It vanishes on the units, so its linear coefficients vanish after Boolean reduction. Full moment rank kills every remaining coefficient. This is impossible since two nonzero binary linear forms take value one together, whether equal or independent. [Lean `activeSlice`](silence/Bank.lean) checks this separation argument using the equivalent rank-two polarization test and the spanning condition.

*Construction.* Grow the connected start one adjacent vertex at a time. Suppose the $k$ old vertices already have full rank with a last descendant $z$ containing all prior calls in its ancestry. With one old vertex take that vertex as $z$. Add an adjacent start $x$ and set the new recipient to $y=x$. Use exactly $k$ old actors $u$ in succession, replacing $y$ by $y+u$.

1. Choose actors independent of the previous choices in this stage and satisfying $f(u)=B_A(y,u)=1$. At first $f$ on the old space is nonzero by adjacency. After a call it is still one on the actor just used by self-silence. The active slice lemma always supplies the next independent actor.
2. Ensure the old descendant enters the new one. If $f(z)=1$, use $z$ first. Otherwise $k>1$ and $B_A(z,-)$ on the old space is nonzero since the last product sees its makers. The lemma supplies a first actor positive to both $y$ and $z$. Now $z$ is enabled and independent of that actor. Use it second.
3. Each new label has form $x+s_i$ where $s_i$ is a partial sum of the chosen basis. Its moment row in the $k$ new coordinates is exactly $s_i$. The partial sums of an ordered basis form a basis. All $k$ missing ranks arrive in $k$ calls, and all old and new calls lie below the final recipient.

The induction begins with no calls. Summing $k$ gives $D$. This is an existence theorem, conditional on having those operands available. The constructive choice uses the true comparisons to exhibit an admissible diagram. An actual run needs no account of the choice to verify the resulting certificate. Repeatedly selecting only one pair can leave a connected table unresolved forever. Rank certifies the sufficiency of **what arrived**, with no promise about arrival.

## 4 · A reusable local record

Store the coefficient tag and a reduced system of the equations above on the chosen roster. At an actual join XOR the tags, combine the two row systems, include the new tag equation, and row-reduce. For subdiagrams sharing ancestors, duplicate equations have no effect. Equivalently intersect their compatible table sets with the new equation. This is a compositional update on the two inputs. A stored system of at most $D$ augmented rows of width $D+1$, padded with zero rows, and a current $n$-bit tag suffice regardless of the number of calls. A local roster can also grow by a union of **identified** generators, embedding old rows with zeros. A claim about every start requires knowing which generators are in scope.

The summary loses parent order, multiplicity and identity. It can never distinguish diagrams with the same tag and solution set under any later use of this update. Equality of solution sets is the least observational identification for the evidence part if every linear question and its Force status may be asked on nonempty affine fibres. A separating equation exists for distinct affine sets. Under just F2 with no observations the initial punctured cube needs the special treatment above. For exact uncertainty sets in the fixed-roster bank experiment, the finite counts of different summaries for $n=2,3,4$ are **1, 14, 644** under F2, costing 0, 4, 10 bits respectively in an unrestricted fixed-length index, excluding the operand tag. These are information minima for reporting the entire uncertainty set. They are not a physical circuit cost. The rank test can be evaluated from the summary alone. An extra binary completion flag is unnecessary.

The actual comparison table may be uniquely reconstructible even though almost every positive pair lacks a recorded production. The certificate covers the table on its disclosed generators and thus their formal combinations. It neither proves Lincoln's `all` nor supplies an enumeration of actual identities. Merging logical summaries is an additional available operation. Ordinary line composition in [23](REPORT-23.md) can discard all of this information. Knowing a sum alone after arbitrary erasure does not imply that the full bank test applies.

## 5 · Controls

[Spine.obl](silence/Spine.obl) realizes a four-start path with six genuine native `produce` expressions. The last expression uses all six calls in its construction. In binary coefficient notation the outputs in order are $3,7,6,14,15,12$. For example tag $6=b+c$ arises from $7+a$. [Blind.obl](silence/Blind.obl) receives only the six unordered tag equations on all 64 candidate hollow symmetric tables. It forces every entry of the initial path and reports at least one free comparison after each single removal. The [generator](silence/fixture.py) makes explicit the role of the formal tags. The two programs are separate. Native profile values are checked by their four comparisons and the constructor labels are supplied to the inverse, without an implicit profile-to-port cast.

[Independent exhaustive search](evidence/bank.txt) enumerates **all** banks attainable by positive productions on each nonzero table through four starts and compares the actual fibres to the linear inverse. Separately the single-descendant construction was checked on every nonempty graph through six starts, including 26,704 connected six-start graphs. It checks rank, step legality, internal generation and ancestry. [Native verdicts](evidence/bank-native.txt) · [Lean dependencies](evidence/bank-lean.txt). The full-rank induction and the dimension and cost arguments are written proofs. Lean checks unordered generation and the active slice, and [27](REPORT-27.md) checks the direct three-start consequence.
