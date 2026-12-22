# The cost of a reference depends on the symmetry it must carry

The aligned omissions in O064 leave several possible origins for one complete record. P010–P011 distinguish a route's own reference from a fixed comparative frame. C024–C028 recover a coincidence quotient, while C010–C012 distinguish signed lifts of actions on the same visible points. A common finite model lets one calculate both the number of distinguishable frame readings and the Hilbert dimension required when the same hardware must implement the signed actions. The calculation also isolates when two signed devices can share a representation.

## The predictive quotient and its signed action

Let a finite group $G$ act by left continuation on accumulated histories. Write $r(g)$ for the reply at history $g$. A report can include a panel of comparisons, provided that all of the replies use the specified alignment. The set
$$
K=\{k\in G:r(gk)=r(g)\text{ for every }g\in G\}
$$
is a subgroup. Histories $x$ and $y$ have the same future answers exactly when $x^{-1}y\in K$, since the coordinate $gx$ ranges through $G$ as the continuation $g$ varies. The predictions are therefore indexed by $G/K$. This recovers the subgroup-incidence calculation of C024–C028 with the handedness changed to left continuations, and the translation calculation of O013–O016 when $G$ is additive. The allowed operations in this theorem are total. For partial commands one needs a congruence, for example equality of future replies including observable refusal.

Now specify a normalized phase law $\alpha:G^2\to U(1)$ and require unitary actions on the same initial system with
$$
U_gU_h=\alpha(g,h)U_{gh},\qquad U_1=I .
$$
Associativity requires $\alpha(g,h)\alpha(gh,j)=\alpha(h,j)\alpha(g,hj)$. A coherent comparison of $U_gU_h$ with $U_{gh}$ can stipulate the scalar, with a common phase convention. In a device tested solely by conjugating density operators, the scalar cancels. Replacing $U_g$ by $\lambda(g)U_g$ changes $\alpha$ by the factor $\lambda(g)\lambda(h)/\lambda(gh)$. The dimension formula is invariant under this joint rephasing. A laboratory specification can still fix the allowed phase convention through signed generator equations.

Prepare a common density operator $\rho$ and take the state for history $g$ to be $U_g\rho U_g^*$. One fixed terminal measurement must produce the deterministic answer $r(g)$ after every history. All dimensions for this action and state are charged. For a subgroup $H$, write $d_\alpha(H)$ for the least nonzero complex dimension of a projective unitary representation of $H$ with multiplier $\alpha|_{H\times H}$. The exact cost is
$$
\boxed{\ \dim_{\min}=[G:K]\,d_\alpha(K).\ }
$$

For the lower bound, put $\mathcal H_{gK}$ equal to the span of the supports of all states with history in $gK$. For any two histories in different cosets there is a common unitary continuation after which a single measurement distinguishes them with certainty. Supports of states having certain distinct outcomes of the same measurement are orthogonal. Unitary conjugation preserves orthogonality, so the entire coset spaces are pairwise orthogonal. Each $U_h$ maps $\mathcal H_{gK}$ onto $\mathcal H_{hgK}$ since it takes all generating supports there, and $U_{h^{-1}}$ provides the inverse up to phase. The root space $\mathcal H_K$ is nonzero and carries the specified projective representation of $K$. Every coset space consequently has dimension at least $d_\alpha(K)$.

For attainment, use the algebra with basis $e_g$ and multiplication $e_ge_h=\alpha(g,h)e_{gh}$. The cocycle equation proves associativity. Choose a smallest unitary module $V$ for its subgroup algebra at $K$ and form
$$
\mathcal H=\mathbb C^\alpha[G]\otimes_{\mathbb C^\alpha[K]}V.
$$
For each coset choose a representative $t$. The basis of the algebra splits as a direct sum of right subgroup modules $e_t\mathbb C^\alpha[K]$. Thus $\mathcal H$ is a direct sum of copies of $V$, with those copies declared orthogonal. Left multiplication by $e_g$ sends $e_t\otimes v$ to $e_{t'}\otimes W_kv$ times a scalar of modulus one, where $gt=t'k$ with $k\in K$ and $W_k$ is the chosen subgroup action. This is unitary and has the stipulated multiplier. Initialize a unit vector in the root copy and report the coset's answer by a sum of orthogonal projections. This construction works whether the subgroup is normal or has a nontrivial representation.

The theorem counts quantum dimension. The exact classical visible record has $[G:K]$ labels and can act by permutation of cosets. This count needs only the replies and allowed continuations. Requiring a literal coordinate satisfying a loop increment, as in [Composition](../Composition.md), is another specification. A loop can act as $-I$ on a one-dimensional block even though representing its coordinate in a readable register would need two states. Conversely, a stabilizer can have several generators acting on the *same* visible block with noncommuting matrices. Counting loop signs as one extra readable coordinate then misses the operator requirement.

## Binary stabilizers and the price of an aligned comparison

Suppose $K$ is elementary abelian of exponent two. Define $b:K^2\to\mathbb F_2$ by
$$
(-1)^{b(k,l)}=\frac{\alpha(k,l)}{\alpha(l,k)}.
$$
Reordering products proves multiplicativity of the sign in each argument, and exchanging identical arguments proves alternation. If $\operatorname{rank} b=2p$, then $d_\alpha(K)=2^p$. To see the lower bound, select a symplectic basis for the paired directions. The first member of each pair gives commuting unitaries with common eigenspaces. Their partner unitaries flip the respective sign of the eigenvalue and preserve the others. One nonzero eigenspace generates all $2^p$ mutually orthogonal sign sectors. For the upper bound use one Pauli $Z,X$ pair for each symplectic pair and scalar actions for the radical directions. Multiply each basis generator by a complex scalar so its square agrees with the specified square. Define the other basis products in a fixed order, using the corresponding products of the $e_k$ to fix their phases. Each commutation and square is now the same as in the subgroup algebra, so reduction of products proves the desired multiplication law. This is the central Pauli mechanism used in X017–X024 and X039 in the special case where a single calibrated subgroup and its scalar commutations are prescribed. Those turns also optimize over feasible forms or allow commutators that act differently across directions and blocks. Neither problem is captured by fixing one $b$.

Let a further aligned comparison shrink $K$ to $K'\le K$ and keep the same phase law. Put $R=\operatorname{rad} b$, let $W$ be the image of $K'$ in the symplectic space $S=K/R$, and let $W^\perp$ be taken in $S$. The two exact costs have ratio
$$
\frac{\dim_{\rm refined}}{\dim_{\rm original}}
=2^{\dim R-\dim(K'\cap R)
+\big(\dim W^\perp-\dim(W\cap W^\perp)\big)/2}.
$$
Indeed the coset count increases by $2^{\operatorname{codim}_K K'}$ and the exponent of the block dimension changes from $p$ to $(\dim W-\dim(W\cap W^\perp))/2$. Substitution yields the formula. The refinement is dimension-free exactly when $K'$ retains $R$ and $W^\perp\subseteq W$. In particular an index-two comparison that retains the radical doubles the visible labels while halving the block dimension. If the index-two comparison cuts the radical, the block dimension stays fixed and the cost doubles. This is a test on the subgroup actually measured. A comparison regenerated in the moving frame can leave $K$ unchanged.

O063–O064 supply the distinction needed here. For an aligned basis and fixed probe $p$, the new data include $B(e_i,g^{-1}p)$ for all originally missing roles $i$. The survivors already agree, so equality of the new data for $g,h$ means $g^{-1}p=h^{-1}p$. The probe therefore reduces the residual pointwise stabilizer. Transporting the probe with the restored basis instead gives $B(ge_i,gp)=B(e_i,p)$ and adds no condition. For the binary additive calibration of P011 the two field triples may both be shifted by $(r,s,r+s)$, exactly the two-dimensional translation kernel of the four mixed readings. An external linear anchor to either field cuts that kernel by its actual restriction. The dimension-free criterion would apply to such a calibration if a projective operator law were separately supplied on its residual group. The four P011 equations determine the kernel and leave that law free.

The same separation appears in J015's common frame. Endpoint tomography sees the rotation path through its action on the three-dimensional preparation coordinates. Retaining homotopy classes lifts the rotations to their quaternion double cover. A sign around a closed rotation can enter a coherent comparison with a calibrated path. It cancels in conjugation on density operators. J015 obtains the rotation action from a mixing law and return moments, with a separate closure argument in a compact group. The finite formula above concerns only tests that already supply a finite action and its multiplier.

## Two sharp controls for coherent composition

Take $G=\mathbb F_2^3$, $r(g)=g_3$, and
$$
\alpha(g,h)=(-1)^{g_2h_1}.
$$
The invisible stabilizer is $\langle e_1,e_2\rangle$ and has commutator rank two. Each fixed answer therefore needs a two-dimensional Pauli block. An explicit device is
$$
U_g=X^{g_3}\otimes X^{g_1}Z^{g_2},
\qquad \rho=|00\rangle\langle00|,
$$
with the first bit read in the computational basis. Its dimension four is exact. With $\alpha=1$ the answer and every ordinary history reply stay the same, and the first bit alone gives the exact dimension two. In the signed device the commutator of the first two coordinate actions is $-I$. Against an identity branch it supplies a sharp relative phase. Adding $g_1$ to the compulsory terminal report doubles the number of outputs but costs no dimension. The original support and Pauli actions can be retained, reading both computational bits. This realizes the radical-preserving index-two case.

For two copies initially at the joint identity, independent continuations give control group $G\times G$, stabilizer $K\times K$, and multiplier $\alpha\boxtimes\alpha$. There are four distinct joint answers and the restricted commutator has rank four. The minimum is sixteen. If the permitted action is only the same $g$ on both arms, the generated histories are diagonal and the joint report is $(g_3,g_3)$. The multiplier on that diagonal is $\alpha^2=1$. An exact joint device has dimension two, provided only the joint control and joint report must be realized. Requiring separately executable signed arm actions restores the independent contract. More generally a homomorphism $\varphi:H\to G_1\times G_2$ gives the pullback multiplier
$$
\alpha_H(h,k)=\prod_{j=1}^2
\alpha_j(\varphi_j(h),\varphi_j(k)).
$$
The joint predictive stabilizer is $\bigcap_j\varphi_j^{-1}(K_j)$ when each projection $\varphi_j$ is onto. For nonsurjective projections, first recompute the future stabilizer inside each projected action group. In the binary case the two commutator forms add on the joint stabilizer. Equal forms cancel over $\mathbb F_2$, while independent directions add ranks. This is the coherent analogue of the difference between synchronized and independent controllers in C029–C032 and [Growth](../Growth.md).

A second control locates information which this dimension calculation deliberately leaves to the phase convention. On $\mathbb F_2^2$ the representatives $X,Z,XZ$ have squares $(+I,+I,-I)$. The representatives $iX,iZ,(iX)(iZ)$ have squares $(-I,-I,-I)$. The resulting signed groups are dihedral and quaternion, respectively. The scalar commutator form agrees, the conjugation action agrees, and the minimum complex block dimension is two in each. But changing representative by a **sign** preserves every square. Only the quaternion version permits all three nonzero cosets to be cycled by a signed automorphism: its generators may be sent to the second generator and the product, cycling their cosets. The dihedral version has exactly one coset whose lifts square to $-I$. This recovers the obstruction tested in C010–C012 and prevents using the dimension or commutator alone as a proxy for that test. The higher-degree bulk and reassociation data of C034–C038 require their own coherence equations.

## The measurement hypothesis matters

In B005–B012 the delayed test annihilators track what the instruments can see. For a unitary menu of the present kind a fixed effect $E$ gives the profiles
$$
r(g)=\operatorname{tr}(E U_g\rho U_g^*).
$$
Its group orbit of pulled-back effects determines the profile, and the differences orthogonal to its linear span are invisible. This is the stable-kernel mechanism in the [One Bit volume](../volumes/B.md). Certain deterministic outcomes, used in the dimension proof, make invisible classes a very special case. For instance, let a cyclic group of order three rotate a qubit through three trine states and choose the effect projecting onto the initial state. The yes probabilities are $1,1/4,1/4$ around the cycle. Shifting the question distinguishes all three starting profiles, yet one qubit implements every shifted test. Counting profiles as three orthogonal subspaces would give a false lower bound. B014–B016 also impose simultaneous order and physical instrument constraints on noisy trials, so they require additional arguments. The trine control here only concerns the fixed terminal effect.

The recurrence in [Growth](../Growth.md) is relevant once a menu can merge distinct required reports and the same reversible device must execute arbitrary words through a deadline. The finite group model already supplies reversible commands. Its lower bound comes from carrying the local representation of the invisible stabilizer along with the exact report. The new results here are the dimension formula, the exact change under an anchored comparison in the binary case, and the two-copy control. They use explicit calibration, total group actions and the stipulated readout contract. A bare table of charge and otherness fixes none of those three inputs.
