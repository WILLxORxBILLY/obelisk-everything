# 22F · The joint price and a uniform obstruction from denial

[Program theorem](Joint.lean) · [Dependencies](Joint.log) · [Clean build](rebuild.log) · [Denial data](denial.json) · [Native anchor](Anchor.obl)

## 1. What is forced

**Cut.** For each attained signed state and each offered action, take one row. A signal is a binary column over these rows. R is the linear span of the supplied input wires and a unit if declared. O is the span of the required output columns. Write $T=R+O$. Any output known in advance to be a free linear combination costs no extra product. A unit belongs in the raw span only when justified. All named `change` nodes count once and may be shared even between different output fields. The context, equality of named rows and what an offer means follow the [historical procedure](https://github.com/WILLxORxBILLY/obelisk-everything/blob/6ada58e91a7b0c9b9e83351e1808f03d4d7f56a4/algorithm-20261223/ALGORITHM.md#41-the-protocol), [Blueprint 25](https://github.com/WILLxORxBILLY/obelisk-everything/blob/89b0c458b87620048ef282efb66c466da6ee318d/new/blueprint-derive/REPORT-25.md) and [Report 21](../../closure21/PREFIX.md). All theorems here are new derivations in adjacent mathematics. There is no extra native instruction.

**Exact joint price.** For any bank W containing T, test the following property.

> For every intermediate subspace K with $R\subseteq K\subsetneq W$, two columns in K have pointwise product in $W\setminus K$.

The least price equals the least $\dim W-\dim R$ over the passing banks. No passing bank means no program. This condition quantifies over subspaces, without giving the expression a list of instructions or a row lookup. [Lean](Joint.lean) proves the exact budget version as `price` and `extra` for an arbitrary binary paid operation, specialized here to pointwise Boolean multiplication. In particular the joint rank lower bound $d=\dim T-\dim R$ is attained exactly when T itself passes.

Proof. Flatten any acyclic shared expression in topological order. Free wires are in the current span. A paid node adds at most one dimension. Conversely each step of `Run` names such a product of two available linear combinations. The first paid gate of a successful run leaving K must have both operands in K, proving necessity for its final bank. If W passes, any productive gate staying in W can be used at each step. The dimension rises by one and no intermediate bank can get stuck. The proof gives $\dim W-\dim R$ gates, even allowing arbitrary intermediate products that a later output drops. These are `Run.escape`, `Run.bound`, `Grows.complete`, `endpoint` and `tight`.

**Exact branching above rank.** Grow K from R inside T while possible. If K stops strictly below T, every successful program has a first product outside K. That product must be outside T. Hence the budget test is a disjunction over products $xy\notin T$ with $x,y\in K$. In the corresponding child *enlarge the required bank* to $T+\langle xy\rangle$ and start again from R with the same total gate budget. Giving the child the new product as an input would invalidate the lower bound. This restart works with any stuck K. The remaining excess over rank decreases by one. Equal cosets give identical children. At zero excess a stuck bank rejects. See `restart`, `same_coset` and `search`. This is a finite certificate procedure for explicit finite binary domains. No polynomial time claim is made about enumeration.

**Symmetries.** If both raw spans agree and both joint spans agree, every budget is preserved. Thus simultaneous invertible affine relabelings of the private bits preserve price whenever their offsets are available in both directions. For example, a fixed invertible binary matrix on those bits plus a linear combination of grade bits and one works at both cuts if current grade and a unit are available as inputs and the same next-grade bits are required outputs. Lean `affine_price` includes arbitrary unchanged input and output fields. A signal map commuting with the paid operation can also transport a witness if the raw bank maps into the new raw bank and the new demand can be linearly generated from the image and new raw bank. This includes pullback along row permutations. For branching, a symmetry preserving R and T in both directions may take a new product into another modulo T. Only one representative then needs to be tested, by applying `orbit` forward and backward. These statements allow no free grade-dependent permutation of the private labels.

## 2. What is supplied

**Concrete contract.** Use the 231 first-appearance prefixes of the 44 signed words in [the terminal ledger](../../closure21/transfer/data.json), grouped by equality of completing suffixes with attached final signs. There are 85 nonempty residuals. The cases for updating are their 425 pairs with offers A through E. A denied offer reports denial and holds the entire state. The 116 successful offers include the stationary grade-preserving commitments of E. The committed action graph is rooted, since each prefix is obtainable by committed letters. Every commitment raises length by one, and a residual determines that length. The root and AA have the same grade 128 yet only the root permits A. On grade 128 and offer A, acceptance is Both. The [prefix source](../../closure21/prefix.json) fixes all indices.

Give the controller grade, an arbitrary four-bit private label distinguishing residuals within each grade and all five one-hot offer coordinates. The latter span a unit. Equivalently use the four independent paid-actor parities in place of the eight grade bits since grade is 128 XOR their linear combination with independent actor grades 36,96,67,99. No viability bit, index or other signal is supplied. Require next grade, next private label and acceptance jointly on every row. The two terminal columns, when requested, are the positive and negative point indicators, equivalently finish and the negative indicator zero off terminals. The same convention applies after the offer. Neither an undefined sign nor spare encodings used as extra reachable states are part of the test.

Grade 128 has fifteen distinct states. This forces the four bits even before the product question. Exactly two terminal states occur, both there. On that grade offer B always denies, so it also gives a direct native check of terminal outputs on held states. [Anchor.obl](Anchor.obl) starts from the blank observation of that slice. Positive membership is Both. A finished flag still gives Both for sign on its true fibre. The pair of flags constructed below forces the complete joint answer. Since all rows deny B, the slice itself repeats unchanged under B. The full continuation problem includes all offers.

The obstruction below assumes a Boolean interface. Exposing other sensor functions, granting an offer-dependent dispatch to different programs, ignoring refusal outputs, or limiting the required domain can alter the price. These calculations price formation from supplied data. They do not authorize an offer, make a sensor history authentic or show an end-to-end timing cost.

## 3. Exact minimum repair and exclusion

### 3.1 · The rank gain depends on at most one relation

Let U be the state-only span of unit, grade and private label. Unit and grade have rank five. The private coordinates add four dimensions since a nonzero combination cannot be constant on fifteen distinct four-bit names. Thus $\dim U=9$ and $\dim R=13$ after the offer bits. Let P be the two-dimensional span of terminal indicators. It meets U trivially. An affine function of the private label on grade 128 cannot be supported on only those two rows, since a nonzero affine function on the four-cube has weight at least eight. Write C and N for whether the two terminal indicators are demanded currently and next, respectively, each zero or one.

Define $\varepsilon=1$ exactly if the parity of the prefix length belongs to U, enlarged by P only if **both** terminal pairs are required. Then for every allowed four-bit naming the joint rank gain is

$$
 d=9+2C+2N-\varepsilon.
$$

To see this, discard redundant copies of grade first, leaving four independent next-grade bits modulo constants. Together with next private bits, acceptance and the terminal pairs, there are $9+2C+2N$ candidate new columns. A linear dependence modulo R has the form

$$
 L(x')+p(x')+q(x)+e\,\mathrm{accept}=r(x)+b(a)
$$

where L is a linear combination of the eight next coordinate bits as a state function, p and q are the requested terminal combinations or zero, $r\in U$ and b is a function of the offer. A terminal state denies every action, forcing b constant. Each state denies at least one offer, so $p+q\in U$ and therefore $p=q$. Absorb the constant into r. Subtract the denial equation from each successful one. The difference of $L+p$ on each edge is exactly e. Reachability from the root makes $L+p$ a constant plus e times depth parity. For e zero the relation is trivial by independence. For e one there is exactly one relation if the parity condition holds, and none otherwise. Conversely that parity representation gives the relation, using the same terminal combination at both times when needed. This proves the formula.

The [direct checks](denial.py) recover both possibilities. The [Report 21 labels](../../closure21/PREFIX.md) have $\varepsilon=0$ even with both terminal pairs. Grouping by grade and length parity leaves buckets of size at most eight. Use parity as low bit and the ordinal within that bucket for the top three. This gives $\varepsilon=1$ even without terminal outputs. It is a test of possible labels, with no assumption of an inexpensive loader for those labels.

### 3.2 · Every four-bit labeling misses the rank price

Let Q consist of the degree-at-most-two functions in the raw input bits, restricted to the 425 admitted rows. **For every encoding in this contract,**
$$T\cap Q=R.$$

1. Each element of T can be written as a raw signal plus a terminal combination plus a residual vanishing on denials. Indeed next state equals current state on denial. Take any element of $T\cap Q$ and subtract this raw signal, obtaining a quadratic f whose denial values are the terminal combination.
2. Restrict to grade 128 and offer B. These rows all deny. The quadratic in four private bits vanishes on thirteen points, leaving at most two terminal points and one unused name. Any nonzero quadratic on this cube has weight at least four. Thus the terminal combination vanishes, and f is zero on all denials. The weight bound follows by choosing a highest monomial of degree j and taking all j differences. The result is one, so every slice varying those j coordinates has at least one nonzero value. This gives $2^{4-j}$.
3. On any two offers the difference of f is affine in the state bits, since pure state quadratics cancel. Compare each offer to B on grade 128. The five acceptance counts there are $5,0,5,0,4$. Each difference is nonzero on at most five attained names, hence zero identically by the affine weight bound eight, even allowing one missing name. Consequently the private coefficients in every offer difference vanish globally. Offer differences now have only grade-affine terms.
4. At every pair of offers denied on a common state the difference is zero. For each triple $(x,a,b)$ of a state and two distinct offers, the corresponding equation on five grade-affine forms has the augmented grade vector in blocks a and b and zero elsewhere. The [twenty-row certificate](denial.json) consists of triples with both offers denied. Its rank is twenty, the entire possible difference rank $(5-1)\cdot5$. [The checker](denial.log) replays all 425 such triples and all 850 unrestricted triples. Thus all offer differences vanish. Since each state has a denial, f vanishes everywhere.

The reverse inclusion is immediate. This is an obstruction for *arbitrary* grade-dependent assignments of the fifteen and smaller sets of private names. It does not search a preferred encoding. Lean `denial_cut` proves the abstract deduction from the denial representation, the two slice tests, the removal of the private coefficients and the final agreement test. The derivation of those hypotheses for this bank is written mathematics plus finite rank and weight checks. Lean `strict_lower` applies the resulting trap, since the first product of two raw signals is quadratic.

| Terminal outputs in addition to decision and updated state | Minimum rank gain over recodings | Necessary gates for every recoding | Necessary gates on Report 21 labels |
|---|---:|---:|---:|
| Neither | 8 | 9 | 10 |
| Current only | 10 | 11 | 12 |
| Next only | 10 | 11 | 12 |
| Both | 12 | 13 | 14 |

Only the rank column is a minimum. The gate columns are certified **lower bounds**. The proof also applies to any other such support with the same incidence hypotheses. On a larger private cube the relevant tests are that the anchor grade's nonterminal codes exceed three quarters of the cube, that the common denials with its universally denied reference action cover more than half for each action, and that the equations from commonly denied offer pairs span all grade-affine differences. The number of labels alone cannot ensure this incidence property.

### 3.3 · A sharp subproblem at every width

Restrict to the always-denied B offer of grade 128. With a unit, the exact joint price for the two terminal indicators is **three**. This holds under every four-bit encoding. More generally on a d-bit cube with exactly one missing point h and two distinct designated points u,v, the price for their two indicators is $d-1$ for $d\ge3$.

Every nonzero combination of the two outputs is supported on one or two attained points. A polynomial through degree $d-2$ on the full cube has weight zero or at least four, so no such combination extends at that degree even using the missing point. The first $d-3$ paid wires have degree at most $d-2$. To see the general degree bound, treat earlier products as variables, start from a linear output, then eliminate product variables in reverse order. After multilinear reduction each substitution increases degree by at most one per term. Thus beyond the first $d-3$ products at least two more independent directions are necessary. For attainment use affine coordinates sending h to zero, u and v to the first two unit vectors. Multiply the negations of the last $d-2$ coordinates for a common test. Multiply it separately by the negation of the second and by the negation of the first coordinate. Each output marks its desired point and the absent one. Cost $d-3+2=d-1$. Duplicating fields by including current and next terminal flags costs nothing extra on this held slice.

[anchor.py](anchor.py) checks all 3,360 ordered choices of h,u,v at d four. [The native program](Anchor.obl) implements the actual missing name 3 and terminal names 8,11. Every original judgment and its failed reversal are retained in [the receipt](anchor.json). This restricted price is not added to the global bound, since gates may be shared.

## 4. Remaining reduction and replay

It remains to exclude or realize each possible excess over rank on the **full** 425-row service. The first branching test rules out no program merely for a poor choice of its first instruction. The symmetry result prices already given equivalences. It does not select a representative from a symmetric orbit by itself.

With the parent environment, run in this directory with absolute paths.

```bash
set -o pipefail
python3 -IB verify.py "$M" | diff -u rebuild.log -
python3 -IB denial.py | diff -u denial.log -
python3 -IB anchor.py "$BIN" | diff -u anchor.log -
```

The Lean rebuild checks 25 dependency reports in a temporary directory, admitting only propositional extensionality, classical choice and quotient soundness. The finite script recomputes the graph, degree weights, rank certificate and two explicit charts. The native test checks ten judgments and reverses all ten at fixed inputs. Compiler correctness, host effects and physical provenance are outside the Lean statements.
