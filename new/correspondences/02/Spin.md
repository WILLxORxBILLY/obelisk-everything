# The cost of one channel for incompatible sectors

[Entropy, Recovery §2, bc487104](https://github.com/WILLxORxBILLY/obelisk-everything/blob/bc487104/new/entropy-geometric-frontier-20261228/sync/Recovery.md) proves an exact equality-ensemble criterion in terms of central masses. Here we compute a sharp **approximate** price for a specified family of input states. No complete-positivity assumption is placed on the entropy lane's positive projection.

Let k ≥ 3 be odd. Use the two inequivalent irreducible complex Clifford systems $A_i^+, A_i^-$ on d-dimensional spaces, $d=2^{(k-1)/2}$. These are Hermitian unitary anticommuting axes indexed in the same order, with opposite signs of the normalized central product. For each i choose $0<t_i\le1$. In the direct sum define
$$\rho_{i,s}(p)=p\,(I+s t_i A_i^+)/d\ \oplus\ (1-p)(I+s t_i A_i^-)/d,\qquad s=\pm1.$$
A **single** channel knows p,q and the radii but receives no classical index or sign. It may measure the input block. Trace distance is half trace norm.

**Theorem D.**
$$\min_{\Phi\ \mathrm{CPTP}}\max_{i,s}\tfrac12\|\Phi(\rho_{i,s}(p))-\rho_{i,s}(q)\|_1
=\frac{|p-q|}{\sum_i 1/t_i}.$$
The answer is unchanged with arbitrary fixed known spectator states conditional on each sector, independent of i,s, for the input and output. If any axis is deleted, every remaining state can be recovered exactly even when the weights differ.

**Construction.** Any one-axis sign flip reverses the central sign and identifies the two irreducibles by a unitary. For completeness, choose the first two generators as Z and X on a qubit factor by diagonalization and the off-diagonal identification. Each remaining generator is Y tensored with a smaller generator by the two anticommutation equations. Repeat. The last generator's scalar sign is fixed by the normalized product, proving uniqueness for the given sign. Keep the common mass in each block, and move $\Delta=|p-q|$ from surplus to deficit by the unitary that flips axis i with probability $w_i=(1/t_i)/\sum_j(1/t_j)$. This is a channel using fixed transition probabilities conditional on the measured source block. If the source mass is zero no move is needed from it. Its sole error on a state with index i is sign attenuation on the moved mass. The distance is $\Delta t_i w_i$, equal for all i. An omitted axis absorbs the entire flip. Spectators can be traced out and freshly prepared as required. Conversely such spectators could be appended to a bare input and traced off the output, so they cannot improve the bare optimum.

**Converse.** Relabel blocks so plus gains mass, $q=p+\Delta$. Compress the channel to output plus and restrict it to each source block b, obtaining completely positive trace-nonincreasing maps $\Phi_b$. Include the input weight $p_b$ in
$$r_b=p_b\operatorname{Tr}\Phi_b(I)/d,\qquad
c_{bi}=p_b\operatorname{Tr}(A_i^+\Phi_b(A_i^b))/d.$$
Put $r=\sum_b r_b$, $c_i=\sum_b c_{bi}$ and $h_i=r-c_i$. For each Kraus operator K the overlap in the second formula is the Hilbert–Schmidt pairing with the involution $K\mapsto A_i^+ K A_i^b$. These involutions commute since the two anticommutation signs cancel. Their product is $K\mapsto (\prod_i A_i^+)K(\prod_i A_i^b)^*$, hence minus identity for b negative. Each joint sign pattern there has at least one minus. For positive b the trivial bound k suffices. Summing squared Kraus norms gives
$$h_i\ge0,\qquad \sum_i h_i\ge2r_-\ge 2(r-p).$$
No twirling or preservation of output block masses has been assumed.

Suppose the maximum distance is e. Pinch the output blocks. On the plus block test each deviation with $sA_i^+$ and average over s, obtaining a trace-norm lower bound $t_i|q-c_i|$. On the minus block testing the identity and averaging gives $|q-r|$. Together
$$2e\ge |q-r|+t_i|q-r+h_i|.$$
Set $S=\sum_i1/t_i$, $u=q-r$. Divide by $t_i$ and sum. Then
$$2eS\ge S|u|+ku+2(r-p)=2\Delta+S|u|+(k-2)u\ge2\Delta,$$
since S ≥ k. This proves optimality, including coherent outputs across the two sectors. ∎

**Operational consequences.** At equal radius t the sharp price is $t\Delta/k$. Thus entropy's $p=1/2,q=3/4,k=3$ example costs $t/12$ per state in worst-case trace distance. At t=1 a nonzero error of 1/12 is unavoidable despite exact recovery for every pair of axes. The two extreme sectors at k=3 specialize to the familiar universal-transpose approximation. More generally if an external label is supplied giving any proper subfamily of axes containing the actual one, exact recovery is possible. For unequal weights and positive radii, two freely encoded messages suffice and one is impossible, by splitting the axis set into two proper parts. This assumes an encoder who knows the axis. It grants no means of inferring the axis from an unknown quantum state.

A spin central weight is a probability fixed by intertwiners. Wang's q labels instead index distinguishable exterior preparations, and the binary frame ambiguity is an orthogonal change leaving a second moment unchanged. These are three distinct implementation predicates in (1). The trace-distance price here concerns a family of states, not diamond error on an entire matrix algebra.
