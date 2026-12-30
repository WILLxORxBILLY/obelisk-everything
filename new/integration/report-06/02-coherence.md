# 02 · The two nonorthogonal pure targets break classical interpolation

## Theorem 2 · A coherent register with delayed routing

Keep the graph, demands and tolerance of [01](01-interpolation.md). Put $c=|\langle A|B\rangle|$ for the pure state vectors, $0<c<1$, $a=-\ln(c)/2$. For any $1\le K\le T$, $0\le w\le T$ set
$$
 z=(1-c^{1/K})/2\le a/K,\qquad
 P_w=\Pr\{\operatorname{Bin}(T,z)>w\},\qquad
 M_w=\sum_{j=0}^w{T\choose j}.
$$
There is a pure-start quantum construction with worst trace error at most $\gamma P_w/2$ and
$$
 D_Q \ \le\ 32(T+2)^6 2^K M_w .
$$
One can replace $z$ by any larger value up to $1/2$. In particular with $L=\log_2(1/\varepsilon)$ the classical lower law fails in the entire window $\log T\ll L\ll T$. This is a separation on one fixed finite presentation between a permutation device that may prepare quantum answers and a unitary device. It does not involve a quantum input.

### Write, wait one letter, route

Encode a position bit $i$ in a fresh pending qubit
$$
 |\phi_i\rangle=\sqrt{1-z}\,|0\rangle+(-1)^i\sqrt z\,|1\rangle .
$$
Use one upper state, then write position zero at $x$. While active, do the following.

* At $c_j$ route the previous pending qubit to a history tape, then write $|\phi_j\rangle$.
* At $g_{hj}$ move the previous pending qubit into a separate collection, append $h$ to the bank log, then write the new position $j$. Until the $K$th gate answer from the last bank or the default 0. After the $K$th gate freeze, keeping the registers. A legal sequence, including consecutive gates, deposits **exactly** $K$ copies of $|\phi_i\rangle$ for the one constant side bit $i$. The supplied position $j$ of the current gate gives no information about that bit in general.

The two possible collection vectors at count $m$ span at most two dimensions. Store them in their symmetric subspace of dimension $m+1$ or by any Gram isometry. Appending can be implemented on the span of $|\phi_i\rangle^{\otimes m}\otimes|\phi_i\rangle$ since all Gram entries are preserved. Legal input guarantees this relation. At count $K$ their inner product is $(1-2z)^K\le c$. Choose phases so the target inner product is $c$. A single isometry sends the pair to the target vectors times environment vectors with overlap $(1-2z)^K/c$. Discard that environment **only at the terminal channel**. This conversion is unavailable for orthogonal targets at positive input overlap.

### Charge the entire register

Use tape coordinates indexed by update times. A routed pending bit on a $c$ update writes into a fresh blank at that time. In the computational basis keep only tapes of weight at most $w$. An attempted $(w+1)$st one is sent isometrically to a separate frozen sector with its time and old tape, keeping all other old data. There is no measurement and no erasing of these amplitudes. At the terminal decoder ignore intersector coherences and return the midpoint on overflow. The surviving tape is the truncation of the independent product on the uncollected coordinates, with the signs dictated by this word. This follows by induction since tape weight never decreases. In particular the collected and pending qubits on survival still factor exactly. The overflow squared norm is the binomial tail with the actual number of routed $c$ updates, at most $P_w$. This proves the error bound directly in probability, without a square-root loss.

For a fixed letter and time, different old tape strings have disjoint images, including at the cap. On a $c$ update the fresh bit or overflow records the pending basis value. A gate is isometric on the indicated legal span and count determines the previous count. Earlier frozen sectors stay distinct by freeze time. Use orthogonal clock layers, status (upper, active, collected, overflow), freeze time, gate count, $K$ log bits, a collection of dimension at most $K+1$, a pending qubit and the $M_w$ tape states. These fit the displayed bound even with an extra exit time. Unused combinations can be omitted. The injective isometries on all used input spans for a letter extend to a single unitary. Only the counted internal clock selects a layer. Initial entropy is zero. The bank log is still charged after its answers become redundant.

### Consequences with rigorous cutoffs

With $m=w+1\le T$ and $\mu=aT/K$, the error probability is at most
$$
 {T\choose m}(a/K)^m\le (\mathrm e\mu/m)^m .
$$
For the qubits, $a=(\ln 2)/4<1/4$. One simple rational test is $(3T)^m\le2^{-L}(4Km)^m$. When $w\le T/2$, $\log_2 M_w\le w\log_2(\mathrm e T/w)$ by the binomial entropy bound, with zero for $w=0$.

* For $L\le\sqrt{T/\ln T}$ take $K=\lceil\sqrt{T\ln T}\rceil$, $m=\lceil 8\sqrt{T/\ln T}\rceil$ for large $T$. This gives $O(\sqrt{T\ln T})$ bits. If $L=o(\sqrt{T/\ln T})$, take $K\sim\sqrt{aT\ln T/(2\ln2)}$, $m=(1+o(1))\mu$ rounded up. Indeed for $0<b\le1$ the Chernoff exponent at $(1+b)\mu$ is at least $b^2\mu/3$. Choose $b=\sqrt{3(L+1)\ln2/\mu}$. The bit bound becomes $(1+o(1))\sqrt{2aT\ln T/\ln2}$, or $(1+o(1))\sqrt{T\ln T/2}$ for the specified qubits. Use the classical bound when cheaper.
* For $\sqrt{T/\ln T}<L\le\sqrt T$ use $K=\lceil\sqrt{T\ln T}\rceil$, $m=\lceil 8\sqrt T\rceil$, giving $O(\sqrt T\ln T)$ bits. For $\sqrt T<L=o(T)$ take $K=\lceil L\rceil$, $m=\lceil 8L/(1+\ln(L^2/T))\rceil$. Then $m\ln(m/(\mathrm e\mu))\ge L\ln2$. Indeed with $x=\ln(L^2/T)\ge0$ the log ratio is at least $\ln(32/\mathrm e)+x-\ln(1+x)\ge(1+x)/2$. Thus the cost is
$$
 O\left(L+\frac{L[1+\ln(T/L)+\ln(1+\ln(L^2/T))]}{1+\ln(L^2/T)}+\log T\right).
$$
These choices use the qubit constants. The last bound is $o(\sqrt{TL})$ when $L/\sqrt T$ is bounded or increasing up to $o(\sqrt T)$ with $L=o(T)$. To see this split at $T^{2/3}$. Below the split $O(L\ln T)$ suffices, and above it the bound is $O(L)$. The same separation follows in the previous two ranges when $L/\ln T\to\infty$.
* For $L=T^\beta$, $0<\beta\le1/2$, the quantum bit power is **exactly $1/2$** by the fixed-error Hellinger lower bound. Here bit power means the limit of $\ln(\log_2 D)/\ln T$. For $1/2<\beta<1$ the construction gives $O_\beta(T^\beta)$, versus $\Theta(T^{(1+\beta)/2})$ classically. The quantum lower exponent in this latter range from the Hellinger proof is only $1/2$.

In particular no argument replacing point masses in 01 by a quantum overlap can prove its conclusion unchanged. Dephasing the weak probes in their write basis makes the two position laws identical. The entire side signal in this implementation is in the phases. The crossover at $L$ of order $\ln T$ between the two upper designs is not a proved necessary quantum threshold.
