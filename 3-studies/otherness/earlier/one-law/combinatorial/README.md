# One combinatorial rule for the setpoints

One type of label. One binary operation $\star$ on labels. One axiom.

**Among any three entries, allowing repeats, there is an entry that wins against every entry in either input order.**

$$
\forall x,y,z\quad \exists w\in\{x,y,z\}\quad
\forall t\in\{x,y,z\},\qquad w\star t=t\star w=w.
$$

The rule uses equality and a table. There is no primitive comparison, magnitude or coordinate. [Choice.lean](Choice.lean) has no imports.

## What the rule forces

The triple $(x,y,y)$ says that $x\star y$ and $y\star x$ select the same member of the pair. Draw an arrow from that member to the other when they differ. The triple of three distinct entries excludes a directed triangle. If $x$ wins against $y$ and $y$ wins against $z$, then $z$ cannot win against $x$. The result is a total order with $x\preceq y$ defined by $x\star y=x$.

Conversely, every linear order satisfies this rule by selecting its earlier member. The rule is exactly an encoding of order by choices. If one starts directly with oriented edges, the entire restriction is **no directed triangle**.

## From the table to Obelisk

In a finite nonempty table, call the label that wins against all labels $A$. Use the last label as the cutoff for a table of admissible levels. The axiom does not decide how many labels there are. Every model on a fixed finite number of labels is the same up to relabeling.

Each ordered pair $(x,y)$ names a position in a meridian. Its two setpoints are the diagonal entries $(x,x)$ and $(y,y)$. Below the apex plane, $x\ne A$.

| First label ↓ / second label → | A | b | c |
|---|---|---|---|
| **A** | Apex | Outside the two fields | Outside the two fields |
| **b** | Interior | Boundary | Strict exterior cell |
| **c** | Interior | Interior | Boundary |

Here $A$ wins against both other labels and $b$ wins against $c$. Three labels are the smallest example with a strict exterior cell. The pair $(b,c)$ and its reversal $(c,b)$ share the same two setpoints in opposite order. The boundary is exactly where reversing the pair changes nothing, with the apex distinguished separately. The cell table determines which label wins every comparison below the apex.

On a table of $n$ labels including the apex there are $n-1$ lateral boundary positions, $\binom{n-1}{2}$ strict exterior cells, and $\binom n2$ interior positions. Thus the cells including the boundary and the interior have equal counts. To include exterior sites beyond the admissible levels one must designate a cutoff inside a larger table.

[Incidence.lean](Incidence.lean) compares the table with the project's locked predicates under any order-preserving, injective assignment of the labels that sends the first label and the cutoff to the two designated bounds. Spacing is irrelevant. The table represents a finite meridian. It does not select a continuum, connections between meridians or a physical dynamics.

## The two applications can leave different marks

Choose an edge and mark one of its endpoints. The two orientations and two choices of mark give four possibilities. Define $X$ to reverse the ordering, $N$ to move the mark to the other endpoint, and $Z$ to move the mark only when the first endpoint wins. These are derived permutations of the flags of one edge. The mark is an additional record of an endpoint of that same edge.

On $(b,c)$ with $b$ marked, doing $Z$ then $X$ leaves $(c,b)$ with $c$ marked. Doing $X$ then $Z$ leaves $(c,b)$ with $b$ marked. [The flag proof](Choice.lean#L138-L167) gives $XZ=NZX$ and $(XZ)^2=N$ for every edge and either mark. This is a permutation calculation. The conditional recording convention is a construction. No quantum probability or sign is assumed.

## Verification

[Lean log](verification.log) · [Exhaustive check](enumerate.py) · [Counts](enumeration.log)

Run `./check.sh` from this directory, optionally passing a built Obelisk v6 checkout path. Run `python3 enumerate.py` to check every labeled orientation through six labels. Exactly 720 out of 32,768 six-label orientations pass. These finite checks illustrate the general proof.
