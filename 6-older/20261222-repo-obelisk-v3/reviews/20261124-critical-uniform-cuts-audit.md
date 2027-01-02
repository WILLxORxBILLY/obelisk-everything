# Independent audit of the reported uniform quartic cuts

## Verdict

**PASS for both new uniform cuts, under the pinned packet's admissibility conditions and exact quartic identity.** The arbitrary-spacing three-negative-level sufficient quartic remains open on the complement. This audit independently reconstructs the calculation; the original Perplexity checker was not supplied and its reported SHA-256 was not authenticated.

At `eta = 2 sqrt(2)`, for the critical overlap `1/2 <= s <= 2/3`, both statements hold in every finite dimension, uniformly over admissible masses, complex coherences, and compatible positive-port completions:

| Condition | Certified conclusion | Lowest lower endpoint in this audit's 512-box scalar cover |
|---|---|---|
| `chi <= 1/2` | `M > 1/1000` | `0.001277007868726720669075799530930...` |
| `mu_2 >= 19/40` | `M > 1/10000` | `0.000178112139917695473251028806497...` |

Here `M = -P`, `P = F_9 + (11/2700) D`. These are sufficient-quartic statements; the physical witness and the filtered witness retain their distinct definitions.

## Replay

Run from the extracted directory, with Python, SymPy, and mpmath installed:

```bash
python3 verify_uniform_cuts.py
```

Expected final line:

```text
All independent uniform-cut checks passed.
```

The supporting-vector proof uses exact rational polynomial root counting. The final two one-dimensional covers use `mpmath.iv` at 30 decimal digits. The copied reference module is read and its pure arithmetic definitions are extracted from its syntax tree; its optional `flint` import is not executed. No original repository files are changed. Run without Python's `-O` option, because the checker deliberately uses assertions.

`REPLAY.txt`, `result.json`, `feature_witness_result.json`, and `manifest.json` record the observed run. This is a computer-assisted certificate, with reliance on the exact-arithmetic and interval implementations named in the manifest.

## 1. Definitions and inputs

Use the packet's ordered nine nodes

\[
(-1,0,1,-1/6,1/6,-1/2,1/2,-5/6,5/6)
\]

and its conjugation convention for the feature vector \(f(y)\). In particular, \(\|f(y)\|^2=1-|\tau(y)|^2\le1\) on \([-1,1]\). Let

\[
c(y)=\frac{2+i\sqrt2\,y}{3-2y^2+2i\sqrt2\,y},\qquad
a(y)=f(y)c(y),\qquad \bar a=\sum_i b_i a(y_i),
\]
\[
s=\sum_i b_i|c(y_i)|^2,\quad \mu_2=\|\bar a\|^2,\quad
\sum_i b_i=1,\quad \sum_i\gamma_i=0,\quad
\chi=\sum_{b_i>0}\frac{|\gamma_i|^2}{b_i}\le1.
\]

Zero negative masses have zero coherence and are omitted from the divisions. Positive-only components remain part of the compatible completion.

The packet supplies the unit vector \(q\), the nonnegative complementary energy \(E\), and the exact identities

\[
q^*R=t_0-\mu_2+\frac23s-\frac29,\qquad
t_0=\left\|\sum_i\gamma_i a(y_i)\right\|^2,
\]
\[
\mathcal M=2\|R\|^2+E-\frac4{27}(2/3-s)-\kappa D,
\qquad \kappa=\frac{11}{2700}.
\]

This audit checks the new deductions from those definitions. It does not purport to re-prove the entire source packet or to strengthen the one-axis completion theorem.

## 2. Covariance and defect bounds

Since the coherences sum to zero, weighted Cauchy-Schwarz gives

\[
t_0=\left\|\sum_i\gamma_i(a(y_i)-\bar a)\right\|^2
\le\chi\sum_i b_i\|a(y_i)-\bar a\|^2
\le\chi(s-\mu_2).
\]

In particular \(0\le\mu_2\le s\). The last bound uses the feature contraction; it does not replace its off-node deficit by an equality.

For completeness, the defect estimate can be derived from the actual endpoint weights, without the missing budget note. Set

\[
Q(y)=4y^4-4y^2+9=(2y^2-1)^2+8,
\]
\[
d_u(y)=\frac{4(2y^4+y^2+6)}{9Q(y)},\quad
d_v(y)=\frac{4(-4y^4+10y^2+3)}{9Q(y)},\quad
h(y)=\frac{4y}{Q(y)}-\frac{4i\sqrt2(1-y^2)}{3Q(y)}.
\]

With positive-port weights \(\alpha_i\), the source defect at a level is
\(\alpha_i d_u+b_i d_v+2\operatorname{Re}(h\gamma_i)\).
The checker verifies the following rational identities and the agreement with the original defect formula:

\[
\frac49-d_u=\frac{4(1-y^2)(3-2y^2)}{9Q}\ge0,
\qquad d_v=\frac43|c|^2-\frac49,
\]
\[
d_ud_v-|h|^2=\frac{32y^2(1-y^2)}{81Q}\ge0.
\]

Thus \(|h|^2\le(4/9)d_v\). Summing the unit total positive mass, and applying weighted Cauchy-Schwarz to the coherent cross term, gives

\[
D\le\frac49+D_v+\frac43\sqrt{\chi D_v},\qquad
D_v=\frac43s-\frac49.
\]

This proof includes zero spare mass, completion collisions, arbitrary finite multiplicities, and arbitrary complex phases.

## 3. Joint scalar lower bound

Define

\[
A(s,\mu_2,\chi)=(1+\chi)\mu_2-(\chi+2/3)s+2/9.
\]

The projected residual satisfies \(-q^*R\ge A\). Because \(q\) is unit and \(E\ge0\),

\[
\boxed{\displaystyle
\mathcal M\ge
2[A]_+^2-\frac4{27}(2/3-s)
-\frac{11}{2700}\left(\frac43s+\frac43\sqrt{\chi(\frac43s-\frac49)}\right).}
\]

The positive part is necessary: a negative lower bound on \(-q^*R\) cannot be squared as a lower bound on its squared modulus.

For \(\mu_2\le s\), this scalar lower bound is nonincreasing in \(\chi\) and nondecreasing in \(\mu_2\). Consequently the second-moment cut can be checked at \(\chi=1,\mu_2=19/40\). All 512 closed overlap boxes pass, including \(s=1/2,2/3\).

## 4. Exact supporting-vector certificate

Let the first five coordinates of \(u_0\), in the convention \((p,q)=p+i\sqrt2q\), be

\[
(303/500,181/500),\ (467/1000,-27/250),\ (0,-1/4),\ (61/1000,0),\ (-1/1000,0),
\]

with its last four coordinates zero. Exactly \(N=\|u_0\|^2=999463/10^6\). The independent checker proves on the whole closed interval

\[
\operatorname{Re}\langle u_0/\sqrt N,a(y)\rangle
>\frac{427}{1000}|c(y)|^2+\frac{360}{1000}+\frac{894}{10^9}.
\]

Here is the exact polynomial reduction. Put

\[
D_0(y)=(2y^2-4y+3)(2y^2+4y+3),
\]
\[
E_0(y)=(2y^2+1)(36y^2-12y+19)(36y^2+12y+19).
\]

Every factor is positive for real \(y\). For
\(A_0=\operatorname{Re}\langle u_0,a(y)\rangle\) and
\(B_0=(427/1000)|c|^2+360/1000\), exact reconstruction gives

\[
A_0=\frac{P_8(y)}{500D_0(y)E_0(y)},\qquad
B_0=\frac{720y^4-293y^2+2474}{500D_0(y)},
\]

where

\[
\begin{aligned}
P_8(y)={}&2936736y^8-31968y^7+7453872y^6+144456y^5\\
&+9094054y^4-135628y^3+4710687y^2+14497y+895280.
\end{aligned}
\]

The exact root count of \(P_8\) on \([-1,1]\) is zero and its endpoint signs are positive. The numerator of
\(A_0^2-N(B_0+894/10^9)^2\) has degree 20, no roots on this interval, and positive endpoint signs. Its denominator is positive. Taking positive square roots is therefore justified and proves the asserted inequality. The script checks the feature and overlap conventions against the reference module at five exact rational inputs as an additional transcription check.

Averaging and applying Cauchy-Schwarz now gives

\[
\sqrt{\mu_2}\ge\frac{427}{1000}s+\frac{360}{1000}.
\]

Substitute its square into the scalar bound at \(\chi=1/2\). All 512 closed overlap boxes give \(\mathcal M>1/1000\). Monotonicity in \(\chi\) covers every smaller budget. The exact supporting-vector proof replaces the absent 3,505-box computation; that original computation has not been authenticated.

## 5. What remains open and why

The new result is uniform over arbitrary finite support, not just three occupied negative levels. In the surviving three-level problem, the previously verified cuts and these two new cuts leave only

\[
\frac12<\chi\le1,\quad \mu_2<\frac{19}{40},\quad V>\frac{107}{1000},\quad
\frac12\le s\le\frac23,
\]

outside the other certified sets and the additional region certified directly by the boxed scalar bound. A point where that lower bound is negative is undecided by this bound; it is not a counterexample to the quartic.

The defect cap loses important equality information. At the balanced endpoint equality configuration, \(\chi=1,s=2/3,\mu_2=4/9\), the actual \(D=\mathcal M=0\), while the displayed scalar lower bound is \(-44/6075\). In particular this scalar estimate cannot itself close the entire problem merely by finer interval subdivision.

The signed defect can be retained more sharply. At fixed negative masses and coherences, its maximum over compatible positive completions is

\[
\frac49+D_v+2\operatorname{Re}\sum_i h(y_i)\gamma_i
-\sum_{b_i>0}\frac{|\gamma_i|^2}{b_i}\left(\frac49-d_u(y_i)\right).
\]

Indeed the mandatory positive mass is \(|\gamma_i|^2/b_i\); the remaining mass \(1-\chi\) has \(d_u\le4/9\), with that maximum attained on an extra endpoint axis. This signed expression recovers the endpoint defect cancellation. It is a maximum of the defect alone. Any further joint quartic argument must keep its residual and complementary energy tied to the same admissible configuration.

The report's 96.8% figure is a fraction of its stated random sample. No sampling measure or certified geometric volume is established by this audit. The 6.25-fold improvement is the ratio of the budget cutoffs \((1/2)/(2/25)\), not a coverage-volume factor.

## 6. Provenance correction

The source packet is pinned to `WILLxORxBILLY/obelisk-v3` commit
`a2321fc9b2202ff3b21fa2a3f172cd71cd48687c`.

The following three reported Git blob hashes agree exactly with the frozen files:

| Source | Git blob SHA-1 |
|---|---|
| `engine/coherent_bridge/critical_three_negative_levels.py` | `0270457fb9cec4a03e01fea2088f83ee39770c06` |
| `engine/coherent_bridge/critical_quartic_completion.py` | `00660880a7ca7a41e7972826633f211b9ed6e4ed` |
| `engine/coherent_bridge/verify_critical_three_joint_completion.py` | `12b3fcdc82abc9946b852b910cd484cba9f27f12` |

The copied reference module has SHA-256
`98935ffff302d5a1ef01034cde56850b8091b5bc12c07ff9c503a87500766486`.

However, `theory/acquisition/critical-three-budget.md` is absent from that frozen packet and fetching that exact path at that exact commit returned 404. Its claimed source hash was not validated. The new proof above derives the defect bound directly, so it does not require that missing note. This is a source-binding error in the report, not a failure of the reconstructed inequalities.

The original Perplexity script with claimed SHA-256
`ebb25527df7c6bb94eb6afe101218a8bbc9f42b9f12777bd3c8ca6abd18e4f77`
was not supplied. The files in this archive are a separate independent reconstruction and have their own fingerprints.

## Suggested next research instruction

Preserve the audited midpoint theorem and all prior certificates. Incorporate the two independently replayed uniform cuts and the joint scalar bound with this audit's source bindings. Continue on the admissible three-negative-level complement with `chi > 1/2`, `mu_2 < 19/40`, `V > 107/1000`, and critical overlap, excluding the other certified regions.

Work with the actual signed defect, full residual, and complementary energy from one admissible coherence and completion. Use the exact signed defect expression above to diagnose the lost endpoint cancellation. Retain the same feature curve and both phase signs. Address the uncovered zero-spare endpoint and every feasible interior budget minimum; endpoint signs alone do not certify the budget interval. Seek a uniform certificate on a complete remaining branch, or a certified admissible positive quartic. If a positive sufficient quartic is found, evaluate the physical witness separately. Preserve all singular fibers, zero budgets, zero spare mass, collisions, and source fingerprints. Report the precise unresolved implication if the complete problem stays open.
