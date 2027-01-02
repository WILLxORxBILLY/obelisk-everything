# Can otherness force a shared probe?

[Open the three-source experiment](index.html) · [Lean output](check.log) · [Independent controls](verify.log)

**A distinction supplies a mathematical witness. Physical access to the same probe twice remains independent of the table.** A third statement is possible. Under a fixed population of probe pairs, disagreement data can force some pairs to match even though the two questions are always different. The minimum can be computed exactly.

## Start with the weakest claim

Take a Boolean relation $D$ with $D(a,a)=0$ for all $a$, and suppose $D(a,b)=1$. The single choice $t=b$ distinguishes the two rows, since $D(a,b)=1$ and $D(b,b)=0$. This requires no symmetry, composition, geometry or distinct third object. It uses the fact that both entries are defined in the table. [Lean witness](Access.lean#L11).

Now use ordinary inequality on two objects. Give each of two ports access to both objects. In one system the possible probe pairs are $00,11$. In another they are $01,10$. All individual tests, both sets of available probes, and the entire table of otherness are identical. Both pairing rules are invariant under renaming. One permits a shared probe on every trial, the other on none. This is a counterexample to deriving joint access from the table, even with separated profiles. [General construction](Access.lean#L25) · [Swapping one list reverses every joint bit](Access.lean#L85).

There is also a precise circularity test. Start with two arbitrary probes $p,q$ and ask

$$
C_{pq}(x,y)=D(x,p)\oplus D(y,q).
$$

Demanding $C_{pq}(x,x)=0$ for every $x$ **is equivalent to** demanding identical probe profiles. Requiring this of the new operation already presumes the answer up to indistinguishability. Symmetry of $C_{pq}$ with $p,q$ held fixed permits identical or complementary profiles. A neutral question eliminates complementation. None of this grants a procedure for obtaining that pair in a run. [Proof](Access.lean#L49).

The earlier [recursive construction](input/Terms.lean#L71) evaluates both subquestions at one argument. Its [uniqueness theorem](input/Terms.lean#L102) includes that evaluation law. The [completed algebra](input/Identity.lean#L58) includes it as a field. These results are valid conditional mathematics. They cannot be used as independent evidence of physical reuse. [Invisible tags](input/Identity.lean#L42) also show why identical profiles need not establish numerical identity of physical objects.

## What an indirect calculation forces

Start with **any** collection of observed pairs of positions. The hidden values at positions may be assigned freely, with repetitions. Each observed pair yields one bit under the same nontrivial symmetric irreflexive relation. Choose distinct positions whose direct comparison is absent. No path is assumed.

[Paths.classification](Paths.lean#L110) proves that the missing bit can be recovered on every assignment if and only if

1. A finite chain of observed pairs links the chosen positions.
2. Some binary coloring $c$ satisfies $D(x,y)=c(x)\oplus c(y)$ on the full value set.

For necessity, start with all values equal. If the ends are disconnected, change every value outside the first component to a value known to disagree. The observed bits stay zero and the target changes. For the second condition, assign a common arbitrary value to all intermediate positions. The whole record now depends on only two bits. [The two-bit classification](input/OneBit.lean#L28) forces the coloring. In the reverse direction XOR along a path cancels the intermediate values.

Thus reliable indirect calculation forces **some shared positions**. A long path need not have a single probe common to its two ends. This experiment assumes known incidence and correctness for every assignment. It does not posit the existence of an indirect calculation. With one independent bit encoder at each port, [Ports.classification](Ports.lean#L36) likewise forces the same binary partition up to reversal. The opposite-probe example in that file uses distinct probes successfully.

## The four-charge test

Let the four labels be $0,X,Z,Y=X+Z$. The native v6 pairing $B=\chi_B$ returns one precisely on distinct nonzero labels. The neutral question always returns zero. A record has two probe labels $p,q$ with no promise about equality. At settings $x,y$ the retained bit reports whether $B(x,p)$ and $B(y,q)$ differ.

The inputs here are joint records, the native deterministic table, a common coding of the four question labels, and the **same distribution of records at every setting**. The distribution can be arbitrarily correlated. Finite frequency statements below use the exact count table. Independent random choice of setting gives the corresponding ideal probabilities. Finite sampling noise and the earlier quantum preparation model are separate issues.

Pick one of these four ordered question pairs uniformly.

| Left | Right |
|---|---|
| $0$ | $Y$ |
| $X$ | $Z$ |
| $Z$ | $X$ |
| $Y$ | $0$ |

Write $d=Y$. The right question is $x+d$, always different from $x$. No condition on $p,q$ enters that choice. Their output disagreement is

$$
B(x,p)\oplus B(x+d,q)=B(x,p+q)\oplus B(d,q).
$$

If $p\ne q$, exactly two of the four choices disagree. If $p=q$, all four agree or all four disagree. Let $r$ be the pooled disagreement probability and $F$ the fraction of matched probe labels. Every mismatched record contributes zero to the average signed response. A matched record contributes plus or minus one. Hence

$$
\boxed{F\ge |1-2r|}.
$$

This bound is sharp as a probability bound. [Lean verifies the counts, the bound and both extremes](Shift.lean#L18). At $r=1/2$ cancellation is possible even with all labels matched. [The same pairing argument](Translate.lean#L24) holds in completed comparison spaces under their stated join law. Translation by a question separating $p$ and $q$ exchanges the two outcomes.

**Why these settings?** Require a constant baseline on all unequal pairs, with arbitrary nonnegative integer sampling counts on ordered distinct questions. [Schedule rigidity](Schedule.lean#L91) derives a zero signed baseline and equal counts within each class $x+y=d$. The three classes may be weighted differently. Every nonempty such schedule includes at least four settings and uses the neutral question. [Omitting it](Example.lean#L26) leaves only the empty schedule for this constant-baseline requirement. Requiring a constant baseline is a design goal, independent of the primitive relation.

## The strongest conclusion from all twelve different questions

For a fixed table of $N$ records, retain twelve counts $c_{xy}$, one for each $x\ne y$. For each hypothetical matched label $t$, compute $H_t$ by adding $c_{xy}$ if $B(x,t)=B(y,t)$ and $N-c_{xy}$ otherwise. This is the number of times the observed bits disagree with the predicted pattern for $(t,t)$. It requires no individual row identifiers.

One unequal record contributes 6 to $H_t$. A matched one contributes 0 if its label is $t$ and 8 otherwise. If $M$ is the actual number of matches and $m_t$ the number of copies of $(t,t)$, then

$$
H_t=6N+2M-8m_t,\qquad
\boxed{M_{\min}=\frac{\max_t H_t-6N}{2}}.
$$

The minimum ranges over every table with those counts. To attain it, whenever all four diagonal pairs occur, replace one copy of each by the four pairs $(p,p+X)$. All different-question counts stay the same. This step removes four matches. Stop when one diagonal is empty. The displayed bound is then tight. [Lean proof and existence criterion](Forced.lean#L136) · [Exact count identity](Forced.lean#L72).

If the goal is exact recovery for every possible population, even the full two-bit histograms at different settings can fall short. [Rate.menu_iff](Rate.lean#L73) shows that the three active equal-question settings are necessary and sufficient for that goal. Omitting any one leaves two eight-record populations with identical histograms on the other fifteen settings and four versus zero matches. This is compatible with occasional certification from fewer settings.

## Where the inference fails

In the [interactive example](index.html), each different-question setting gives two disagreements in five records.

| Source | Records | Number of matches |
|---|---|---:|
| A | One $(0,0)$ plus all four $(p,p)$ | 5 |
| B | One $(0,0)$ plus all four $(p,p+X)$ | 1 |
| C | One $(0,y)$ when $y\ne0$, or $(0,X)$ when $y=0$, plus all four $(p,p+X)$ | 0 |

The exact pooled rate is $2/5$. With the same records at every setting, at least one match is forced. B attains that bound. In C the first right probe depends only on the right question $y$. It always answers zero. **All twelve full joint answer histograms agree across the three sources.** [Example.lean](Example.lean#L12) checks this. [Selection.selected](Selection.lean#L18) gives a general replacement with zero matches at each right setting if the source may depend on it.

The experiment still pairs two answers per trial. It certifies equality of the underlying charge profiles under its hypotheses. It cannot establish that both answers came from the same physical token, supply the paired trials, or derive the earlier Bloch direction calibration.

## Matching two anonymous tables

If two whole tables are known to be isomorphic, [Rigidity.lean](Rigidity.lean#L44) proves that possible correspondences differ by an automorphism. A whole matching is unique exactly for a rigid table. In a completed comparison space where matched labels are given as anchors, [AnchorBit.lean](AnchorBit.lean#L31) proves that a single crossed bit is fixed by all anchor-preserving alignments exactly when at least one argument is generated by those anchors. These are statements about available descriptions.

## Reproduce

Run `bash check.sh --portable` in this folder with Lean 4.36.0 and Python 3. The native command `bash check.sh` uses the sibling v6 build and verifies the copied inputs against their sources. [Native log](check.log) · [Portable log](portable.log) · [Independent enumeration](verify.log) · [Reader checks](reader.log). The enumeration checks all 74,612 nonempty multisets up to six records, all 4,096 subsets of unequal settings and 2,272 indirect recovery problems on four positions. All results are mathematical or computational. No physical measurements were made.
