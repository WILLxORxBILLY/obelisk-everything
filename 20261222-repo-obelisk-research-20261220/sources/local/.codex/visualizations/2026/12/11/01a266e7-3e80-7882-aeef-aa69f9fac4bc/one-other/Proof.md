# One exchange, one triple test, and P versus NP

**Obelisk · 11 December 2026 · Written argument and Lean verification**

## What is being equated?

Use the inhabited one-exchange law from the Obelisk workspace, one-law/Other.lean, definition OneLaw.Law.

$$
\forall x,y\in B,\qquad s(x)=y\iff x\ne y.
$$

For any $a\in B$, $s(a)\ne a$, every $b\ne a$ equals $s(a)$, and $s(s(a))=a$. Thus there are exactly two values and the operation exchanges them. This law has the explicit model Boolean negation. A different law in the pairing work says only $s^2=1$ and $s(x)\ne x$. It permits many disjoint pairs. Section 4 handles it too.

Use one test on three entries. It asks whether at least one pair exhibits the exchange.

$$
T(x,y,z)\quad\Longleftrightarrow\quad
s(x)=y\ \lor\ s(y)=z\ \lor\ s(z)=x.
$$

A finite input lists triples of variable names. Repetition is allowed. Every occurrence of the same name must receive the same value. No value is named or pinned. Does one simultaneous assignment pass every triple?

**Theorem.** A uniform deterministic polynomial-time procedure deciding every such input exists if and only if $\mathrm P=\mathrm{NP}$. No matching distances, numerical thresholds, coordinate spaces, graph weights, or physical dynamics appear in the input. The construction of a finite list, the test, the existential assignment question and the computational cost model are explicitly additional to the law.

## 1. Proof by compiling arbitrary 3-SAT formulas

On two values, $T$ means that the entries are not all equal. In particular $T(p,p,q)$ requires $q=s(p)$. A certificate consists of one bit per name. Checking every triple is polynomial time.

Create one shared reference name $r$. Interpret equal to $r$ as false and different from $r$ as true. Either orientation is allowed. For every Boolean variable use two names $p,\bar p$. A literal names the corresponding one. Write $\ell_1,\ell_2,\ell_3$ for the names of the three literals of a clause.

For each clause output six triples.

* For each of the three underlying variables output $T(p,p,\bar p)$. Repeating a constraint is harmless.
* Use auxiliary names $u,\bar u$ and output $T(u,u,\bar u)$.
* Output $T(\ell_1,\ell_2,u)$ and $T(\bar u,\ell_3,r)$.

If $\ell_1$ and $\ell_2$ both have the reference value, the first of the last two tests forces $u$ away from the reference. Thus $\bar u=r$ and the last test forces $\ell_3\ne r$. Otherwise the original clause already has a true literal. This recovers a satisfying assignment from every valid labeling.

Conversely, take a satisfying assignment, choose either reference value and set $u=\neg(\ell_1\lor\ell_2)$ in that orientation. The first test holds in all four cases. The last one holds because either $\bar u$ or $\ell_3$ is true. The Lean implementation keys the two auxiliary names by the ordered clause itself. Repeated identical clauses share the same witness consistently.

A formula with $m$ clauses produces exactly $6m$ tests. With literal indices written in binary, the compiler copies each index a bounded number of times, using fixed tags and an unambiguous encoding. This is polynomial in bit length, including with a shared table of compact variable identifiers.

By [the standard NP-completeness theorem for 3-SAT](https://theory.stanford.edu/~trevisan/notes/complexitynotes01.pdf), a polynomial-time decision procedure for the output gives $\mathrm P=\mathrm{NP}$. Conversely the certificate check puts this decision problem in NP, so $\mathrm P=\mathrm{NP}$ gives such a procedure. This proves the displayed equivalence. The reduction is an explicit version of the classical Not-All-Equal SAT construction.

## 2. Exactly where the difficulty enters

Consider a single fixed predicate on ordered triples of the two values, unchanged by exchanging both value names everywhere. Use that same predicate in every constraint. Variables may repeat. There are no constants, no other relations and no independently negated arguments. There are four input orbits, represented by 000, 100, 010 and 001. Thus there are 16 predicates.

| Accepted orbits | Number of predicates | Algorithm or reduction |
|---|---:|---|
| Includes 000 | 8 | Give all names the same value. |
| None | 1 | Accept precisely the empty constraint list. |
| One of the three unequal patterns, excluding 000 | 3 | Each test specifies one equality and one inequality. |
| Two unequal patterns, excluding 000 | 3 | Each test specifies exactly one inequality. |
| All three unequal patterns, excluding 000 | 1 | The exchange test above, NP-complete. |

For the six equality/inequality cases, mark each equation by its required parity 0 or 1. In each connected component assign one variable arbitrarily, propagate parity across the edges and reject precisely if a variable is forced to take opposite values. Reversing a component's initial value reverses all values in it, so it cannot repair a conflict. The algorithm is linear in the number of names and constraints with indexed adjacency lists. Unary or binary exchange-invariant predicates only give constants, equality or inequality.

Thus the other 15 cases have direct efficient algorithms. Saying that the sixteenth case is NP-complete does not prove that it lacks an efficient algorithm. This is a small explicit instance of [Schaefer's Boolean constraint classification](https://www.sciencedirect.com/science/article/pii/S0022000008001141).

If permuting the three argument positions must also preserve the predicate, the three unequal patterns become one orbit. Of the four remaining tests, exactly one accepts some input while rejecting unanimous inputs. It is $T$. Symmetry alone does not require accepting a nonunanimous input or rejecting unanimous ones.

## 3. Why the bare axiom is different

The law has a concrete two-element model. Existence of this model is already proved. A derivation equating that existence to $\mathrm P=\mathrm{NP}$ would immediately settle the latter. Conversely a universal claim about the truth of the law for every unary operation cannot express the complexity question either. Boolean negation satisfies it and the identity on the same carrier violates it, while the external decision question stays fixed. The proven equivalence quantifies over algorithms and all finite inputs built using the law.

## 4. General perfect combinations

For a nonempty finite carrier with a fixed-point-free involution, assign opposite Boolean colors to the ends of each pair. Every valid test has a pair with opposite colors, giving a Boolean solution. Conversely choose any one pair and interpret a Boolean solution entirely on it. This proves that adding available pairs changes no feasibility answers for this test. The orientation is only used in the proof. The Lean theorem matchingReduction takes a reversing coloring as a hypothesis. Its existence in the finite setting follows by orienting each disjoint pair.

## 5. What was checked

Run `lean OneOther.lean` in this folder with Lean 4.36.0. Only Std is imported. No repository build is required.

- OneOther.reduction proves semantic equivalence for every list of signed three-literal clauses and every inhabited model of the law.
- OneOther.size proves the exact output list length.
- OneOther.matchingReduction proves the generalization just described given an orientation.
- OneOther.allPatterns, constantCase and tableCases verify coverage and the case identities for the 16 predicates.
- The polynomial cost accounting, complexity-class definitions, 3-SAT completeness, propagation algorithm and counting argument are written mathematics. They are outside the Lean formalization.

The log records dependencies reported by Lean. The Obelisk law is an explicit hypothesis. No proof of P = NP or P ≠ NP is claimed.
