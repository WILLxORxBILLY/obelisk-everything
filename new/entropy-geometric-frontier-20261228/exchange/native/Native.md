# A reversible exchange, a signed reading and a physical test

[Report 32 receipt](../../purify/native/Native.md) · [Prepared profiles](../../prepare/Loading.md) · [Exchange](Exchange.obl) · [Two-slot probe](Mix.obl) · [Exact replay](physical.py)

## 1. What the words buy

The dictionary at `1928fbca:obl-20261223/WORDS.md` supplies `other`, `compare` and `turn` on profiles and `covers` on readings. The signed batches have a separate contract in `obl/README.md` lines 275–282 and 317–321, `43-Amounts.obl` and `51-Futures.obl` at that pin. Counting ordered comparisons, including self-pairs, gives the net square. Counting across two supplied batches gives the product. An X question adds or subtracts the two batches. None of these identities produces a second accessible copy, the ordered comparisons, or a probability of obtaining either reply.

Fix one active address, system and reference with the same alternating form, and a clean tag pair $d,e$. Their orthogonal sum is the supplied test assembly. Write $s(x,t)=(x,x)+td$ for $t=0,1$ and $C=(m_0,0)$, where $m_0$ is the common hub comparison. For two prepared phases $x,y$, put $h=x+y$ and $v=(h,h)+ad$ with $a=0,1$. Then

$$
 B(C,s)=1,\qquad B(C,v)=B(v,s)=0,\qquad
 T_{C+v}T_C s=s+v.
$$

Indeed both turns hit. This exchanges the phases and optionally toggles the tag. Two fixed, preformed actors are minimal for this displacement on any such slot with $v\ne0$. A single moving turn must have actor $v$, which misses. The word translates the entire matched hub slice, so an unrelated prepared phase may leave its 512-slot support. It requires access to both systems. It is unavailable under an untouched-reference restriction. `Exchange.obl` checks the four-slot normal form. The full replay tests the two words and inverses on a representative for **every** displacement, checks the common hub and reversible $G$ write on all 4,096 starts, and preserves the 286 disjoint flats off the bus.

## 2. Which reading reveals a sign?

Supply slot entries $A=|t_0\rangle$ and $B=\epsilon|t_1\rangle$, $\epsilon=\pm1$. The normalized signed contraction after exchange is

$$
 c_a=\langle A,X^aB\rangle=\epsilon[ t_0+t_1=a\pmod 2].
$$

Thus $c_0$ distinguishes equal from distinct basis receipts, and $c_0+c_1$ determines the sign. The squared outputs of a balanced slot mixer are proportional to $\|A\pm X^aB\|^2=2\pm2c_a$. With a known tag difference, one matching setting suffices. A tag-only balanced mixer has conditional contrasts $\epsilon$ and $(-1)^{t_0+t_1}\epsilon$. Forgetting its reply restores $c_0$ exactly. This is the eight-row `Mix.obl` test, with codes 0 for plus, 1 for minus, 2 for zero. Its supplied columns are independently recomputed from signed integers.

The necessity here is exact. Coordinate intensities after signed permutations cannot see the relative sign, even adaptively, since every branch probability stays invariant under input rephasing. For an effect $E$ on the two occupied basis slots, the two normalized sign states have acceptance probabilities differing by $2\operatorname{Re} E_{01}$. That real cross term is necessary and sufficient for different statistics. The matched balanced test gives perfect separation. With distinct inaccessible tags the reduced states coincide, so no system-only effect can help. A single random outcome need not identify its underlying contrast.

## 3. The receipt leakage is half an operator defect

Let $T_G$ multiply by the sign $G$ on the prepared slots, $P$ be **any** orthogonal projector there, and $J$ be the clean reversible basis write of $G$ into a binary tag, extended linearly. In tag sum and difference coordinates $J=(I\otimes|+\rangle+T_G\otimes|-\rangle)/\sqrt2$. Hence

$$
 PJ^*(I-P\otimes I)JP=\tfrac12 PT_G(I-P)T_GP.
$$

This identity concerns a specified linear lift. For the counted old ray $\Omega$ on one address take $P$ onto $\Omega,F\Omega$, using the four-slide sign $F$. This is the record of $F$. Its defect for $G$ is diagonal in the two $F$ sectors with entries $\operatorname{Var}(G\mid F=\pm1)$. The counts $(238,18,18,238)$ give balanced signs and $q=E(FG)=55/64$. The old and signed return probabilities from $\Omega$ are respectively $1/2$ and $3025/8192=q^2/2$. The leakage is **$1071/8192$ times the identity on both rays**, including their superpositions. The reverse prediction of $F$ from $G$ has the same conditional variance here. Generally the two mean defects for nonconstant binary signs are $\operatorname{Var}(G)(1-\operatorname{corr}^2)$ and $\operatorname{Var}(F)(1-\operatorname{corr}^2)$ by binary regression. They agree exactly for equal variances or perfect correlation.

## 4. Exact cost of separate displacement readings

For arbitrary supplied real tag vectors $u_x$, extended by zero off the prepared set $S$, write $P_h$ for exchange without tag toggle. The old-ray probability is

$$
 \frac{\|\sum_xu_x\|^2}{512\|u\|^2}
 =\frac{\sum_{h\in S+S}\langle u,P_hu\rangle}{512\|u\|^2}.
$$

Every ordered pair occurs once. With known intensities and one signed contraction per setting, each nonzero difference is necessary for unrestricted inputs. Omitting a difference leaves opposite relative signs on one corresponding two-slot input indistinguishable. This bound prices the specified reader, excluding pooled queries or a promised known table.

There are **126,736** required differences. By the verified cyclic difference order 265 the orbit identifies with $(1+z)^i$ modulo $z^{265}$ over the binary field. The first 256 coefficients separate unordered pairs of distinct residues modulo 256 by triangular independence. Lifting a residue $i$ to $i+256$ adds $z^{256}(1+z)^i$, with the last nine coefficients depending injectively on $i\bmod16$ since $1+z$ has order 16 modulo $z^9$. The $16\binom{16}2=1920$ distinct-residue pairs agreeing modulo 16 give two differences each. All other distinct-residue pairs give four. Equal-residue pairs give 16 in all. Of the 63,476 differences connecting opposite $F$, exactly 55,160 toggle $G$. The eight addresses have identical differences by affine translation.

## 5. A sharp single-circuit obstruction

Grant a fixed Clifford circuit on binary profile coordinates with clean stabilizer ancillas, followed by computational readout and any acceptance subset. Let $S$ be any $n$ prepared basis labels of affine dimension $r$, including fixed ancillas. If on their span the effect is $\eta|\Omega\rangle\langle\Omega|$ for uniform $\Omega$, then **$\eta\le n/2^r$**, sharply. Stabilizer ancilla preparation can be absorbed into the circuit.

Pull back all final Z operators to a maximal commuting Pauli group. Its binary shifts form a space $V$. On $m$ qubits its diagonal subgroup has dimension $m-\dim V$ and mark space $V^\perp$ by commutation. Each joint eigenrow is therefore supported on one coset of $V$. Translations force constant magnitude $|V|^{-1/2}$ there. On the same coset the ratio of two rows is a character up to a constant, since the position-dependent Pauli factors cancel in every translation. Distinct rows give distinct characters by orthogonality.

Positivity forces each contributing accepted row to restrict to a constant on all of $S$. Its support contains the affine hull. Relative to one such row, at most $|V|/2^r$ characters are constant on that hull. Each row contributes $n/|V|$ to the scale. This proves the bound. Affinely straighten the hull and take the all-plus Walsh outcome on its $r$ directions for equality. A contributing row requires at least $r$ single-wire Hadamards amid affine permutations and diagonal phases, since each can double support at most.

For the matched orbit $n=512,r=264$, the best scale is **$2^{-255}$**. This prices a single terminal test under a fixed Clifford contract. Separate signed readings can reconstruct the score. With coherent access to the nonlinear reverse installation of Report 24 on both copies, one can instead unload, clear the duplicate window by XOR, and test all plus on nine bits at scale one. Nine single-wire Hadamards are necessary even with arbitrary intervening permutations by the same support bound on the pulled-back accepted row. The inverse installation needs its enables and clean workspace. Its coherent availability does not follow from the profile calculation. The scale theorem makes no claim for adaptive non-Clifford controls.

## Replay

Run `bash verify.sh` for exact packet checks and `bash verify.sh --full` with the study's prepared native WORKDIR and Lean on PATH. Twenty judgments pass the primary and independent evaluators, with twenty single-judgment reversals rejected by the primary. Raw certification encounters the historical missing StandardComplexity module. The script removes that unused import from temporary copies, checks Lean and audits dependencies. The general proofs above are mathematical arguments. The certificates cover the finite .obl judgments.
