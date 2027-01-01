# 22.2 · Paying for a closed, signed controller

[Source and contract](REPORT.md) · [Rank sweep](sweep/README.md) · [Elimination](proof.py) · [Compiler](synth.py) · [Live design](cad/cut11.obl) · [RTL](cad/cut11.v) · [Bench](execute.py)

## 1. Derive the records before choosing their names

On the live prefix set, write $o,c$ for the masks of letters paid once and twice, $e$ for the E flag and $s$ for paid inversion parity. Bit zero is A. The grade is 128 XOR the actors selected by $o$. The four axes are independent, so $o$ and grade are interconvertible for free given a unit. A legal payment $i$ toggles $o_i$, adds its old value to $c_i$ and adds the parity of higher open letters to $s$. The mandatory marker toggles $e$ only. [Independent generation](model.py) verifies, in both directions, equality of this tuple and equality of **all** signed completion answers. It derives the 85 classes without any assumed names. This tuple is an intermediate mathematical description. No extra counter enters a circuit.

For $h=c+16e+32s$, insist for now on linear private names $Lh$ in four bits. A kernel must avoid the 52 distinct nonzero XOR differences of h within grades. Of the 11 safe vectors only two triples are closed under pairwise sums with zero added. These are exactly the possible kernels. No three-space fits. Here and below rows and masks are binary, written as integers with the least significant bit first.

| Chart | Nonzero kernel | One annihilator basis, in output order |
|---|---|---|
| 0 | 11, 37, 46 | 7, 10, 16, 35 |
| 1 | 14, 37, 43 | 7, 10, 16, 33 |

This is a classification up to output basis. The role-preserving swaps AC and BD act on the *language of commitments*. Recompute the sign under a letter permutation by adding the sum of $o_i o_j$ over inverted pairs. The correction depends only on grade. AC interchanges the two kernels, BD fixes both. [Elimination data](proof.json) includes the induced permutations and tests all five successors, including refusal. This is a symmetry of names and of continuation equivalence. A terminal sign can only change by a correction at $o=0$, hence is fixed. Free implementation of an arbitrary grade correction does **not** follow from the symmetry.

Adjoin chart 2, the literal [Report 21 loader](../closure21/PREFIX.md), independently recomputed on all 231 prefixes. For each chart z we study the names

$$ z^*=U z + f(o),\qquad U\in{\rm GL}(4,2),\quad f:\{10\text{ attained masks}\}\to\mathbb F_2^4. $$

An invertible linear change and an affine grade correction are free in both directions because the interface includes the next grade, the offer bits supply a unit and denial holds both fields. Affine changes also preserve the full quadratic bank. Quotient them out by setting U to identity and f to zero on $0,1,3,4,9$. These five points are affinely independent. Every normalized chart represents $2^{20}$ translations for fixed U. This neither assumes nor proves invariance under a separate private permutation per grade.

## 2. All-size price theorem for a separated final layer

Let X be a nonempty finite state set with an injective state input and A a nonempty set of mutually exclusive offers supplied one-hot. Work over the binary field. Include unit in the state input bank R. For offer a let $Y_a$ be the list of output columns on X, all fields together. Let P be a subspace of state functions the contract additionally requires to be present before dispatch, possibly zero. **Architecture**. Arbitrary shared state-only products come first. Then any number of products of one state function with one offer function, followed by free XOR, including direct state or offer wires. No cascade through mixed gates. State-only uses the unit from the one-hot sum. The mathematical phase split requires no signal containing an unknown offer before that sum.

Define $T=R+P+\sum_a\langle Y_a\rangle$. Subtract a fixed reference offer, then project state columns modulo constants. This gives a tensor D in

$$ (\mathbb F_2^X/\langle1\rangle)\otimes(\mathbb F_2^A/\langle1\rangle)\otimes\mathbb F_2^{\#\text{outputs}}. $$

**Exact price** equals the least state-only product price of T plus binary tensor rank of D. The first summand has the exact escape criterion and finite search in [22F](formal/README.md). The second has finite rank-one decomposition search. No efficiency claim for general discovery is implicit.

*Necessity.* At fixed offer every mixed product is either zero or its state factor. Hence the state bank must span T. Each mixed product contributes at most one simple tensor when its output fanout is collected. State-only and offer-only outputs project to zero.

*Sufficiency.* In a shortest tensor decomposition all state factors belong to the state flattening space. Indeed project onto this space along a complement. Projecting the decomposition preserves D and cannot lower its minimal length. Thus one may use factors there, lifted into T. Each offer factor is a free XOR of indicators. Multiply and fan out. The discrepancy has zero double difference, so it is a sum of an offer-only and a state-only list. The latter can be taken at the reference offer and belongs to T. Both are available. This proof also works for constant outputs and a single offer. Without a required P the formula remains exact, although the first minimization can be hard.

**Executable certificates.** The rank of the span of all offer differences modulo unit lower bounds tensor rank. Here take the hypothetical hold output, computable once the current terminal pair and raw state are present. Factor each offer's difference from hold as a column basis times a fanout matrix. Multiply its basis by the corresponding offer bit. On every emitted design the sum of these five ranks equals the lower bound using actual differences against E. The hypothetical hold is a decomposition choice, never a sixth offer.

For the state bank the lower bound is $\dim T-9$. [Synthesis](synth.py) first admits independent required raw monomials. For left factor x in this bank Q, eliminate the columns $xy\bmod T$ for basis elements y of Q. Each kernel vector supplies a product in T. Add only independent products, stopping at T. Left operands include basis members, linear combinations of open and private bits and a fixed bounded list of bit masks. This last list is a reproducible search order. Failure would leave a gap. For all 14 designs it closes, at depth two or less. Thus every state product earns one necessary dimension. This proof simultaneously certifies the circuit and its lower bound **for the declared P and names**, independent of the search heuristic.

## 3. Exact finite bills

| Names | Required state observations besides input | State rank | State products | Mixed products | Joint minimum |
|---|---|---:|---:|---:|---:|
| Base 0 or 1 | All quadratics | 51 | 42 | 15 | 57 |
| Best shifts of 0 or 1 | All quadratics | 51 | 42 | 14 | 56 |
| Report 21, best at zero shift | All quadratics | 55 | 46 | 24 | 70 |
| `cut11` | Listed monomials only | 39 | 30 | 14 | 44 |
| `thin2`, Report 21 | Listed monomials only | 51 | 42 | 24 | 66 |

[All 14 costs](synth.log) · [All masks](nets.json) · [Shift distributions](sweep/sweep.json) · [Native and feedback results](execute.log)

The sweep tests every one of $3\cdot16^5$ normalized shifts. Each of charts 0 and 1 has exactly two joint minimizers on the full quadratic requirement, with values $8,1,0,9,1$ or $8,1,0,9,9$ at $6,7,12,13,15$. All four are compiled. No other shift reaches the bound. Chart 2 reaches 70 only at normalized zero. This is an exact optimum over the stated union even with arbitrary state-only preprocessing depth. A compilation requiring **all** state functions would spend 76 products there by ordinary span growth, then the same 14 or 24 mixed products. The 85 indicators need never be stored.

For the reduced designs `Q` in [nets.json](nets.json) indexes the lexicographic pairs of the eight bits $(o_0,\ldots,o_3,z^*_0,\ldots,z^*_3)$ from zero. The requirement is membership in the state bank, with any dependencies free. Reverse deletion tries removing each pair, retaining a deletion if synthesis still reaches its own new lower bound. This need not minimize the subset. The 44-product design is chart 1 with shift ending in 1. Its layers have 15,15,14 products, all on paths to returned fields. The last layer has 4,3,4,2,1 products in A–E order. Even if P is dropped this gives an **upper bound** of 44. The 56-product minimum is not a lower bound on this less restricted service. Some compulsory-bank designs retain products unnecessary to the outputs alone.

A shift costs nothing at the zero root since $f(0)=0$. Later shifts are priced inside the actual next-name equations. For arbitrary restart histories one can replay the verified word from root. For Report 21 names one may instead pay exactly one loader product on the declared 45 slot indicators and continue with `thin2`. Thus that two-stage implementation uses $1+66t$ products for t offers, assuming grade already supplied. No one-product random restart is being granted to `cut11`. From blank it uses $44t$, including refused offers. These are costs of fixed straight-line circuits with feedback between calls. They do not price a fused multi-tick program, the origin of raw inputs, storage technology or physical time.

## 4. Exactly three nonlinear layers even after arbitrary grade translations

This result drops both architectural restrictions. At **any size**, a depth-two shared AND/XOR circuit has multilinear degree at most four in its raw bits. For one-hot offers the difference between two restrictions has state degree at most three. Pure state monomials cancel, and every surviving term has spent at least one degree on an offer.

On the 85 rows fix one base chart z. Let D now denote the span of differences against E of just the next grade bits, admission and next terminal pair. These are independent of private naming. Let V contain the span of

* every grade function and every grade function times a single $z_i$,
* every $z_i z_j$ times an affine function of o.

Take exactly this span. For translated coordinates $w=z+f(o)$ every state cubic belongs to V plus the four columns $w_i w_j w_k$ with distinct indices. The invertible U was normalized away. The rank jump from V to V+D is four. If depth two worked, all four translated cubics would therefore have to belong to V+D individually. This is the [Lean dimension squeeze](depth/README.md).

Modulo V+D a translated cubic equals

$$ z_i z_j z_k + f_i z_j z_k + f_j z_i z_k + f_k z_i z_j. $$

Terms involving at least two shifts have fallen into V. Thus the necessary equations are **linear in the same forty unknown bits**. Stack four remainders of length 85. [Exact columns, right sides and dual masks](proof.json) certify the contradiction by one dot product per column. For instance the dual has dot zero against every allowed perturbation and one against the unshifted stack.

| Chart | dim V | dim(V+D) | Shift rank | With right side |
|---|---:|---:|---:|---:|
| 0 | 70 | 74 | 14 | 15 |
| 1 | 70 | 74 | 14 | 15 |
| 2 | 71 | 75 | 10 | 11 |

Conversely on the ten o values the degree-two evaluation rank is ten. A grade indicator therefore has degree at most two. At a fixed grade any private name indicator has degree at most four. Multiply by that grade indicator and a one-hot offer. Each output is a sum of such products of degree at most seven. Expanding and balancing gives depth at most three, without an oracle. This is a finite upper construction for every allowed translation. The depth is thus exactly three throughout the family, including translations not realized by the 14 smaller circuits.

For the unshifted charts the exact **degree** is five, by the full 425-row [profiles](proof.log), which also show two products are always spent outside the joint target directions modulo degree three on those charts. More explicitly the first two products have degree at most three, and the output rank modulo degree three is 12. Hence at least 14 products. At depth ≤2 even unlimited products fail. These degree arguments do not exhaust arbitrary independent permutations of names within grades. For them the [denial theorem](formal/README.md) supplies the uniform 13-product floor.

## 5. Electrical interface and falsification

The physical port names here mean digital signal positions. In [each design](cad/) `x0..7` is grade, `x8..11` private name, `x12..16` a single active A through E offer. The four parity masks extracting o from grade are 4,65,100,101. `y0..11` is the complete updated register, `y12` admission, `y13,14` current completion and negative flag, `y15,16` next completion and negative flag, `y17` denial. Sign is padded zero while unfinished. Grade 128 and private zero initialize every design. No spare code or invalid request is in the theorem.

The compiler converts a paid node into `change` of two XORs expressed with `other`. No transition table is an operand. Each native file separates test labels after the last output. The 18 error columns are forced zero on a nonempty constant fibre. The native test also finds Both and an infeasible fibre, refutes grade-and-offer coverage, proves repaired coverage, checks complement and terminal conditions, then inverts every verdict at fixed evidence. [Receipts](cad/execution.json) include the source digest and checker costs. Each HDL module is just the emitted combinational expression. Its independent Icarus bench initializes, drives complete prefixes by feedback, tries each next offer and compares the entire 18-bit result to the checked native values. The bench's unit delay only orders samples. No timing, power, physical binding or clock-frequency claim follows. All reachable refusals hold the register, so induction extends the one-step theorem to arbitrary finite offer strings, including repeated refusals.
