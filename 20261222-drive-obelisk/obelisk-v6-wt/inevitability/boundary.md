# One final connection

Start with a graph on which the [three-message experiment](README.md) already works. Even give the solver a working code. For two vertices $r,s$, can a different perfect code make their relative phases unequal? Equivalently, does a third message remain possible when **one additional edge** joins them?

This is a design question. Adding an edge adds one triple and an input, and changes the equal splitting at its endpoints. The final graph is compiled into the channel anew. The observable in this section is the existence of a perfect three-message code after that operation. It does not ask for the old amplitudes to stay fixed or for an already prepared state to be recovered.

## The exact reduction

Use an unpinned triangle of vertices $r,t,b$. Every proper three-coloring gives these distinct colors, so call them false, true and spare in this order. Restrict a Boolean vertex to false or true by joining it to $b$. Create both signs of a variable by joining two such vertices to each other. Make a switch $s,\bar s$ the same way. No absolute colors or numerical phases enter the instance.

For three Boolean inputs $a,b',c$, use a fresh triangle with its three corners respectively joined to those inputs. It can be colored exactly when the inputs are **not all equal**. Unanimity forbids one color at all corners. Otherwise give the minority corner the majority input color and split the remaining colors between the other two corners. Write $T$ for this construction. Repeated input names cause no problem.

For each clause with signed literals $a,b',c$, create two fresh Boolean pairs $u,\bar u$ and $v,\bar v$ and use

$$
T(\bar s,a,u),\qquad T(\bar u,b',v),\qquad T(\bar v,c,r).
$$

This extends exactly when $\neg s\lor a\lor b'\lor c$ is true. If $s$ is true and all literals are false, $u$ then $v$ are forced true and the last triple fails. Otherwise set $u=\neg(\neg s\lor a)$ and $v=\neg(\neg u\lor b')$. The last triple succeeds. For a formula $F$ with $k$ occurring variables and $m$ clauses, the connected simple graph $G_F$ has $5+2k+13m$ vertices and $6+3k+24m$ edges. All clauses share the original variables and switch. Their internal vertices are fresh.

$$
\boxed{\text{The switch position extends}\quad\Longleftrightarrow\quad
       s=\mathrm{false}\ \lor\ F\text{ is satisfiable}.}
$$

The fallback sets $s$ and all variables false and uses the explicit choices above. It works on **every** input formula. Reading off the values of the variables from any successful coloring with $s$ true gives a satisfying assignment. The [Lean file](Inevitable.lean) checks this law for arbitrary lists of signed clauses in the local extension semantics. The [graph compiler](switch.py) constructs all actual edges. Its [replay](switch.log) tests each of 4,161 formulas both before and after the two possible added edges, individually and together.

| What one asks about $G_F$ | Exact answer |
|---|---|
| Is there already a perfect triple of messages? | Always, with an explicit code |
| Can $L_{rs}$ differ from 1? | Exactly when $F$ is satisfiable |
| Does adding the edge $rs$ preserve the possibility of three messages? | Exactly when $F$ is satisfiable |
| Is $L_{rs}=1$ inevitable over all perfect codes? | Exactly when $F$ is unsatisfiable |
| With boundary $(r,\bar s)$, can one delete an added edge $r\bar s$ without changing any future answer? | Exactly when $F$ is unsatisfiable |

For the last line, the added edge forces $s$ false. Removing it adds the equal-color possibility for $r,\bar s$ exactly when $F$ has a witness. The next section proves that this possibility is detectable.

[3-SAT is NP-complete](https://theory.stanford.edu/~trevisan/notes/complexitynotes01.pdf#page=14). A coloring is a polynomially checkable certificate, including for a counterexample to inevitability. Thus three-message feasibility and the existence of a counterexample are NP-complete. The universal question is coNP-complete even on these supplied feasible instances. A polynomial-time procedure for either answer decides 3-SAT, by negating the answer where necessary. Assuming $\mathrm P=\mathrm{NP}$, decide existence and recover a witness by fixing one color at a time, keeping only prefixes that can extend. This outputs an exact symbolic code using cube roots and the degree weights. The reasoning uses no search over real numbers.

The same proof works for an arbitrary polynomial-time verifier on an instance and a polynomial-length witness. The usual circuit simulation records the bits of each successive computation step and the Boolean operations updating them. The number of steps and bits per step are polynomial. Encode each constant-fan-in Boolean gate by excluding the inconsistent local truth-table rows, with at most three literals for a binary gate and its output. Assert acceptance and the fixed input bits. Repeat literals to pad short clauses. The other bits are private variables. This gives the claimed uniform construction.

## What a boundary has to keep

A graph interior $G$ exposes a fixed ordered list of $n\ge1$ distinct vertices. Its other vertices are private. Retain exactly

$$
R_G=\{x\in\{0,1,2\}^n:\ x\text{ extends to a proper three-coloring of }G\}.
$$

The set is unchanged under a common permutation of the three colors. Equivalently its elements can be stored as partitions of the boundary into at most three classes of equal phase. A single chosen coloring need not list all the possibilities.

Glue interiors by identifying matching boundary names, using fresh private names. Eliminate a name from the interface by existentially quantifying its color. Parallel copies of an edge can be merged. We consider finite simple graphs and keep the final system connected. Components can always be connected by fresh two-edge paths, since the middle color can avoid both endpoints. This changes no allowed endpoint tuples.

**Replacement theorem.** Two interiors give the same three-message answer under every continuation exactly when $R_G=R_{G'}$.

Agreement suffices because shared variables must agree and private variables can be chosen independently. For necessity take a tuple $x$ in the difference. Add a new palette triangle. Join each exposed vertex to the two palette vertices other than the one indexed by its value in $x$. This continuation has $2n+3$ edges and permits exactly the common relabellings of $x$. It separates the interiors. The theorem makes $R_G$ a complete invariant. Any other exact reusable record must distinguish every pair of different relations.

**Smallest failure of pairwise summaries.** Expose three vertices. In one graph all touch the same private center. In another connect the first to the second and the second to the third by two paths of length two with different private centers. Each pair admits all nine ordered assignments in both graphs. The first relation has 21 tuples and the second has 27. Adding the triangle on the exposed vertices defeats the first graph and succeeds on the second. The difference is whether the three inputs may be different simultaneously.

## How far minimization goes if P equals NP

On explicit graphs, testing $R_G\subseteq R_{G'}$ has the form

$$
\forall x\ \forall u\ \exists v\quad
   \bigl[\neg\mathrm{Color}_G(x,u)\ \lor\ \mathrm{Color}_{G'}(x,v)\bigr].
$$

Here $u,v$ are the private colors. All strings are polynomially bounded and the inner predicate checks edges. Test both directions for equality. If $\mathrm P=\mathrm{NP}$, eliminate the innermost existential block by a polynomial decision algorithm and universal blocks by complementing existential decisions. A fixed number of repetitions remains polynomial. This is the [polynomial hierarchy collapse](https://www.cse.iitb.ac.in/~rgurjar/CS760-2024/Lectures/lec11.pdf#page=2).

To minimize, number the boundary vertices first in their given order. Among connected simple graphs with at least one edge and that boundary, choose one with a minimum edge count, then a minimum vertex count, then the lexicographically least upper triangle of the adjacency matrix. A graph with $e$ edges has at most $e+1$ vertices under these conditions. Search only up to the input edge count since the original graph itself qualifies. At each stage ask whether an equivalent graph exists with the proposed counts or prefix. This adds one polynomial-length existential choice over the equality test. Under the same hypothesis the search is polynomial. Fix successive bits using these answers.

This yields a **canonical minimum** in a specified language and cost model. Two inputs with the same boundary semantics have the same selected graph. One can instead ask for the smallest subgraph of the given input with the same behavior, by guessing only permitted deletions. That answer can depend on the original presentation. Neither search measures the cost of arbitrary quantum hardware.

The converse already follows from two boundary names. Expose $r,s$ in $G_F$. If $F$ is satisfiable then $R$ is all nine pairs. If it is unsatisfiable then $R$ is the three equal pairs. Equality with a length-two path distinguishes these cases. A compiler can even be queried just for the minimum edge count.

* All nine pairs need **two edges**. A length-two path works and a single edge excludes equality.
* Exactly the equal pairs need **five edges**. Use two adjacent private vertices joined to both ports, the graph $K_4$ with the port edge omitted. For a lower bound, a path of length at least two permits arbitrary endpoint colors, so a tree cannot force equality. With at most four edges, the other connected simple possibilities containing a cycle are a triangle, a triangle with a pendant edge, or a four-cycle. A triangle forces distinctness, a leaf can avoid any one extra color, and opposite corners of a square may differ. None forces equality.

Thus assuming $\mathrm P=\mathrm{NP}$ one can replace an arbitrarily large instance here by either two or five edges in polynomial time. Knowing which size is necessary for every instance is already as powerful as deciding 3-SAT.

## What even unlimited computation cannot compress away

All sets of three-color patterns invariant under a common color permutation actually occur. The following construction proves this without assuming a bound on the size of the interior.

Use a private palette triangle with colors $0,1,2$. For any unrestricted public input $x$, produce a Boolean $y$ equal to 0 exactly when $x=0$. Join $y$ to the spare vertex 2. Add one private neighbor of the three vertices $x,y,2$ and a second private neighbor of $x,y,1$. A neighbor exists precisely when those three colors omit at least one color. The surviving $(x,y)$ pairs are $(0,0),(1,1),(2,1)$. This is [checked in Lean](Inevitable.lean). Interchanging the first two palette roles and using the opposite Boolean if needed also tests $x=1$. Two bits now describe each input.

Write the desired table on these bits as Boolean clauses, excluding one forbidden word at a time. Split long clauses with fresh binary variables using
$$
A\lor B\ \Longleftrightarrow\ \exists t\ [(A\lor t)\land(\neg t\lor B)]
$$
for disjunctions $A,B$. Pad short clauses by repetition. Use the previous clause construction with the switch constrained true. An empty target can also be realized by attaching $K_4$. Allowing any coloring of the private palette takes the union over permutations. That leaves precisely the target because it was invariant. Use harmless paths if connectivity is needed.

Count colorings up to relabelling. For $n\ge1$, the three constant tuples give one orbit. Each of the other $3^n-3$ tuples has six distinct relabellings. Therefore
$$
B_n=1+\frac{3^n-3}{6}=\frac{3^n+3}{6},\qquad
\#\{\text{different future behaviors}\}=2^{B_n}.
$$

An exact self-contained summary requires at least $B_n$ bits in the worst case, even allowing variable-length binary strings, since there are only $2^{B_n}-1$ strings shorter than $B_n$. A table with one bit per orbit attains it. For 10 exposed inputs this gives **9,842 bits**. The worst case permits very large interiors. It is not a lower bound on every individual instance or on the runtime of answering one question.

The cut is sharp. If all vertices are public, the $\binom n2$ adjacency bits already suffice to store the graph. With arbitrary private vertices, eliminating the interior may leave an exponentially large set of independent answers on the same boundary. Even all proper projections can lose the one comparison that matters. For $n\ge2$ the full relation and the relation excluding the three constant tuples agree on every proper subset of inputs, yet a continuation requiring equality of all inputs separates them.

The algebra, the algorithm and the information bound now have distinct roles. Orthogonality forces equal magnitudes. The complexity hypothesis would let us decide exactly which differences still matter and synthesize a smallest replacement. The number of possible future answers fixes how much information any universally valid record must be able to carry.
