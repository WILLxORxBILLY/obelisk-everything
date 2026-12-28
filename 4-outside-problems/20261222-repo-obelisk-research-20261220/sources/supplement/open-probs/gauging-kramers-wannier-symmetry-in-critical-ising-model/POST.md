# What fails when one tries to gauge the Ising duality, rather than the spin flip?

**Partial result.** On a periodic Ising spin chain, a projector that acts trivially on even one spin and individually commutes with the Kramers–Wannier operator is either zero or the identity. There is also an exact obstruction that applies to maps **into an arbitrarily enlarged Hilbert space**: the proposed sum of defects must be a positive operator on the *original* chain. We classify this test for a family containing any number of translates of the duality defect, but no pure translation defects. Neither result rules out every gauging of a spatial symmetry.

## Conventions and what is to be gauged

The Hilbert space is $(\mathbb C^2)^{\otimes L}$, $L\ge2$, with periodic indices. In units of the critical coupling,
$$H=-\sum_j(X_j+Z_{j-1}Z_j),\qquad \eta=\prod_jX_j.$$
Put $B_j=Z_{j-1}Z_j$. Use $T$ for a shift **to the left**, so $T X_jT^{-1}=X_{j-1}$. This is the inverse of the translation called $T$ by Seiberg–Seifnashri–Shao. With their normalization of $D$, their Eqs. (1.5), (2.1), (2.65) give [2]
$$DX_j=B_jD,\quad DB_j=X_{j-1}D,\quad D^2=(1+\eta)T,\quad D^\dagger=T^{-1}D,\quad \eta D=D\eta=D,\quad [D,H]=[D,T]=0.$$
In the computational basis a real representative is $D_{yx}=2^{-L/2}(-1)^{\sum_j x_j(y_j+y_{j-1})}$, normalized with positive vacuum entry. The two intertwiners follow by flipping an input or output bit. In the product of two kernels, the intermediate character sum vanishes unless the output is $Tx$ or its bitwise complement; both surviving entries are 1. Flipping all bits of either argument preserves the kernel. In particular $D^\dagger D=DD^\dagger=1+\eta$.

The source paper treats finite **internal** symmetries. Its prescription requires a defect algebra with unit and multiplication obeying local Frobenius, associativity and separability identities; the resulting Gauss projectors on the enlarged system commute. Its gauging map obeys $G^\dagger G=A$ and intertwines local symmetric Hamiltonians with local gauged ones (Sec. 4, Eqs. (4.3), (4.10)–(4.15)). Its worked $1+\eta+D$ example is **Rep$(D_8)$, not Ising**. Its Introduction, footnote 1, singles out the translation-mixing KW case as unclear.[1] The known LSM statement concerns the thermodynamic phases of finite-range $D$-symmetric Hamiltonians: gaplessness or symmetry breaking, with a multiple of three sectors in the gapped case. It does not assert that no finite-dimensional gauging map exists.[2]

## 1. A local Gauss projector on the original spins

**Proposition.** If $[Q,D]=0$ and $Q=I_i\otimes q$ for any one site $i$, then $Q=cI$. Neither self-adjointness of $Q$ nor translation covariance of a family of constraints is assumed. The support bound is sharp in the sense that nonscalar full-support projectors exist: $(1+\eta)/2$ is one.

**Proof.** Write $P=(1+\eta)/2$. The range of $D$ is $P\mathcal H$ and the kernel is $(1-P)\mathcal H$, since $D$ vanishes on odd parity and $D^2=2T$ is invertible on even parity. Thus $Q$ preserves both sectors. On the even sector its restriction commutes with $D_+$, hence with $T_+=D_+^2/2$. It commutes with $X_i$ because it misses $i$. Translation then gives commutation with every $X_j$; conjugation by $D_+$ gives commutation with every $B_j$. In the simultaneous $X$ basis the even strings have distinct joint eigenvalues, so $Q_+$ is diagonal. A bond flips two adjacent signs. Such flips connect all even strings (move a minus sign to another minus sign and annihilate the pair), so every diagonal entry is the same. Finally $(Q-cI)P=0$. Taking the partial trace over the omitted site kills the term containing $X_i$ and gives $q-cI=0$. For a projector $c\in\{0,1\}$. This does not require a spectral gap. ∎

**Comparison with the closest prior result.** Shao, Sorce and Srivastava already obtain a trivial algebra on every proper region in Eq. (5.9). They define that algebra in Eq. (5.7) by simultaneous commutation with $D,\eta,T$.[12] Here only commutation with $D$ is imposed. The distinction is real on the full chain: $(1-P)X_i$ commutes with $D$ because both products vanish, but its one-site translate is different on odd parity. The finite-ring refinement is that omitting just one spin closes this gap. The full-support conclusion for the *simultaneous* commutant is not new.

A sum of local terms can commute with $D$ without its individual terms commuting; $H$ itself is an example. A lifted constraint need not commute with the original $D$ either. Thus one cannot turn this proposition into a general Gauss-law no-go by simply dropping the word *individually*.

There is a separate, nonlocal escape from the projector test. With $E=D/\sqrt2$, the candidate $F=(P+E)/2$ satisfies $F^2-F=P(T-I)/4$. It is a projector at $L=2$, where $T$ is the identity on even states, and fails for every $L\ge3$. If $Q_0=L^{-1}\sum_{a=0}^{L-1}T^a$, then $Q_0(P\pm E)/2$ **are** orthogonal Hermitian projectors: on momentum zero, $E^2=P$ and $E^\dagger=E$. This is a global spectral projection, not a local gauging construction.

## 2. Which translated defect sums can even equal a norm square?

Consider this **specified family** of unit-multiplicity vacuum candidates,
$$A=1+b\eta+\sum_{a=0}^{L-1} n_a T^aD,\qquad b\in\{0,1\},\ n_a\in\mathbb Z_{\ge0},\quad m=\sum_a n_a\ge1.$$
No terms $T^a$ or $\eta T^a$ for $a\ne0$ are included. There exists a linear $G$ with $G^\dagger G=A$ **if and only if** $b=1$, $m=1$, and its unique exponent $a$ satisfies the condition below. This is a classification of the positive-operator prerequisite, **not** an equivalence with gauging.

| Ring | Allowed $a$ modulo $L$ |
|---|---|
| $L=2$ | Both residues; they give the same operator |
| Even $L\ge4$ | None |
| Odd $L\ge3$ | Only $(L-1)/2$ |

**Proof.** Let $u=|+\rangle^{\otimes L}$ and $c=(|0^L\rangle+|1^L\rangle)/\sqrt2$. Both have momentum zero and even parity. Direct kernel summation gives $Du=\sqrt2c$ and $Dc=\sqrt2u$; the same pair appears in Eqs. (4.6)–(4.7) of [2]. The nonzero vector $u-c$ is an eigenvector of $A$ with eigenvalue $1+b-m\sqrt2$. Positivity forces $b=m=1$. Now $C=T^aD$ must be Hermitian. Since $C^\dagger=T^{-a-1}D$ and $D$ maps onto the entire even sector, this is equivalent to $T^{2a+1}=1$ **on that sector**. Its translation order is $L$ for $L\ge3$: the symmetrized orbit of a configuration with exactly one set bit has $L$ distinct positions modulo complementation. At $L=2$ the order is 1; failing to account for this gives a false exclusion. Conversely, for any listed residue $C^2=2P$. On the even sector $A=2I+C$ has eigenvalues among $2\pm\sqrt2$, and on odd parity $A=0$. Its positive square root supplies $G$. ∎

In particular, neither adding output ancillas nor testing $[D,H]=0$ repairs the literal $A=1+\eta+D$ for $L\ge3$. Adding both orientations of $D$ fixes Hermiticity, but the same momentum-zero vector gives $2-2\sqrt2<0$. On odd rings the permitted redefinition shifts the image of a local generator by a distance growing with $L$; the abstract odd-length factorization and its loss of manifest locality were already noted in [2], footnote 22. A positive square root need not be a local defect network. Taking $G=D$ instead realizes $A=1+\eta$: **it gauges the spin flip**, as do the link-qubit Gauss laws in [1], Appendix A. The half-space construction in [2], Appendix B, creates a KW interface for precisely this spin-flip gauging. In the untwisted plus spin-flip-twisted Hilbert space the duality can be invertible and swap charge with twist, Eqs. (2.56) and (4.5) of [2]; invertibility on this enlarged space is not a gauging of $D$.

## 3. Test for a connected Frobenius-algebra MPO ansatz

Suppose the defect action on **finitely many simple boundary labels** has nonnegative integer multiplicities $M$, with the dual acting by $M^{\mathsf t}$, and spin flip by an involutive permutation $S$. Impose the actual two orientation-cancelled rules and spin-flip absorption:
$$MM^{\mathsf t}=M^{\mathsf t}M=I+S,\qquad MS=M.$$
These are necessary in a semisimple based-module realization with those fusion and adjoint rules; they are **not** relations on the spin-basis entries of $D$. Then $M_{ii}=0$ for every label $i$, even if $M$ is not symmetric. Indeed if $Si\ne i$, row $i$ has squared norm 1 but columns $i,Si$ coincide. If $Si=i$ and $M_{ii}>0$, orthogonality to every other row forces all other entries of column $i$ to vanish. Its squared norm would have to be 2, which is not the square of an integer. This also applies to a translate when the translation acts by a permutation commuting with spin flip and the translated matrix has these same Gram identities.

For a connected separable algebra $A$ in the usual internal semisimple setting, the regular right $A$-module $i=A$ is simple because $\mathrm{End}_A(A)\simeq\mathrm{Hom}(1,A)$ is one-dimensional. By the free-module adjunction $\mathrm{Hom}_A(D\otimes A,A)\simeq\mathrm{Hom}(D,A)$, the multiplicity of $D$ in $A$ must be exactly $M_{ii}$. The zero-diagonal test therefore rules out a connected algebra with a KW summand **within this ansatz**. Unlike a failure of a fiber functor, it tests partial connected defect sums as well. The internal Ising case fits the known classification of Tambara–Yamagami module categories; it is not a new categorical classification.[14] On the physical lattice the fusion of two co-oriented defects changes the lattice by a translation; its defects need not form a finite internal fusion category ([2], Sec. 1.2 and Appendix E). A positive-integer action on simple boundary labels with adjoints as above must be justified for a proposed geometric gauging, not assumed for all such gaugings.

## 4. An explicit twist completion, not a gauging of KW

For $a,b\in\{0,1\}$ let $a$ be the input spin-flip spatial twist and $b$ the output twist. Write $H_a=-\sum_j[X_j+(-1)^{a[j=0]}B_j]$, $P_b=(1+(-1)^b\eta)/2$, and $N=2^L$. The following are matrix blocks from the input copy $a$ to the output copy $b$:
$$U_{ba}(t,s)=(2N)^{-1/2}(-1)^{\sum_j s_j(t_{j-1}+t_j)+b s_0+a t_{L-1}}.$$
This formula fixes the phases and the cut at the bond $(L-1,0)$. Single-bit flips give $U_{ba}X_j=(-1)^{b[j=0]}B_j U_{ba}$ and $U_{ba}(-1)^{a[j=0]}B_j=X_{j-1}U_{ba}$, so $U_{ba}H_a=H_b U_{ba}$. Complementing the input or output gives the signs $(-1)^b$ or $(-1)^a$. The Gram sum over $t$ vanishes unless the two inputs are equal or complementary, giving $U_{ba}^\dagger U_{ba}=P_b$. For fixed $b$, the blocks from different $a$ have orthogonal output parities. Hence the assembled $U$ on $\mathcal H_0\oplus\mathcal H_1$ is unitary. In the round-trip sum the binary output must be $Ts+a e_{L-1}$ or its complement, yielding $U_{ab}U_{ba}=(-1)^{ab}X_{L-1}^{a}TP_b$. The $(0,0)$ block is $D/\sqrt2$.

An independent circuit computes $u_j=s_j+s_{j+1}$ for $j<L-1$ with ascending CNOTs and keeps $r=s_{L-1}$. A Hadamard on $r$ outputs $b$; controlled-$Z$ gates contribute $(-1)^{b\sum_j u_j}$ so that the net phase in $b$ is $(-1)^{b s_0}$. Hadamards on $u_j$ and $a$ output $q_j$ and $y$, and CNOTs form $t_j=q_j+y$, $t_{L-1}=y$. This is a sequential circuit with a single background twist wire, not a new local gauge field on every link. The sector exchange is known.[2][13]

## 5. The bare defect algebra cannot connect the sign blocks

Projecting the one-dimensional cyclic span onto momentum zero gives
\(\mathbb R[D]/(D^2-2)\cong\mathbb R\times\mathbb R\), with
\(P_\pm=(1\pm D/\sqrt2)/2\).  In this algebra every element is diagonal in
the \(P_\pm\) basis, so no algebra element \(x\) satisfies \(xP_+=P_-\).
Equivalently, the only orthogonal splits of \(1\) are
\((P_+,P_-)\), \((P_-,P_+)\), \((0,0)+(1,1)\), and \((1,1)+(0,0)\).  Thus the
bare defect algebra alone cannot connect the two Kramers–Wannier sign blocks.

This is a no-go for the narrow class of gauging maps built from the bare
defect algebra in the momentum-zero sector.  It does not rule out a gauging map
outside that algebra, a linear map on an enlarged Hilbert space, or an
enlarged anomaly-free sector.  The mobile-hole construction is such an enlarged
model, but it is not a full gauging.  The remaining question is whether a local
normalized summing rule can supply an off-diagonal map outside the bare
algebra, or whether the anomaly forces every admissible rule to stay diagonal.

## Verification

- `KramersWannierGauging.lean`: `periodic_bond_proper_support` proves the proper-support theorem from the parity, square and bond intertwiner identities, without a spectral gap assumption or a finite-ring enumeration. `evenProjector_commutes` and `evenProjector_nonscalar` give the full-support control. `BoundaryMultiplicity.lean` proves the nonnegative-integer zero-diagonal test; putting a geometric gauging into that ansatz is a separate requirement.
- `momentum-zero/MomentumZeroFull.lean`: certifies the concrete idempotent identities, \(D^2=2\), \(\eta=1\) from \(\eta D=D\), the absence of \(xP_+=P_-\), and the four idempotent splits. It compiles with `-DwarningAsError=true` and has no `sorry`/`admit`/`native_decide`; the printed axioms are `[propext, Classical.choice, Quot.sound]`. A native eight-row core recovery panel recovers with zero auxiliary repair and the compiled decoder returns the target IDs.
- `mobile-hole/MOBILE_HOLE.md`: exact zero-residual mobile one-hole flat sectors at \(L_a=8,16\), with a cross-link to this bare-algebra no-go.
- `reproduce_finding.py`: exact integers for every $L=2,\ldots,10$. The twist blocks and periodic defect were checked column by column with the sign kernel and the Clifford circuit. The periodic even block was also checked column by column, up to a single global phase per size, with the ordered spinorial lift of antiperiodic Majorana translation. The script checks the all-plus column in the $X$ basis both ways. Signed Pauli orbits give commutant dimension 1 for every proper interval length; direct matrix ranks independently certify small rings. The PSD dressing residues and the boundary-matrix test have independent finite checks as well. Run `PYTHONDONTWRITEBYTECODE=1 python3.12 -B reproduce_finding.py` without `-O`.

## Prior work and scope

Seiberg–Shao obtain KW from Majorana translation after tracking spin structure and the parity projection.[3]
Seifnashri–Shao's cluster-chain result concerns an anomaly-free internal category, not this Ising defect.[4]
Pace–Chatterjee–Shao gauge a discrete momentum symmetry in the XX chain to realize lattice T-duality, not KW in the single Ising chain.[5]
The categorical gauging/duality equivalence uses a chosen algebra and module category.[6]
Inamura computes the KW index $\sqrt2$ in his orientation (Eq. VI.81) and separates the two fusion orientations.[7]
Seifnashri–Shao's non-invertible QCA framework treats KW as a locality-preserving channel and analyzes its sequential circuit; a channel on local observables is not a set of dynamical Gauss constraints.[8]
The continuum distinction between gauging a line algebra and the duality interface it produces is explicit in the generalized orbifold construction.[9]
Seifnashri proves an obstruction for translation-preserving gauging of invertible internal symmetries with an LSM anomaly; that is not a general theorem about gauging a non-invertible translation itself.[10]
The wave-function MPO construction, interval-algebra results, and the bond-algebra criterion for invertible KW implementations address different questions from the existence of a local gauging of KW.[11][12][13]

The comparisons above position these results as finite-ring tests on candidate constructions. They are not claims of priority for the duality algebra, the odd-length redefinition, or the Ising anomaly. What remains is either a local gauging with genuinely mobile translation defects outside the bare defect algebra, or a proof that any such intrinsically spatial gauging must satisfy a condition strong enough to imply an obstruction. Projecting onto momentum zero, choosing a cut, or adding a defect sector alone does not supply that proof. The bare defect algebra alone cannot connect the two sign blocks; a connected full gauging is not constructed here and is not ruled out here.

## Sources

[1] https://arxiv.org/abs/2503.02925v2
[2] https://arxiv.org/abs/2401.12281v2
[3] https://arxiv.org/abs/2307.02534v3
[4] https://arxiv.org/abs/2404.01369
[5] https://arxiv.org/abs/2412.18606v2
[6] https://arxiv.org/abs/2509.22051
[7] https://arxiv.org/abs/2602.12053
[8] https://arxiv.org/abs/2611.22928
[9] https://arxiv.org/abs/2311.17044
[10] https://arxiv.org/abs/2308.05151
[11] https://arxiv.org/abs/2410.06727v2
[12] https://arxiv.org/abs/2503.20863v1
[13] https://arxiv.org/abs/2609.20090v2
[14] https://arxiv.org/abs/1010.4333v2
