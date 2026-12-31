# When a finite preservation test actually produces wires

[Term proofs](Terms.lean) · [Paid proofs](Pad.lean) · [Native and independent checks](audit.py) · [Data](data.json)

## 1 · The exact obstruction for a primitive library

At one physical site let $I$ be the actual simultaneous trials, $x_p$ the accessible input columns, and $y_j$ all demanded output columns. Share the assignment of repeated variables. Use a **single** site for all calls of the same decoder. No hidden row index enters $x$. Assume a finite library of total pure Boolean instructions of declared arities, finite acyclic composition, reusable wires and projections. A literal source needs an explicit port or nullary operation. These are permissions for forming expressions. They imply no write event.

**Criterion.** Simultaneous realization at this site is equivalent to the following test on every relation $R\subseteq \{0,1\}^I$ invariant under coordinatewise application of every instruction.

$$
 (\forall p,\ x_p\in R)\quad\Longrightarrow\quad (\forall j,\ y_j\in R).
$$

Induct on expression trees for necessity. For sufficiency choose as relation the actual generated columns. They contain the inputs and are closed by composing the corresponding terms. On a finite support one obtains witnesses by storing the first derivation of each new column. There are at most $2^{|I|}$ distinct columns. This is the elementary finite term interpolation argument from universal algebra. Equality constraints are only some of these invariant relations. [Terms.invariant_iff and joint](Terms.lean) quantify one global code assignment before all sites, invariant tests and output demands. Apply them also to load, joint updates and actual inverses. No independent re-encoding between trials is allowed. This test is exact for unrestricted term size. It grants neither scratch-free in-place operation nor arbitrary fanout in a different device model.

**A sharp universal test.** For nonempty input panels, every [F15](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) judgment on every finite trial family admits such a term precisely when the four-row table of NAND on the two projection wires does. It is an instance of the desired property. Conversely substitute arbitrary wires in its term, obtaining negation, conjunction, disjunction and constants. Filter a positive row against every negative row by one distinguishing input at a time, then take the union over positives. This also works on a fixed domain whenever the corresponding column operations and positive starting signals can be generated there. See Terms.finite_filters and complete_iff_nand. Four distinct rows are essential for this uniform test. Affine circuits with a constant realize every request on up to three distinct input vectors, since such vectors are affinely independent over the binary field. They fail NAND on the square.

## 2 · The one missing row of the bare language

Take [D7](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D7/text.md) literally with a nonempty panel, disagreement and [D5](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/D5/text.md) products. Supply no constant. On **exactly** the declared trial set a target has a term iff it respects equal inputs and every all-zero input has target zero.

All terms preserve zero. Conversely each positive row has a true pin. Start the row filter with that pin. Keep a desired one using $uv$, or exclude an unwanted one using $u+uv$. Unite filters using $u+v+uv$. The all-false function is $u+u$. This proves sufficiency with no literal one. A whole panel supports every equality-compatible function exactly when it has no all-zero trial. With no pins and no nullary instruction there is no term even for zero. See Terms.d7_exact, d7_universal and d7_no_pin.

### Exact cost with the historical optimizer

For an arbitrary menu of outputs on one bank append one virtual row with all inputs and outputs zero. If the row already exists, keep the existing obligations as well. This row is an algebraic check on a circuit, never an input at execution. For every budget the following two tests agree.

* Solve the actual trials by shared disagreement and product wires without literals.
* Solve the augmented trials by shared affine and product wires with free constants.

Indeed a bare circuit solves its augmentation. Conversely normalize every wire $w$ in the second circuit by implementing $w^\circ=w+w(0)$. The two bits $u(0),v(0)$ below are compile-time decisions about which wires to add. In particular,

$$
 (uv)^\circ = u^\circ v^\circ+u(0)v^\circ+v(0)u^\circ.
$$

Each product needs only one product after normalization, sharing its result everywhere. Zero wires are formed by a pin added to itself. The added row makes each required output equal its normalized version. [Pad.pad_iff](Pad.lean) proves the exact equivalence for every product count in a shared bank. It does not assert equality of XOR counts or scratch costs. The historical [affine_span and eval_shared_build](../../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/rust/src/dictionary.rs#L1266-L1328) include one automatically. Their truth-mask limit of 64 rows also applies after padding. Larger instances need an equivalent arbitrary-width solver.

### The exact premium for losing one

Let $S$ be the nonempty support of input vectors and suppose $0\notin S$. Let $r$ be the minimum codimension of a linear subspace disjoint from $S$, equivalently the least number of linear forms such that each attained input lights at least one. Then

$$
  \boxed{\text{maximum over output menus of (bare cost minus affine-with-products cost)}=r-1.}
$$

For the lower bound ask only for one. With $k$ bare products choose a linear equation at every step killing the first factor on the joint zero set of all previous products. Such an equation exists because there that factor reduces to a linear form of the pins. Impose one more linear equation killing the final output. These $k+1$ equations have no common zero in $S$. Conversely OR the $r$ chosen linear forms using $r-1$ products. [Pad.unit_iff](Pad.lean) proves the hitting formulation for every $k$. To bound every menu normalize an optimal affine circuit on the unaugmented trials. Synthesize one on the support just once, then add it back at each output whose old zero value was one. This attains the claimed upper bound. For the entire punctured $n$-cube the premium reaches $n-1$. When zero occurs, incompatible outputs are impossible, and compatible ones pay no premium by the padding theorem.

The smallest positive finite premium is witnessed on the three nonzero binary pairs. Any one or two distinct nonzero vectors admit a linear form reading one on each. On the three pairs no such form exists. [ThreeRows.obl](ThreeRows.obl) gets one by a historical zero-product build using an inversion. [Padded.obl](Padded.obl) instead requires one product on the augmented target. The emitted [Bristol block](Padded.bristol) realizes OR without inversion there. [Conflict.obl](Conflict.obl) exposes an incompatible zero demand.

## Replay

Use `bash verify.sh` here with Lean 4.36.0, Python 3.12 and the repository interpreter supplied in `B`. The two Std files print 19 dependencies. The native runner reverses 14 judgments singly. The audit independently simulates all emitted blocks on all four physical inputs and compares exact bare, affine and padded costs on all 624 nonempty partial two-bit to two-bit specifications and all 6,560 nonempty partial three-bit to one-bit specifications. The solver enumerates actual reachable product banks in increasing dimension, sharing each product across all outputs.
