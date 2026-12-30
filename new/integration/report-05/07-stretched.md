# 07 · Sharp intermediate growth on the bank graph

## Theorem 8 · Three sharply different regimes on one graph

For every fixed number of banks in [05](05-critical.md), let $\gamma=D_{\rm tr}(A,B)>0$. Use the original single test for two banks or the specified bank tests. For any fixed $0<e<\gamma/2$ the optimal dimensions satisfy
$$
 \boxed{\log_2 D_Q(T,e)=\Theta_e(\sqrt T),\qquad
        \log_2 D_C(T,e)=\Theta_e(\sqrt T).}
$$
Only distinctness of the two signals is required here. Together with the exact support proof for the pure qubits, the same ten vertices have exponential, stretched exponential and bounded dimension according to the terminal tolerance. In particular a policy spectral radius and a critical polynomial degree cannot classify mixed closed memory on all partial presentations. An exponent of zero in bits per update hides a genuine intermediate scale.

### Lower bound · Pair a forced pulse with an opposite bias

Put $s=\log_2 D_T$, $n=\lfloor(T-1)/3\rfloor\ge1$, $p=1/(4\sqrt n)$ and $a=\gamma-2e$. We prove
$$
 s\ \ge\ \frac{np a^2}{4\ln2\, (1+12p+16np^2)}
 \ \ge\ \frac{a^2\sqrt n}{80\ln2}.
$$
Use squared quantum Hellinger distance $h(\rho,\sigma)=\|\sqrt\rho-\sqrt\sigma\|_2^2$. It is jointly convex by Lieb concavity (E. H. Lieb, *Convex trace functions and the Wigner–Yanase–Dyson conjecture*, 1973) of $\operatorname{Tr}\sqrt\rho\sqrt\sigma$, invariant under common unitaries, and $D_{\rm tr}(\rho,\sigma)\le\sqrt{h(\rho,\sigma)}$ by factoring the difference and Hilbert–Schmidt Hölder. For the last inequality use $\rho-\sigma=\sqrt\rho(\sqrt\rho-\sqrt\sigma)+(\sqrt\rho-\sqrt\sigma)\sqrt\sigma$. For a fair pair with entropy gain $G$ in bits,
$$
 h(\rho,\sigma)\le 4\ln2\,G.
$$
Indeed $D_{\rm nat}(X\Vert Y)\ge -2\ln\operatorname{Tr}\sqrt X\sqrt Y\ge h(X,Y)$ by scalar Jensen on the eigenbasis overlap distributions $x_i|\langle i|j\rangle|^2$ and $y_j|\langle i|j\rangle|^2$. Use the squared triangle bound through the mean. We also use the binary Pinsker bound $G\ge D_{\rm tr}(\rho,\sigma)^2/(2\ln2)$.

**Create the two sides.** In the first $n$ upper resets under fair letters, total entropy gain is at most $s$. Choose a step with gain at most $s/n$. Its two conditional states, followed by $x$, now lie on opposite sides with
$h_0\le4\ln2\,s/n$. Each is a mixture of actual prefixes on its own side. The analysis knows the side. The decoder does not.

**Trial.** Use $n$ successive trials of one or two letters. At each node of a proof tree keep a pair of side-conditioned states $\rho_L,\rho_R$. These can be mixtures over banks and positions. The tree records trial types only. Write $L_i=\sqrt{U_{c_i}\rho_L U_{c_i}^*}$ and $R_i$ analogously. Let $G_L,G_R$ be the gains for a fair choice of $c_0,c_1$ on each side and $G=(G_L+G_R)/2$. Write $h=h(\rho_L,\rho_R)$. Put
$$
 h_f=\|L_0-R_1\|_2^2,\qquad h_o=\|L_1-R_0\|_2^2 .
$$
Expanding the squares gives the essential cancellation
$$
 h_f+h_o-2h
 =2\operatorname{Re}\langle L_0-L_1,R_0-R_1\rangle
 \le 8\ln2\,G .
$$
Use the following two trial types with probabilities independent of the side.

* With probability $p$, use the **forced** pair $c_0$ on the left and $c_1$ on the right, so the gate is legal on both sides. Then choose the gate bank fairly between 0 and 1, at common output position 0. Average the two gate choices in each state. The next distance is at most $h_f$ by joint convexity.
* With probability $1-p$ continue without a gate. Use a mixture of weight $p/(1-p)$ on the **opposite** pair $c_1,c_0$ and the rest on a common fair reset. Average these choices within each side. The next distance is at most $(p h_o+(1-2p)h)/(1-p)$. By concavity the weighted mean conditional entropy gain including the trial probability is at least $(1-2p)G$.

These are distributions over legal words for a lower bound. No random decision, side bit or trial type is an input port. No result is released. Each proof branch consumes at most $2n$ letters after the initial stage. Even when the two mixtures use different words the **same** physical command is used in defining both images with subscript $i$.

Conditional entropy here means the average of the two memory entropies at a node. Its expected total gain over all trials is at most $s$, with each gain nonnegative by concavity and reversibility. Consequently $\sum_t E G_t\le s/(1-2p)\le2s$. The paired cancellation gives
$$
 E[h_{t+1}\mid\mathrm{node}]\le h_t+8p\ln2\,G_t,\qquad
 E h_t\le (4/n+16p)\ln2\,s .
$$
Since $h_f\le 2h+8\ln2\,G$, the average over the $n$ nodes in time satisfies
$$
 n^{-1}\sum_t E h_{f,t}\le(24/n+32p)\ln2\,s.
$$
The opposite bias is important. Estimating every forced change by a triangle inequality would charge a first-order displacement at each gate.

**Pay for the bank.** After the forced pair the bank-0 gate on the left and bank-1 gate on the right have outputs at distance at least $a$ under one common request. Replace one of the side states by the other at the same gate. This costs at most $\sqrt{h_f}$ by isometry. Thus **on either side** the two possible gate images are at distance at least $(a-\sqrt{h_f})_+$. Conditional entropy gain in the gate branch is at least
$$
 \frac{(a-\sqrt{h_f})_+^2}{2\ln2}
 \ge\frac{a^2/2-h_f}{2\ln2}.
$$
It follows that $s\ge np[a^2/2-(24/n+32p)\ln2\,s]/(2\ln2)$. Rearranging gives the claimed bound. This is a quantum lower bound and covers mixed classical devices as well.

### Upper bound · Sample positions before possible gates

Until the side is known, bank and position have different roles. The latest bank suffices for every requested answer. The position immediately **before** any legal gate equals the hidden side bit. Sampling that position makes all later bank information dispensable for answering, although every stored bit remains in memory.

Choose integers $K,q$ with $K\le T$. Pick $q$ time indices independently uniformly with replacement from $1,\ldots,T$ at design sampling. A plan is the resulting list. At these indices record the position supplied by that update in its own initially blank bit. At $x$ the position is zero. At $c_j$ and $g_{hj}$ it is $j$. Use zero on the upper resets. No gate can occur before the exit and every gate has one of these lower position-setting updates immediately before it, including another gate or $x$.

Log the chosen bank at each gate until the **first** gate whose preceding index was sampled. On that gate freeze with a success marker and its time. The stored position determines the side. On the left always prepare $A$ and on the right $B$ for every required name. If the first $K$ gates all miss, retain their bank log and freeze with a failure marker at the $K$th miss. While active the latest logged bank, or default bank zero, determines a valid answer by name. For request $r_b$ prepare $A$ when it is the current bank and $B$ otherwise. Only the named obligations in 05 need be met. Before exit there is no obligation. In failure return the midpoint.

This algorithm is reversible on counted clock layers. A miss appends a specified bank to an unused slot and increments the count. At a hit no new bank is needed. Freeze time distinguishes each newly frozen state from older ones. Samples write to preassigned blank coordinates with no removal. For each letter, active images and both freeze alternatives are disjoint and injective, hence extend to a permutation. There is no need to log time separately per bank. The upper letters preserve a single upper slot because their historical side has not been read. The exit can be identified by its own time marker, which costs only $O(\log T)$ bits. Retain that marker thereafter.

For each word with at least $K$ gates the preceding indices are distinct. Failure probability is at most
$$
 (1-K/T)^q\le\exp(-Kq/T).
$$
Fewer than $K$ gates cannot cause failure. At fixed positive $e$ take $K=\lceil\sqrt T\rceil$, $q=\lceil(T/K)\ln(2/e)\rceil$. By independent sampling of $O_e(T^2)$ entire plans and a union bound over the finite alphabet's exponentially many words and stops, a uniform finite list has failure probability at most $e$ for each word. This uses Hoeffding with slack $e/2$. Hardwire the list and store only its index. Thus
$$
 \log_2 D_T\le K\lceil\log_2 k\rceil+q+O_e(\log T)
$$
for $k$ banks. The initial entropy is $O_e(\log T)$ bits or zero by coherent preparation and a block-diagonal readout. The estimate is for the error of the actual mixture on each legal word. It is not a per-seed accuracy guarantee. With $e=1/T$, choosing $K,q=O(\sqrt{T\log T})$ and a polynomial list gives a concrete vanishing-error implementation.

The lower and upper bounds have the same power for **log dimension** at every fixed interior tolerance. They leave the optimal leading constant and the fine dependence on a shrinking tolerance open.

### Explicit plotting budget

For the two-bank graph use $e=2^{-u}$ with $u=2,\ldots,6$, $T=3r^2+1$, $K=\lceil\sqrt T\rceil$ and $q=\lceil (u+1)T/K\rceil$. Then $\exp(-Kq/T)\le2^{-(u+1)}$. Take $N=16(T+1)2^{2u}$ plans, since $\exp(-Ne^2/2)=\exp(-8(T+1))$ pays for the union over at most $9^{T+1}$ prefixes. The plotted upper bit budget is
$$
 K+q+\lceil\log_2 N\rceil+3\lceil\log_2(T+2)\rceil+\lceil\log_2(K+1)\rceil+2 .
$$
This includes clock, exit time, freeze time, count and flags. The lower plot uses the rational weakening $\gamma>7/10$ and $\ln2<7/10$ of the first bound, valid by squaring and by the first four nonconstant terms of the exponential series. These are guaranteed budgets and lower bounds, not fitted measurements.
