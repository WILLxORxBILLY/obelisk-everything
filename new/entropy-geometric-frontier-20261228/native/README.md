# Which distinctions survive another counted crossing?

[Report](../README.md) · [Source custody](../history/README.md) · [Operational realization](../Realization.md) · [Packet and arithmetic bridge](../crossing/README.md)

**Result.** In the real representative calculus, acceptance of a single probe can forget the magnitude of a small expression. The language of accepted finite probe sequences recovers the entire nonzero representative, even when only acceptance is read. Any fixed observation horizon still identifies some distinct positive-depth states. The same separation holds with a dense menu of rational, strictly admissible level-two products. It does not require exact rational synthesis of the critical circle.

This section makes three separate checks. [Reach.lean](Reach.lean) proves the scalar boundary and inverse. [Separation.lean](Separation.lean) proves finite-word separation and the absence of a uniform horizon for the specified real probe menu. The density argument is a written proof. [Five native programs](#native-programs) test finite distinctions, using a host for occurrence arithmetic. No new command in the language denotes a continuous coordinate or a probability.

## Source and formulation

The source for the ordered product is the [passages archive](../../../5-conversations/20261223-drive-recovery-syntheses/Codex-Obelisk-all-recoverable-breakthrough-passages-20261222.zip), under `sources/` in the following members.

| Member | Visible evidence |
|---|---|
| `SRC-ba071b67a961e252-Fork-pre6AM-load-bearing-supplement.md` lines 177–316 | G00601–594, symmetric calibration, product, explicitly supplied real rim, reuse, cap and no rescaling, rational obstruction |
| `SRC-f6606b86e1942d6d-Native-rate-S09-appendix.md` lines 106–151 | G00567, disk input and unit-rim threshold |
| `SRC-c88918d811690ab7-Fork-load-bearing-excerpts-sprint30.md` lines 184–345 | G00566–565, G00562–561, exact inequality, hidden boundary status and historical checks |

The reported 18,769 ordered pairs, 576 inversions and 15 supporting Lean results belong to that historical report. We give new proofs below. The screen text supplies their targets. The [preservation, force and derivability rules](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F15/text.md) apply to the supplied cases and questions. [F12](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F12/text.md) and [F20](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F20/text.md) require us to say which interactions and continuations are being tested.

Write a representative as $P=(d,x,z)$ with $r^2=x^2+z^2$. The transverse coordinates here carry **incident direction**. In the folded half-ball their length changes to $\sqrt{r^2-d^2}$. Use the symmetric signed occurrence coordinates of the [crossing calculation](../crossing/README.md#which-rational-rim-directions-actually-realize-a-finite-law). With $M$ the three-profile comparison matrix (zero diagonal and ones elsewhere), transport of $2[(Mp)\times(Mq)]$ gives, by substitution,

$$
 K(P,Q)=k(zu-xv,\;ze-dv,\;du-xe),\qquad Q=(e,u,v),\quad k=4/\sqrt3.
$$

Interchanging the operands negates the result. Outputs must have $0<d'\le r'\le1$. Levels are maximum nesting depths, with normalized rim inputs $(1,\cos\theta,\sin\theta)$ at level zero. Arbitrary real directions and independent placement or reuse are hypotheses. No intermediate product is rescaled. A statement about $d=0$ specifies either closure, or explicitly extended inputs. All three primitive seeds in the integer unit cross one another outside the cap, and a seed crossed with itself gives zero. Thus the extra real preparation hypothesis has consequences.

## Recovering the frontier

For operands of radii $p,q>0$, slopes $a,b$ (depth divided by radius), and oriented angle difference $\theta$, put $A=k^2p^2q^2$, $z_0=\cos\theta$, $t=r'^2$, $D=d'^2$. The product gives

$$
 t=A[(a-b)^2+2ab(1-z_0)],\qquad D=A(1-z_0^2).
$$

Choose the positive sine when $D>0$. Rotating both inputs rotates the output, so any desired output direction is available. In particular the seed pair $a=b=p=q=1$ gives

$$
 U=t-D=\frac{t^2}{4k^2}=\frac{3t^2}{64},\qquad 0<t\le1.
$$

Every such $t$ occurs, with cosine $1-t/(2k^2)$. Thus $D\ge61t/64$. The sole zero-depth limit is the origin. The largest upper envelope for conditional entropy along the shell is $g(\sqrt{61}/8)\approx0.09288197745$ bits at $t=1$. It is attained by a constant absolute bias law with real weights, for instance one record of that bias. It is unavailable in the more restrictive fair hidden-bit context model, where $d+U\le1$ is also required.

**Two levels.** For a non-leaf result with $0<t\le1$, $0\le D\le t$, the exact test is

$$
 \boxed{3721(t-D)\ge3t(64t-61).}
$$

Necessity includes unequal branches and branches terminating at a seed. Every slope before the last step is at least $c=\sqrt{61}/8$. Put $s_0=2c^2 A(1-z_0)\le t$. Then $A\le16/3$ gives

$$
 3721 D\le3904s_0-192s_0^2\le3904t-192t^2.
$$

The first difference is a nonnegative multiple of $A(16/3-A)(1-z_0)^2$. The second uses monotonicity through $t=1$.

For sufficiency take two first crosses of the same squared radius $s$ and squared slope $y=1-3s/64$. Eliminating their relative cosine gives

$$
 F(s,y)=\frac{64}3 s^2 y^2D-\frac{64}3 s^2yt+t^2=0.
$$

Along $y=1-3s/64$, $F(0,1)=t^2>0$, while $F(1,61/64)\le0$ is exactly the test. A root in $(0,1]$ exists. Recover $z_0=1-3t/(32s^2y)$, in $[-1,1]$ by the root equation and $D\ge0$. Both intermediate products are positive and capped. For $D=0$ the last operation is interpreted in closure. Positive approximations follow by taking small $D>0$, since the frontier is then strict near $D=0$. The origin is also a limit. This proves the inverse without assuming that an arbitrary point inside the two-level frontier is already a seed.

**Three levels.** Outside the test, use two level-two wall cells. Put $s=1$ in $F$ and vary the common squared slope $y$ from $1/2$ to $61/64$. The two endpoint signs are nonpositive and positive by $D\le t\le1$ and failure of the test. Every such wall input satisfies the two-level test because $1-y\ge3/64>9/3721$. Invert at a root as before. Thus three levels are necessary and sufficient outside the test except for a seed itself. On the cone the two-level limit is $r=\sqrt{61}/8$, and on the wall the exact threshold is $\sqrt U\ge3/61$, including equality.

The same written argument applies to the paired coefficient $k=4$ with $c^2=1-1/(4k^2)$ and $64/3$ replaced by $4k^2$. In general the inequality reads $D\le t/c^2-t^2/(4k^2c^4)$, with wall threshold $\sqrt U\ge1/(4k^2-1)$. The checked file fixes the symmetric coefficient. It proves these scalar implications, leaving the coordinate transport and the choice of a real direction with the recovered cosine to the written argument.

**Disk and wall.** A constructive check uses $A_0=(1,1,0)$ and $L,R=(1,-a,\mp b)$ with $a=\sqrt{1-b^2}$. For $0<b\le1/(2k)$ the first product has radius $2kb$ and positive depth $2kab$. The final product $K(A_0,K(L,R))=(0,0,-2k^2 b(1+a))$ covers all disk radii by continuity up to the first time its magnitude reaches one. The zero case is limiting. The nonzero outputs have zero depth and require closure.

For the disk input $D_R=(0,0,-R)$ the sign convention now gives $K(D_R,Q)=(-kRu,-kRe,0)$. With $R,e>0$ the exact positive-cell test is $-e\le u<0$ and $kRe\le1$. A unit rim maps to the wall precisely at $R=1/k=\sqrt3/4$. Every positive wall depth occurs by taking $u=-d'$ and the corresponding unit-rim $v$, with depth zero in closure. Any positive target can likewise be factored using $R=r'/k$ and $u=-d'/r'$, followed by the common rotation. These factorizations would require admitting a disk intermediate. For $R=1/\sqrt2$ the incident depth must satisfy $e\le\sqrt{3/8}$. A normalized rim fails. With the larger real-generated bank the condition can be met by a sufficiently small cone operand, but nothing chooses it automatically.

**Arithmetic restriction.** In reduced rational rim coordinates $(A,B,C)/N$ the sum of numerators is $N$ and $AB+BC+CA=0$. If $N$ were even, either exactly two numerators would be odd, contradicting the second relation modulo two, or all would be even. Therefore $N$ is odd. The integer bilinear formula with its outer factor two preserves odd denominators, with even numerators after each product. In particular $r^2$ of any non-leaf is divisible by four over an odd denominator, excluding $1,3/16,1/2$. The input $(0,1,-1)/4$ supplies an exact signed critical disk point only if that extra normalization is allowed. The rational first-shell construction and the integer multiplicities of the 294 experiment are separate questions answered [here](../crossing/README.md).

## A sharp test for persistence under re-entry

Use the following particular continuation experiment. From a current representative $P$ the requested label is a null operand $Q=(e,e\cos\phi,e\sin\phi)$ supplied in a fixed chart. Record only whether $K(P,Q)$ belongs to the positive cell and, on acceptance, use that result as the new operand. A word is enabled exactly when all its probes are accepted. This is an F12 choice of available actions, a conditional execution test with no stochastic or scheduling rule.

**One step.** Write $(x,z)=r(\cos\theta,\sin\theta)$ and $\delta=\theta-\phi$. Direct expansion gives

$$
 d'=ker\sin\delta,\quad
 r'^2=(ke)^2(r^2+d^2-2rd\cos\delta),\quad
 r'^2-d'^2=(ke)^2(d-r\cos\delta)^2 .
$$

For the full $0<e\le1$ menu, sufficiently small $e$ therefore reads the oriented open semicircle and determines $\theta$ whenever $r>0$. At a fixed angle in the positive semicircle the largest accepted $e$ is

$$
 \min\left(1,\frac{1}{k\sqrt{r^2+d^2-2rd\cos\delta}}\right).
$$

For a given direction all $r+d\le1/k$ have the same profile. Every point above this threshold is identified uniquely. Indeed, for an open interval near $\pi$ the cap binds, giving the affine function of $\cos\delta$ in the denominator. Two values give $r^2+d^2$ and $rd$, hence $r,d$ in their ordered range. The origin accepts nothing. On a fixed cone fibre one can instead retain only unit-rim probes. They read $0<\delta<\pi$ with $2kd\sin(\delta/2)\le1$, again a proper oriented arc separating any two directions.

**Finite-word theorem.** For every $0<r\le1,\ 0\le d\le r$, two representatives have the same enabled words if and only if they coincide. The sub-menu $0<ke\le2$ already suffices. All successors have positive depth. Applying this result *from* a zero-depth input uses an explicit extension. No zero-depth successor is required.

Here is the mechanism. Equal languages are symmetric and preserved upon any common accepted step. Small probes first force the same direction. If slopes differ, take an angle $\pi/2<\delta<\pi$ and a small $ke$. Both products are strictly inside. Their directions differ, since the determinant of their two transverse vectors is, up to sign, $(ke)^2(r_1d_2-r_2d_1)\sin\delta$. A small next probe separates them. If slopes and directions agree, the two forms are positive scalar multiples. Every common product preserves that ratio. For any fixed obtuse $\delta$, the factor
$B=\sqrt{r^2+d^2-2rd\cos\delta}$ increases strictly with scale. If $2B_{\rm larger}>1$, choose $ke$ between $1/B_{\rm larger}$ and $\min(2,1/B_{\rm smaller})$ for a strict cap split. If $2B_{\rm larger}\le1$, take $ke=3/2$ and increase both radii by a factor at least $3/2$ while staying strictly inside. The latter cannot continue forever. The succession of labels chosen for the two possibilities is a single distinguishing word, with no dependence on which hidden case actually holds.

[Separation.lean](Separation.lean) proves the assertion directly in Cartesian coordinates. It absorbs $k$ into the probe, proves the residual square and successor validity, then proves that **every symmetric relation preserving accepted continuations is contained in equality**. Its growth proof uses the right angle and a factor two. Finally `finite_word_iff` instantiates that argument on word languages.

**No uniform horizon.** At each step with $ke\le2$, $r'\le4r$. For horizon $n$ take two cone inputs of radii $4^{-n}$ and $4^{-n}/2$, same direction. Homogeneity makes the uncapped sign and cone tests agree, and the cap cannot separate them for those $n$ steps. This is `no_uniform_horizon`. Even allowing all positive cell operands, $r'\le 2kr$ and homogeneity still give the obstruction with $(2k)^{-n}$ instead. Thus the result changes with the retained question and horizon.

**Rational strengthening, written proof.** The obtuse-angle proof used strict decisions at each step. Small probes distinguishing directions can be chosen with opposite strict signs, avoiding the isolated zeros of the residual on the accepted side. A finite distinguishing word therefore persists under small perturbations of all its operands. Every required null probe has $e\le2/k=\sqrt3/2<\sqrt{61}/8$. It can be approximated by positive-depth strict exterior points of the same radius, strictly within the two-level frontier. The inverse above then has a root $0<s<1$. Every intermediate cap and both slope inequalities can be made strict. Approximate the finitely many rim inputs by normalized rational signed triples using the dense parametrization

$$
 x=\frac{1-3v^2}{1+3v^2},\qquad z=\frac{2\sqrt3 v}{1+3v^2},\qquad v\in\mathbb Q.
$$

The inverse signed coordinate map gives rational triples and the product has integer structure constants. Continuity preserves the strict tests. Consequently the menu of all *strictly admissible two-level rational products* separates every pair by finite words, with no rescaling. This transfers a distinction to exact rational probes. It does not transfer an equality such as exact wall membership to nearby points.

**Meaning for preservation.** In this formulation $R$ preserves all future acceptance answers iff it determines the representative on attained cases. Sufficiency follows by evaluating the specified updates. Necessity follows by taking a separating word for any unequal hidden pair. Within one existing record fibre containing $m$ distinct representatives, the minimal supplement has exactly $m$ labels. With unrestricted binary coding the global width is $\lceil\log_2\max_R m\rceil$ for finite support. For a continuum of hidden incident directions no finite label set suffices. Which raw readings can supply those labels is a separate `covers` question. Truncating the horizon, removing probe directions, or retaining only passive scalars can change the equivalence classes.

## Native programs

The programs use the existing [dictionary](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/DICTIONARY.md). A listed case is an admitted occurrence. Counts become probabilities only in the stated experiments. [F16](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F16/text.md) distinguishes forced false, forced true, both attainable (`"free"`) and infeasible. [F17](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F17/text.md) uses all pairs agreeing on the record. The compiler's `prove perp([…])` specifically tests absence of *distinct* twins, stronger than `covers` for a particular answer. In the finite Boolean calculus with supplied one, any union of attained bit fibres has a formula. Form a conjunction of the matching literals using `change`, complement literals by `other(one,x)`, and use `other` to sum disjoint indicators. This gives the existence direction of `derive`. Without a supplied one every such constant-free formula vanishes on an attained all-zero row. Without a distinguishing read, the differing hidden pair refutes derivability even with constants.

### Reconstructed return

The [visible Return.obl reference](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L433-L443) supplies a link label, signed expectation and historical count. Its source bytes and occurrence ordering are absent here. The same-named [memory](../../../3-studies/memory-and-records/active-01a2915b/Return.obl), [force-return](../../../3-studies/otherness/force-return-29199/Return.obl) and [generated](../../../3-studies/otherness/generated-29078/Return.obl) files have different contents. [Return.obl](Return.obl) is a fresh exact implementation of the specified expectation.

Take two independent occurrences of the record $I,J$ with the stated law. Within each, draw independent conditional signs $A,B$ and $C,D$ respectively, with the two groups independent. Include two independent fair bits $u,v$ independent of the four signs. The signed output has conditional mean

$$
 \frac12-\frac14\left(AB+CD-\frac{(A+B)(C+D)}2\right).
$$

Indeed both split pairs give $+1$. When both are unanimous with opposite signs, output the complement of $uv$ as a bit, giving mean $-1/2$. In all other cases output $uv$, giving $1/2$. Independence gives $\mathbb E AB=\mathbb E CD=\mathbb E m_R^2$ and $\mathbb E[(A+B)(C+D)]=4(\mathbb E X)^2$, so the mean is exactly $(1-V)/2=r^2/2$. This uses a specified product of occurrence lists. It is distinct from reusing the very same hidden sign for the second XOR. Replacing each conditional pair by two copies of a single sign gives $d^2/2$ instead, a failure whenever $U>0$. [controls.py](controls.py) checks all sixteen conditional cases and a fresh grid of 256 exact rational laws, reading the actual emitted answer column.

### Four separation tests

| File | Verified questions and supplied interpretation |
|---|---|
| [Crossing294.obl](Crossing294.obl) | 588 cases $(i,h)$ with two hidden choices per context. The first 269 contexts force zero, the next 17 force one and the final eight are free. The supplied wiring $Y=\mathrm{flatOne}\oplus (c\wedge h)$ proves $Y(0)\oplus Y(1)=c$ row by row. The passive record cannot supply $c$. Even $c,h$ together cannot choose between the two flat answers. [Packet realization](../crossing/README.md) checks what the supplied column means. |
| [Twins.obl](Twins.obl) | On the full six-input cube, $f=x\cdot y$, $g=f\oplus y_1y_2y_3$, observed $x$. All 16 local statuses checked. Absolute conditional biases are $1,0^{\times7}$ and $3/4,(1/4)^{\times7}$. Both have $d=1/8,U=7/8$ and all unnormalized Walsh magnitudes eight. Free fibres are seven and eight. Conditional entropies are $7/8$ and $[h_2(1/8)+7h_2(3/8)]/8=0.903075307959\ldots$. The quadratic near miss $f\oplus y_1y_2$ gives $0.905639062230\ldots$. These are new witnesses of the [reported control](../../../recovery-20261228/reports/Codex-verbatim-load-bearing-excerpts.md#L483-L512). |
| [Actors.obl](Actors.obl) | Two independent alternating planes $(a,b),(c,d)$. Four distinct actors $a,b,c,d$ cross all four targets in the first plane. For the reading against $a$, three actors leave the reading unchanged and $b$ gives a balanced result conditional on either old reading. Thus $p=3/4$, $U=7/16$, with opposite conditional biases. Knowing activity alone still leaves a collision. A fixed repeated $b$ gives a four-class reusable quotient. When actors may change, $0,a$ agree on the initial and first $a$ readings and split on the next $b$ action. |
| [Reentry.obl](Reentry.obl) | Three primitive seeds fold to the same pole. Three cyclic rotations of the signed probe $(20,5,-4)/21$ give the identity matrix of acceptance answers. Two incident comparison bits recover the full table. The row predicate is independently computed with exact signed products in [controls.py](controls.py). |

For the actor construction [F18](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/sources/spec/F18/text.md) gives the new reading $B(a,x)\oplus B(a,s)B(s,x)$ for actor $s$. On uniform targets in the first plane take any $m$ distinct actors $a+v_i$ and $n-m$ actors $b+v_j$, where the tags lie in sufficiently many mutually orthogonal additional planes orthogonal to $a,b$. They need only be distinct within each type. The full uniform product of the $n$ actors and four targets gives $p=m/n$ without assigning individual real weights. Such a menu is supplied. If only actors comparing positively to the target are allowed, or a restricted bank disallows tags, this count need not apply.

The second part of [Reentry.obl](Reentry.obl) uses signed triples $(0,n,-n)/8$, $n\in\{0,1,2,4\}$. As supplied disk inputs their depths are identical, $r^2=3n^2/64$. Against the second primitive seed the product has $d'=n/4$, $r'=n/2$. Acceptance is $(0,1,1,0)$. In the common eight-unit occurrence list, parity sees $(0,1,0,0)$. A retained double-count indicator repairs this particular query while leaving a hidden pair. In particular a nonzero disk occurrence and zero can be separated by later participation. If the domain forbids those inputs, this experiment has no such operational interpretation.

## Reproducing the checks

All files here are new. The source root for both replays is [5d1b7f0](https://github.com/WILLxORxBILLY/obelisk-everything/tree/5d1b7f059cfdf9a834c082bda4a2f759b63b3e6d). From this directory, set `MATHLIB` to a built checkout of Mathlib `fc4f59e577feb1a4956671bc04ac18aaaf8cd842` and `WORKDIR` to an existing absolute scratch directory. The second command creates a fresh child, so use a new name on another run.

```sh
./check.sh
python -I replay.py "$WORKDIR/verified"
```

The successful run used `WORKDIR=/workspace/scratch/nat`, Python 3.12.14, Rust/Cargo 1.88.0, Lean 4.36.0. Both commands returned 0. [Mathlib log](mathlib.log) · [Native summary](replay.log) · [Commands and source hashes](commands.log) · [Printed certificate dependencies](certificates.log) · [Lean module pins](modules.txt).

1. [check.sh](check.sh) checks the two new mathematical files, with warnings as errors. All fifteen printed declarations use subsets of `propext`, `Quot.sound`, `Classical.choice`.
2. [replay.py](replay.py) copies the pinned Rust evaluator and locked dependency list into scratch. It uses the [collection's explicit stand-in](../../../obl-20261223/obl/obelisk-core-stand-in/src/lib.rs) for receipt construction and comparison-space operations. The original v8 crate is missing. The dictionary matches byte for byte and the five reference payloads match after excluding historical kernel metadata. The 20-module source order follows [the shared boundary replay](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a633699f71fa0ee615bd8b0d62ae6daad56552aa/new/shared-boundary/modules.txt), independently rehashed and rebuilt here.
3. [make_cases.py](make_cases.py) checks the three generated source tables byte for byte. All 72 judgments across five files pass. Reversing *each individually* returns 2 with precisely its own judgment unsatisfied. [One such input](negative/Reentry.obl) is included. The script checks all reversals and saves every test in scratch.
4. Raw `certify` emits its files but returns 2 on all five because this isolated dependency closure lacks `StandardComplexity`. As in [the archived checker](../../../obl-20261223/obl/check.py#L113), the verifier removes the unused import from a copy. The initial 588-row all-pairs check was stopped for memory use. For that copy only, [a table factorization lemma](decoder.lean.inc) replaces the three positive all-pairs proof bodies with explicit decoders verified against the entire lists. All generated judgment statements are compared for identity. The five adapted files check with exit 0, 82 printed declarations including 72 judgments, only the standard dependencies above, no `sorryAx`. The script keeps raw and adapted artifacts separately and records both digests. These checks concern finite judgments, without a proof of the whole compiler, a recovered historical run or a physical execution claim.

### Additional raw import attempt with the full Mathlib cache

After `replay.py`, [raw_probe.py](raw_probe.py) copied that isolated dependency tree and tried the unedited compiler imports. Exact command in the same environment, with the scratch paths as above, returned **1** as recorded in [raw.log](raw.log).

```sh
MATHLIB="$MATHLIB" python -I -u raw_probe.py "$WORKDIR/verified" "$WORKDIR/raw2"
```

The standalone [OneOther](../../../3-studies/apps-and-tools/obelisk-core/replay/original-complexity/OneOther.lean) candidate compiled under the requested module path. The archived [PanelCost](../../../4-outside-problems/20261222-repo-obelisk-research-20261220/sources/local/Developer/obelisk-v7/ObeliskV6/Analysis/Record/PanelCost.lean#L1-L3) then stopped on `ObeliskV6.Analysis.Record.PanelEntropy`. No `PanelEntropy.lean` or `PanelEntropy.olean` appeared among the 62,439 direct entries at the base pin or as a direct member of the four ZIP files named in the log. [The recovered definition](../../../recovery-20261228/reports/P-VS-NP-20-EXACT-RECOVERED.md#L1669-L1683) supplies only part of the module. This search leaves open other names and nested archives. The result does not establish that remaining imports would pass. [StandardComplexity](../../../1-obl-language/20261222-repo-obelisk-obl-foundations/fundamental-9d56c052/lean/StandardComplexity.lean#L1-L6) consequently lacked `PanelCost.olean`. All four smaller raw certificates stopped at the import of `StandardComplexity`, before checking their proofs. The large raw file shares that import. The successful checks above remain checks of the explicitly adapted copies.
