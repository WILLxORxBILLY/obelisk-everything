# 27.3 · A late question, a stream and a closed update

## Theorem F · A common cut test with three different compositions

At a cut, fix the admissible past inputs, **one** encoder, all permitted independent suffix preparations and the normalization of every test. For all-input, deterministic binary measurements with target effect $P$, let
$$
 P_\sigma=\operatorname{Tr}_{\mathrm{suffix}}[(I\otimes\sigma)P].
$$
Every implementation with total intermediate dimension $D$ gives a unital completely positive map $E^*:M_D\to M_{\mathrm{past}}$ and effects $F_\sigma$ satisfying $E^*F_\sigma=P_\sigma$. Indeed contract the remaining circuit against the supplied suffix. For a single delayed classical menu this condition, one effect per allowed question, is sufficient by applying the dual channel then measuring. For a multi-outcome request the lifts must sum to identity. For a stream one needs a **chain** of such encodings with $E_{k+1}=A_{k+1}(E_k\otimes\mathrm{id})$ on the full input, with CPTP links, and the required terminal effect. Necessity is by cutting after every step and sufficiency by composing the links. Checking only independent program states need not certify arbitrary entangled inputs unless they span the required operators. For the closed command model the common-letter Gram constraints of §27.2 replace the disposable links. In the channel version include input columns and a common Kraus label in each history, preserving their full Gram.

A consequence valid with nonsharp effects is $\dim_{\mathbb C}\operatorname{span}\{I,P_\sigma\}\le D^2$. For sharp projections each lift lies in the multiplicative domain since $P_\sigma^2\le E^*(F_\sigma^2)\le P_\sigma$. The lift algebra therefore surjects onto the algebra of tests. If this algebra is $\bigoplus_i M_{d_i}\otimes I_{m_i}$ then $D\ge\sum_i d_i$ by the structure of finite-dimensional star quotients. At a static cut this is attained by retaining one copy per block and tracing multiplicities. This is the sharp-sector step of [Cuts](../capacity/Cuts.md). The same step fails already for $(I+\eta X)/2,(I+\eta Z)/2$ with $0<\eta\le1/\sqrt2$. Their algebra is full yet both are read from a classical four-valued POVM $(I+\eta(aX+bZ))/4$. Even the dimension lower bound from a generated algebra fails for sufficiently noisy large menus, as below.

## The historical witness boundary

The recovery receipt in [Ledger](../capacity/Ledger.md) binds the joined parts of T01 and T05 and the December reduction chapters. Joined SHA-256 is e02450436be628889c76b7e10701879ec8439fb4ee8c80e970812fea1487901c. The Portfolio and Atlas passages including G00935–36 and G00942–45 are reports of results. The available recovery records explicitly flag missing source artifacts. In the checked tree, archive passages and peer listings I did not locate the following witnesses.

* For the **ring versus column** claim, the actual normalized effect, success instrument and denominator, two ordered lists of the 120 inputs, allowed side channels and control, lower cut or algebra witness, and compatible upper circuit with a ledger of classical and quantum storage. A varying postselection denominator destroys the linear cut argument. A raw operator Schmidt span on 120 qubits has dimension at most $4^{60}$ and alone cannot force 73 qubits.
* For the **local delayed binary/ternary** construction, the local operators, encoding and exact reduced blocks (including the marker and momentum restrictions), normalization and error thresholds. Two projectors have blocks of size at most two by the principal-angle decomposition. The reported larger algebra for two tests with more outcomes needs the actual generators. A reported correction of marker size does not supply them.

Accordingly the historical dimension ratio $\ge2^{65}$ is conditional on matching resource and success conventions. Neither the stabilizer cut product for a pure emitted state nor the closed reset theorem proves that claim. The following explicit control verifies the mechanism on a **new** effect. It is not a reconstruction of the missing effect.

## Theorem G · Same effect, exactly 73 versus 8 qubits in a specified stream

Use 73 data qubits, an eight-qubit computational program (basis $b$ selecting $Z$ or $X$, then seven address bits $a$ in most-significant order), and 39 tail qubits. Map $a\ge73$ to site zero, otherwise to $a$. On all 120 qubits the binary observable is
$$
 O=\sum_{b,a}|b,a\rangle\langle b,a|\otimes B_{b,j(a)}\otimes Z^{\otimes39},
 \qquad P=(I+O)/2.
$$
Here $B_{b,j}$ acts on a single data site. Success is one on **all** inputs. One pass, known ordered input wires, arbitrary step-dependent CPTP maps, no intermediate outputs, peak dimension **between** arrivals including classical branches. The wire position is fixed by the network, not available as an extra dynamic register. A uniform autonomous machine or storage of consumed wires would have a different bill.

* Data, program, tail. At the data cut basis-program suffixes and fixed even tail recover all local $X_j,Z_j$, generating $M_{2^{73}}$. This forces $2^{73}$. Store all data. When the basis arrives, measure every data site in this basis, retaining just 73 bits and no basis flag. At the first index bit replace this by the table of at most 64 remaining addressed values (including aliases). Halve until one bit remains, then toggle by the tail parity.
* Program, data, tail. There are 146 distinct sharp programmed effects. In a dilation of the remaining processor a program support vector $p$ for projection $P_p$ satisfies $FV_p=V_pP_p$ for the common terminal projection $F$ and the input isometry $V_p$. This holds for every such vector since a sharp effect is extreme and the program density dominates a small multiple of each support projector. Taking mixed matrix elements in two ways gives $\langle p,q\rangle(P_p-P_q)=0$. Thus even distinct incompatible probes with no deterministic common separating input force orthogonal programs. Before the program completes, at most 128 prefix values suffice. Then retain the 146 labels. After $k\ge1$ data sites at most $2(73-k)+2$ states suffice, counting a completed sign as two states and dropping all its program information. Finish by tail parity. The exact peak dimension is 146, requiring eight whole qubits.

Both procedures implement the same effects by expansion in the program basis and marginalization of the unselected measurements. This proves equality also on entangled inputs. All counts include flags. The 39 parity wires can each change the answer. Intermediate disposal is essential to the stated upper protocols.

## Theorem H · An exactly nonsharp alternative

For $m$ data bits let a late request $j$ ask for the sign at $j$ flipped with specified probability $0<e<1/2$. No joint response or output history. In the sequential command game the newest full $m$-bit string is the letter, every letter legal, with exact marginal probabilities on every stop. The **exact** classical and quantum rates in bits per update are
$$
 m[1-h_2(e)] .
$$
Indeed the entropy telescope on independent uniform letters gives at each update at least $\sum_j I(X_j;M)\ge m[1-h_2(e)]$ by independence, the chain rule, separate decoding and binary Fano. For the matching upper implement the stronger joint product of independent binary channels by §27.2, faithful with capacity equal to the bound. This deliberate joint completion costs nothing here. If instead the question is fixed before acquisition, a single requested bit repeated as the latest answer costs $1-h_2(e)$. If only a fixed source-weighted mixture can be requested, the sampler can be constant. Precision of the probabilities is exact throughout.

There is also a different **static** statement. For one block of $m$ bits with arbitrary joint access at preparation and one late index, the least log dimension of a common record is $m[1-h_2(e)]+o(m)$ even with exact probabilities. The same holds for all-input diagonal qubit effects by measuring in the computational basis at preparation. The lower bound is the same information argument. Here is an exact upper without any free shared seed.

1. Let $\delta=m^{-1/4}$ and take $m$ sufficiently large. Cover the cube by balls of integer radius $\lfloor(e-2\delta)m\rfloor$. Independent uniform centers numbering $\lceil(m+1)2^m/\mathrm{vol}\rceil$ suffice by the union bound, of log size $m[1-h_2(e)]+o(m)$ by Stirling. Fix a deterministic nearest center.
2. Conjugate the approximation by a uniform bit translation and permutation. Every input and coordinate now has the same error $e_0\le e-2\delta$. Put $p=m^{-1}$ and mix with a fair sign readout to reach $e'=(e-p/2)/(1-p)$, still above $e_0$ for large $m$. Sample a polynomial list of such conjugations so every input and coordinate has mean error within $m^{-3}$ of $e'$ after the mixture. For example $2m^8$ independent conjugations suffice by Hoeffding and a union bound over $m2^m$ entries. Fix that list. Charge its random index as part of the record.
3. With probability $p=m^{-1}$ use a separate correction branch. Given input $x$, its required mean sign at each coordinate is
$$
 c_j=\big((1-2e)x_j-(1-p)b_j(x)\big)/p ,
$$
where $x_j=\pm1$ and $b_j(x)$ is the main branch mean. Because $(1-p)(1-2e')=1-2e$, $|c_j|\le 2m^{-2}$, so sample one uniform coordinate and a sign of conditional mean $m c_j$ at that coordinate. A mismatched query outputs a fair sign. This uses only $2m$ extra states in a direct sum. The resulting answer is exactly as required. The construction allows arbitrary stochastic preparation depending on the full input and does not assert a low-work streaming encoder.

As a consequence even the commuting effects for all coordinates generate the entire diagonal algebra of dimension $2^m$, yet the required record is exponentially smaller. For the noncommuting variant replacing $O$ in G by $\eta O$, $\eta=1-2e$, the data-first cut still costs at least $73[1-h_2(e)]$ bits and $\tfrac12\log_2 147$ bits by restricting to $Z$ basis inputs and by linear span respectively. An upper in a general $m$-site version is to retain a uniform cyclic subset of $k=\lceil\eta m\rceil$ consecutive qubits with its start, measure the selected sites at the basis arrival, use a fair sign for a missing site and attenuate a selected sign by $\eta m/k$. Retain the start with the $k$ measured bits until the address is consumed, with the partial address as needed. One safe implementation stores the prefix too, costing at most $2^{\lceil\log_2 m\rceil}m\,2^k$ states. In particular even a full generated matrix algebra need not force full dimension for noisy delayed tests. No sharp-program lower bound is claimed for this noisy stream.
