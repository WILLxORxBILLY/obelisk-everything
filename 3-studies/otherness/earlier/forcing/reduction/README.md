# A single exchange of two records

$$
\boxed{\quad [a+b]+[a-b]\quad\longleftrightarrow\quad[z+Ha]+[z+Hb]\quad}
$$

**Fix any nonempty signed collection $z$ after cancellation.** The same $z$ is used throughout one experiment. This rule fixes every nonconstant real reading up to its baseline and overall scale. After normalization every such reading is the Born transition for the question complementary to $z$.

[Formal rule](Formal.lean#L12) · [Classification of the formal consequences](Formal.lean#L72) · [Equivalence for readings](Key.lean#L46) · [Normalized prediction](Key.lean#L60) · [Original four names](Names.lean)

## How to perform the exchange

Start with the [eight records](../consequences/Quarter.lean) obtained from a pair of partners. Each of two slots contains a singleton or the whole pair. Omit the record with two whole slots. Reversing both slots gives the opposite record. Put any finite collection together, in any order, and cancel opposite copies.

Inside brackets, $a+b$ combines collections and $a-b$ combines $a$ with the joint reversal of $b$. The brackets keep each resulting collection intact. A plus between brackets keeps the two readings separate. This distinction matters because $[a+b]$ need not equal $[a]+[b]$.

The recipe for $H$ is local. Apply it to each record, then combine the results.

* **One whole slot.** Fill it in each possible way and keep both results.
* **Both slots filled.** Erase each in turn to the whole pair. Reverse both resulting records.

Thus $H$ is a fixed construction on the records. There is no table of continuous parameters to choose. [IncidenceH.lean](IncidenceH.lean) checks all marks, including the discarded case. [Records.lean](Records.lean) checks that the recipe commutes with the two original exchanges. [Copies.lean](Copies.lean) and [Shift.lean](Shift.lean) identify it on whole copies and verify that doing it twice gives two copies of the joint reversal.

This is a proposed law at the level of signed collections. The [original one-operator port law](../axiom/README.md) supplies the partner construction given three distinct ports. Passing to signed collections, the filling and erasing prescription, and the displayed equivalence are additional choices. The derivation does not put a metric on ports or establish that the original port law requires this equivalence.

## What the four names give

The following are the canonical whole-number readings [checked in Lean](Names.lean#L21). The row is the label $z$. The column is the preparation. Each opposite pair of columns has total two, so divide the entries by two to read the conditional probabilities for this table.

| $z$ | is | isn't | both | neither |
|---|---:|---:|---:|---:|
| is | 0 | 2 | 1 | 1 |
| isn't | 2 | 0 | 1 | 1 |
| both | 1 | 1 | 0 | 2 |
| neither | 1 | 1 | 2 | 0 |

For example, $z=$ *is* makes *is* indistinguishable from the empty input. It gives the same answer on *both* and *neither*. Their combined reading equals that of *is* together with *isn't*. The rule still distinguishes *is* and *isn't*. In this convention the label selects the answer excluded by the detector.

## Why one equation is enough

Give each bracket an arbitrary real reading $w$. Require that the displayed move preserve the sum. There is no sign, bound, continuity, linearity, known probability, or calibration hypothesis. Write $Q(v)=w(v)-w(0)$ only after imposing the rule.

1. Put both inputs empty. This gives $Q(z)=0$. Put one empty. Then $Q(z+Ha)=2Q(a)$ and $Q(-a)=Q(a)$.
2. Substitute back. Now $Q(a+b)+Q(a-b)=2Q(a)+2Q(b)$. Thus the old quadratic pooling requirement follows. Comparing $a$ and its reversal gives $Q(Ha)=2Q(a)$. [The derivation](Shift.lean#L17) works even for a detector with an offset.
3. The cross term $Q(a+b)-Q(a)-Q(b)$ is separately additive by [polarization](Balance.lean). The group of signed collections is free abelian on four representatives, so the cross term has an ordinary symmetric matrix. Its values follow from integer repetition alone. [Integer.lean](Integer.lean) proves the expansion. No assumption about extending a detector continuously to fractional inputs is necessary.
4. In the representative order of the table the recipe reads $H(a,b,s,t)=(-s-t,t-s,a+b,a-b)$. Imposing $Q(Hv)=2Q(v)$ on a symmetric matrix leaves precisely the four real coefficients of a Hermitian two-by-two matrix. [Copies.lean](Copies.lean) proves necessity and [Equivalence.lean](Equivalence.lean) proves sufficiency and uniqueness of the Hermitian extension.
5. The common shift $z$ forces the matrix to vanish on $z$ and its complex partner. Indeed $Q(z+Hv)=Q(Hv)$ kills the cross term with $Hv$. Applying the same identity a second time kills the cross term with $v$, since $H^2v=-2v$. Thus $Q(v+z)=Q(v)$ for every input. A nonzero Hermitian matrix on two complex components with a nonzero kernel has only the complementary direction left.

The last step is why the shift matters. Omitting it allows every Hermitian score, with an arbitrary additive offset, as [Single.lean](Single.lean) proves. The shared shift removes the need to assume a minimum response and a known certain preparation. It encodes a substantive constraint on the detector.

## The exact theorem

For a proof coordinate system put $c=(s+t)/\sqrt2$, $d=(s-t)/\sqrt2$, and $\psi_v=(a+ic,b+id)$. Write $\Pi(a,b,s,t)=(-b,a,-t,s)$. This signed permutation exchanges the partners in each of the two pairs of names, up to reversal. Its complex image is orthogonal to $\psi_v$. The filling rule becomes multiplication by $i\sqrt2$. These facts are outputs of the representation calculation.

For every nonzero $z$, [Key.lean](Key.lean) proves the equivalence

$$
\begin{aligned}
&\forall a,b,\quad w(a+b)+w(a-b)=w(z+Ha)+w(z+Hb)\\
&\quad\Longleftrightarrow\quad
\exists C\in\mathbb R,\ \forall v,\quad w(v)-w(0)=C\,|\langle\psi_{\Pi z},\psi_v\rangle|^2 .
\end{aligned}
$$

The constant detector is allowed. For a nonconstant detector and nonempty $v$, the denominator below is nonzero. The baseline and gain, including a possible negative gain, cancel exactly.

$$
\frac{Q(v)}{Q(v)+Q(\Pi v)}
=\left|\left\langle\frac{\psi_{\Pi z}}{\|\psi_z\|},
                    \frac{\psi_v}{\|\psi_v\|}\right\rangle\right|^2 .
$$

The equation fixes the normalized prediction. Calling that prediction a physical probability requires interpreting the two complementary readings as the outcomes of a measurement. All preparations used as inputs to the rule are finite signed collections. The real and complex spaces describe their polynomial representation. Access to every point of the continuous sphere, physical sampling, composition and dynamics do not follow here.

## What is forced before choosing a detector

[Formal.lean](Formal.lean) gives a second formulation. Start with formal sums of brackets and impose the move for a fixed $z$. Work in the rational span of the moves, allowing linear combination, additive cancellation and cancellation of common repetitions. Equivalently, denominators can be cleared by repeating the entire proposed equality. This is stronger than asking for a literal sequence of moves between two positive collections with no auxiliary terms.

For computation define $D(r,v)$ by multiplying corresponding signed multiplicities of the four representatives and summing. The integer invariant is

$$
N_z(v)=2D(\Pi z,v)^2+D(H\Pi z,v)^2.
$$

[Count.lean](Count.lean) proves that it obeys the move, vanishes at the empty input and is positive at $\Pi z$ for $z\ne0$. [The completeness theorem](Formal.lean#L72) says two formal sums are equivalent **if and only if** their total bracket coefficients and their total $N_z$ agree. The proof separates any nonzero quotient class by a rational linear functional and uses the characterization above. After subtracting the empty bracket this leaves exactly one independent class. There is no assertion of a shortest possible presentation of every theory.

## Controls and auxiliary proofs

[Control.lean](Control.lean) verifies that the nonlinear distortion $h(t)=3t^2-2t^3$ preserves the earlier exchange covariance, reciprocity, bounds, calibration, complementarity and definite-answer tests. It fails pooling. [Equivalence.lean](Equivalence.lean#L61) confirms the failure on whole signed records. This is why the move cannot be attributed to the old symmetries alone.

A second route through [Differences.lean](Differences.lean), [Classify.lean](Classify.lean) and [Recover.lean](Recover.lean) uses a mixed finite difference, rational inputs, positivity and a pair of opposite zero responses. [Lattice.lean](Lattice.lean) records exactly which mixed differences vanish without assuming the map is onto. The main shifted identity avoids those hypotheses. The earlier [six comparisons](../reconstruction/README.md#why-six-is-minimal-in-this-class) counted fixed scalar tests. The new rule is one universally quantified identity with arbitrarily many instances.

## Replay

The [log](check.txt) records the checkout revision and Lean version. From this directory run

```sh
shasum -a 256 -c SHA256SUMS
./check.sh /path/to/obelisk-v6
```

The script requires a built Obelisk v6 checkout and checks the listed sources in a fresh temporary directory. It treats warnings as errors and rejects reported proof placeholders. The archive includes the local dependencies and earlier notes. Some links in those notes refer to the separate checkout.
