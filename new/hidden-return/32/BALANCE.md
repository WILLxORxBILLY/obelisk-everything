# 32.4 · A test for all private encodings

Use the sign rows $\chi_a(x)=(-1)^{B(a,x)}$ on the 135 inputs. Write $G_i$ for the permutation on masses, $A_i$ for actual unitary conjugation and $P$ for the real linear extension of the preparation map. Let $F_j$ consist of the distinct sign labels, including zero, observed singly or as products using at most $j$ turns. Write $H_j$ for a choice of physical rows realizing these scores after dividing by their known contrasts. An exact device obeys
$$
                    H_j A_w P=F_j G_w,\qquad |w|\le 6-j .
$$
Only actions before the first release enter $w$. Release instruments may use arbitrary private environments discarded within a step. Subsequent turns can even be changed at the second stage.

For horizon $h$ set $D_h$ equal to the vertical stack of $F_{h-1}(G_i-I)$ over the eight turns. If $Pw$ is fixed by all first-stage turns, then $D_h w=0$. Here $w$ is a real weight column, possibly signed. In fact the null condition exactly describes agreement of the ideal averages on all histories differing by one inserted **initial** command. It is necessary for this device property. A column passing this statistical test need not be physically fixed.

| $h$ | Single labels incl. 0 | All labels | Rank $F_h$ | Rank $D_h$ |
|---:|---:|---:|---:|---:|
| 0 | 2 | 2 | 2 | 0 |
| 1 | 5 | 8 | 8 | 3 |
| 2 | 17 | 26 | 26 | 21 |
| 3 | 39 | 64 | 63 | 57 |
| 4 | 73 | 124 | 113 | 101 |
| 5 | 100 | 185 | 131 | 130 |
| 6 | 116 | 227 | 135 | 134 |

Thus any invariant mixture at six has **uniform weights**. This does not assert that the uniform mixture must be fixed. The restriction also applies if only the average over commands is fixed for any strictly positive supplied weights, by equality in the squared Hilbert–Schmidt norm inequality.

<!-- page -->

## 32.5 · Why the sixth turn matters

Compute the labels recursively. Start both sets at $\{0,1\}$. Enlarge the single set by applying each turn to the old set. Enlarge the double set by applying each turn to its old set and adjoining the XOR with 1 of the **new** single set. A pair either has an initial turn before either question, or its first question is at cut zero. This proves completeness in the physical order. [balance.py](balance.py) checks each rank with modular minors and exact integer null vectors.

At five the null space is the constants plus $\ker F_5$, since $D_5$ kills both and their dimensions sum to five. Each of the four [integer witnesses](data/balance.json) has eight $+1$ and eight $-1$ entries, all others zero. A small multiple of any one can be added to uniform weights without losing positivity. Thus six is sharp for this statistical uniformity test. No device existence at five is inferred.

There is quantitative stability. Put $N_h=\ker D_h$ and $m_h=8|F_{h-1}|$ counting rows with repetitions in the stack. On $N_h^\perp$,
$$
    \|D_hw\|_2^2\ge \lambda_h\|w\|_2^2,\qquad
      (\lambda_5,\lambda_6)=(6,23).
$$
The certificate adds 100 times the sum of outer products of the indicated null vectors, including the all-ones column, to $D_h^\top D_h-\lambda_h I$. Fraction-free symmetric elimination verifies strictly positive leading minors. The constants are safe bounds.

For a probability vector $w$ let $\eta=\max_i\|A_iPw-Pw\|_1$ in trace norm. Let $\epsilon$ bound total variation error on every fixed tape's **joint answers** through $h$ for every input. A public product score is bounded by one. Comparing two words costs at most $4\epsilon$ plus $\eta$ by contraction. All nonconstant contrasts are at least $1/225$. Therefore
$$
    \operatorname{dist}_2(w,N_h)\le225\sqrt{m_h/\lambda_h}\,(4\epsilon+\eta).
$$
No prior on the positions is required. The test distribution is chosen in the proof.

<!-- page -->

## 32.6 · Real deletion fails already at five

Let $R$ be the rank-50 orthogonal projector from [30.10](../30/CARRIER.md). Project its carrier onto any subspace of dimension $d$ with projector $Q$. Prepare the ray of $Qe_x$ whenever nonzero. At zeros allow **any** replacement. The weights $w_x=Q_{xx}/d$ sum to one and give the mixture $I_d/d$, since the frame sum is $Q$. This survives common depolarization with the maximally mixed state. At six, $Q_{xx}=d/135$ is mandatory, irrespective of the new turns or instruments. More generally this conclusion holds whenever the same weighted mixture is fixed, even after changing the individual writes.

At $d=49$ write $Q=R-zz^*$ for a unit vector in the carrier. At six one needs $|z_x|^2=1/135$. A real vector with these magnitudes cannot sum to zero on an odd number of sites. There is a stronger five-turn obstruction.

On the eleven sites
$$
                    6,\ 9,\ 15,\ 18,\ 20,\ 24,\ 25,\ 26,\ 28,\ 30,\ 31
$$
all four additional null columns in 32.5 vanish. The column of $R$ at 6 equals the sum of its columns at the other ten sites by direct integer multiplication. Thus $z_6$ equals the sum of those ten entries. If $z$ is real up to a global phase, assigning magnitude $c=1/\sqrt{135}$ gives an odd signed sum. Rounding each real entry to $\pm c$ incurs total absolute change at least $c$, including arbitrary signs at zeros. Hence on these sites
$$
   \sum_x \big||z_x|^2-c^2\big|\ge c^2 .
$$
The orthogonal projection of $w$ onto $N_5$ equals $1/135$ on the eleven sites. Consequently its distance is at least $1/(49\cdot135\sqrt{11})$. With $\eta=0$ and $m_5=992$ this forces **some joint TV error greater than $1/260000000$**. This small rigorous floor applies to all pre-release unitaries. A real deletion is a restriction on the write family, even if the device is complex.

<!-- page -->

## 32.7 · A second constraint on every sub-50 solution

For an arbitrary proposed preparation and turns define the real displacement spaces
$$
 {\cal D}_j=\operatorname{span}\{A_w\rho_x-\rho_{wx}: |w|\le j\}.
$$
These are differences at the same ideal endpoint. They have trace zero. The recursion is $\mathcal D_{j+1}=\mathcal D_1+\sum_i A_i\mathcal D_j$ by subtracting the two possible last-step arrivals. Exactness implies $H_{6-j}\mathcal D_j=0$. In particular
$$
                  \dim\mathcal D_j\le d^2-\operatorname{rank} F_{6-j}.
$$
The two-step ceiling at 49 is **2,288**.

**Strict growth.** In every sub-50 solution the inclusions from $\mathcal D_0$ through $\mathcal D_5$ are all strict. Below 35 they are strict through $\mathcal D_6$.

Indeed equality at $j,j+1$ makes $\mathcal D_j$ invariant. Its orthogonal complement is invariant by unitarity. Project $P$ onto this complement. The result intertwines all turns, since it kills every one-step discrepancy. Its kernel is a $G$-submodule killed by $F_{6-j}$. If $j\le4$ this stack includes $\chi_6$ by the suffix $4,2$, whose blind projection is $16Re_6\ne0$. The irreducible $V_{50}$ therefore survives. The invariant Hermitian copy generates a unital star algebra carrying a genuine $G$ action, since the relations hold on its generators. The small-carrier and swapped-block exclusions [30.14–22](../30/WEYL.md) apply to this copy alone. Thus $d\ge50$. Likewise even $\chi_1$ sees the visible irreducible $V_{84}$, so [30.24](../30/ONE.md) forces $d\ge35$ at any such plateau.

These tests go in opposite directions. A sub-50 device must keep generating private differences. If it generates them too quickly, the required answers have nowhere to act.

<!-- page -->

## 32.8 · The generic case is excluded with a sharp count

For each $13\le d\le49$ vary 135 pure writes and eight unitary gates independently. With probability one for smooth full-volume sampling, **even one nonconstant answer through two turns is impossible**. The same is true for generic mixed writes. More precisely order the word blocks by the eight singletons then the ordered pairs of different letters in lexicographic order. On an open dense full-measure set, the first $k$ blocks have displacement rank
$$
                  \min(135k,d^2-1)
$$
through the first saturation. Thus $\lceil(d^2-1)/135\rceil$ blocks suffice and fewer cannot span the traceless matrices by this test. At $d=49$ the last two ranks are 2,295 and 2,400. The first 17 already exceed the ceiling for the two-release six-turn task. This is **not** an impossibility proof for designed gates.

Here is why [generic.py](generic.py) proves the statement without sampling physical devices. Complexify each gate to $g\in GL_d$, acting by $X\mapsto gXg^{-1}$. Complexify each pure write to $xy^\top/(y^\top x)$. A full minor tested modulo 1009 at the specified integer entries, with all denominators units, proves a nonzero rational function. The physical locus is Zariski dense. Indeed $y=\bar x$ is obtained by an invertible complex linear change from two real coordinate lists. The unitary locus is dense in this algebraic sense by the Cayley transform on skew Hermitians, a real form whose complexification gives all matrices. Equivalently clear the denominators and use polynomial uniqueness on a real open box in those parameters. The nonvanishing persists on a full-measure open set, also on perturbing the pure states into full-rank densities. Real Hermitian rank agrees with complex rank after complexifying the span.

The [37 exact certificates](data/generic.json) use fixed arithmetic specializations. Probability here describes a parameter-space null set only. The service is still required pointwise on all supplied inputs.
