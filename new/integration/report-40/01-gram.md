# 40.1 · The joint Gram as a Fourier constraint

## What is forced

**Theorem 1.** In any aligned F8 product chart of any perfect sender with $Q\le32$, at least $3/254$ of the total squared retained Pauli response lies **outside every binary eight-space**. At least $1/36$ lies outside every binary nine-space projecting onto both full slots. This includes arbitrary complex entries, all retained spectra and no gate bound.

In particular the responding labels span at least nine binary dimensions. At equality the message must read a nonconstant sharp local skew Pauli question. Hence at retained ranks 23 through 25 the dimension is at least ten. The theorem prices response support. It does not equate its binary dimension to the number of transmitted qubits.

## What is supplied

Continue [Report 39](../report-39/README.md) at f494e6a7f75d83c275ecf0a9c6c38b0ca5d71de1. Use the [common chart theorem](../report-34/01-reduction.md) with its [finite group input](../report-34/02-group.md). Minimum 256-dimensional closed writer, two writes, F18 optional signed turns, latest-line and coherent recovery as alternative requests. Only the path owner has coherent path control, with actual phases. No intermediate release, disposal, shared state, extra record or free flag.

An isometry $V:\mathbb C^D\to E\otimes M$ with $D=256$, $\dim M=Q$, has complementary channels $N$ to the remainder $E$ and $L$ to the message $M$. Put $T=N(I/D)$ and $R=L(I/D)$. Perfect recovery forces $N$ constant on real products. This uses the full legal language. Complex inputs below are analytical tests of matrix identities. The legal experiment gains no preparations.

## Minimum repair and proof

**Formulate.** On the joint F8 label group of size $D^2$ write $P_v$ for Hermitian signed representatives, with transpose signs $(-1)^{q_A(v)},(-1)^{q_B(v)}$ on the two slots. The polar $\omega$ is the sum of the two incidence forms. Define
$$
 p_v=\|N(P_v)\|_F^2/D,\qquad m_v=\|L(P_v)\|_F^2/D.
$$
These real readings are independent of Pauli phase conventions. By real polarization $p_v=0$ on nonzero simultaneous charge zeros. At identity $p_0=D\operatorname{Tr}T^2\le Q$ because $VV^*\le I$, and $m_0=D\operatorname{Tr}R^2\ge D/Q$. The volume bound and the actual-support convention give $8\le r\le25$ by [39.1](../report-39/01-descent.md).

**Compare both outputs.** The exact transform is
$$
 p_v=D^{-1}\sum_w (-1)^{\omega(v,w)}m_w .
$$
Indeed swap on two inputs is $D^{-1}\sum_w P_w\otimes P_w$. Conjugating the first leg by $P_v$ inserts the signs. Apply the two copies of $V$ and trace against message swap. Moving input swap through the copies produces total output swap, which cancels message swap and leaves retained swap. This argument also works for a general linear array. The dimension and normalization bounds require the full isometry. In particular $P=\sum p_v/p_0=D m_0/p_0\ge D^2/Q^2\ge64$. In what follows $f=p/p_0$ is nonnegative and positive definite, with $f(0)=1$. Thus $f$ is an average of binary characters with weights $m_w/(D p_0)$. These weights are proof coefficients, without a distribution on commands.

**Eight dimensions.** On any seven-space, [the common plane lemma](02-plane.md) gives a binary plane of simultaneous zeros. The four character restrictions on it have equal mass by Fourier inversion. Thus the trivial character on the seven-space has weight at most $1/4$, so the sum of $f$ there is at most 32. In an eight-space each nonzero point lies in 127 of the 255 hyperplanes. The origin lies in every one. Therefore
$$
 P_{\mathrm{in}}\le 1+255\cdot31/127=8032/127,\qquad
 1-P_{\mathrm{in}}/P\ge3/254 .
$$
This strict result needs the common Gram. Separate one-slot normalizations need not imply $p_0\le Q$.

**The signed return.** Write $s_A,s_B,s_{AB}$ for the sums of $f$ against the signs of the two charges and their sum respectively. The simultaneous zero test reads
$$
                      4=P+s_A+s_B+s_{AB}.                         \tag{1}
$$
The global return satisfies $|s_{AB}|\le D/p_0$. To verify it let $x=\operatorname{vec}V/\sqrt D$ and $J$ its marginal on the inputs and $E$. Pauli expansion gives $\operatorname{Tr}(J J^{\Gamma_{AB}})=p_0 s_{AB}/D^2$. The same contraction equals $\langle C,C^{\Gamma_E}\rangle/D$ with $C=VV^t/\sqrt D$, as in [37.1](../report-37/01-exchange.md). Explicitly, each input index is shared by two unbarred or two barred entries, each message index pairs straight and the retained indices cross. Partial transpose permutes entries. The **full** Gram gives $\|C\|_F=1$, proving the bound. In particular $D/p_0=P/m_0\le P/8$.

**Nine dimensions.** On a nine-space projecting onto both slots each local quadratic has a one-dimensional kernel of projection. Its Walsh transform is zero off the annihilator of that kernel and otherwise $\pm32$, with $+32$ at zero, by the four hyperbolic pairs. Restrict the positive character average for $f$ to the nine-space. The weight of its trivial character is $P_{\mathrm{in}}/512$. Each local signed sum there is at least $-32+P_{\mathrm{in}}/8$. Outside, each is bounded below by $-O$ where $O=P-P_{\mathrm{in}}$. Equation (1) gives
$$
             4\ge 9P/8-64-9O/4,\qquad O/P\ge1/2-272/(9P)\ge1/36 .
$$
Neither step imposes exchange symmetry.

**Exact support and execution.** Let $H$ be the binary span of the positive responses. A word $w$ lies in $H^\perp$ precisely when $N(P_w X P_w)=N(X)$ for every $X$, by character testing on the basis. Equivalently $P_w$ is readable sharply on $M$. Indeed equality of the channels identifies all inner products among the message vectors obtained by contracting $V$ against each input and retained bra before and after applying $P_w$. Mapping each vector to its partner thus gives a well-defined isometric involution on their span. Conversely a sharp reading intertwines by saturation, so tracing the message gives invariance. There is also a scalar certificate $m_w=m_0$, by positivity and the inverse transform. This argument uses the actual span and requires no additional register.

If $\dim H=9$, one projection misses at least one direction. A polar annihilator there supplies a local sharp message question. By [39.3](../report-39/03-reading.md) it must have charge one, and $r\le22$. Every local subspace of such labels has dimension at most two, since the indicator of nonzero in dimension three has Boolean degree three. Thus both projections have rank at least six.

## Next irreducible reduction

Low binary span is now a falsifiable obstruction. A general non-Clifford isometry can spread over the entire label group. Neither the Gram nor the force calculation here bounds that span above by eight.
