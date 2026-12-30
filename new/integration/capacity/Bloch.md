# A strict quantum improvement with one terminal read

The [hidden model](HiddenQuantum.md) has two vertices and every command $(j,z)$ is legal at both. Use signs $z=(a,b')\in\{\pm1\}^2$. The update moves to $j$. At a stop return that vertex and the state specified below. The previous vertex $i$ and the tuple $z$ are unavailable to the decoder. No intermediate outputs are released. All statements on the rate concern vanishing worst-case trace error.

Write $b=(I+X/5)/2$, $d=2Z/5$, $B=b\otimes b$. The two targets are
$\sigma_{0z}=B+a d\otimes b$ and $\sigma_{1z}=B+b' b\otimes d$.
Put $m_z=(\sigma_{0z}+\sigma_{1z})/2$. Entropies use bits.

## What the two original bounds measure

Under independent fair destinations and signs, the reverse chain rule of [Transport](Transport.md) gives
$$
 L=1+S(B)-S(m_{++})=1.270422092220095\ldots .
$$
The destination term is one. The sign term follows by Holevo data processing to $m_z$, since the origin is uniform conditional on the destination and later commands. The initial exceptional step costs $O(1)$ in the total bound. All $m_z$ are related by local $X$ flips. The previously supplied 1.2704220529 is a valid weaker lower bound.

Set $t=\sqrt{2/3}$, $w_y=b+yd/t$ for signs $y$. These are pure states. For $y=(y_0,y_1)$ set $W_y=w_{y_0}\otimes w_{y_1}$. The classical latent channel
$$
 P_{iz}(y)=(1+t z_i y_i)/4,\qquad
 p_z(y)=(1+t(a y_0+b' y_1)/2)/4
$$
prepares $\sigma_{iz}$ and $m_z$ respectively. With the vertex still readable, [the classical theorem](Hidden.md) attains
$$
 C_{\rm cl}=1+\tfrac12[1-h_2((1-t)/2)]=1.278855037293254\ldots .
$$

In fact this is optimal through **any classical intermediate record** with a fixed state preparation from it, irrespective of the number of labels. Let $p_z(l)$ now denote that record law after averaging the origin and earlier words, $q(l)$ its average over $z$ and $\omega_l$ the prepared state. Drop zero masses. For exact averaged outputs set
$F_l=q(l) B^{-1/2}\omega_l B^{-1/2}$.
These sum to the identity. Operator Jensen for $f(x)=x\log_2 x$ gives
$$
 D(p_z\|q)\ge\operatorname{Tr}B f(B^{-1/2}m_zB^{-1/2})
$$
by applying the unital map with weights $F_l$ to $p_z(l)/q(l)$. The right side is continuous for the actual approximate outputs and their actual mean near these full-rank states. Since $b^{-1/2}d b^{-1/2}=tZ$, the four eigenvalues are $1+t,1,1,1-t$ with diagonal weights $1/4$. Hence this sum equals $C_{\rm cl}-1$. Apply the same reverse chain rule with the intermediate record as the mathematical witness for the tuple term. This covers classical memories as well as quantum memories read through such a classical bottleneck. The preparation may depend on the destination by conditioning on it. An arbitrary quantum output channel need not factor in this way.

## An exact 16-dimensional one-step witness

Use a four-valued flag $(c,q)$ with $c=0,1$, $q=\pm1$. The following positive blocks describe the **averaged** signal for each tuple:
$$
 M_{z,c,q}=\sum_y p_z(y)\frac{1+t q y_c}{4}W_y .
$$
At fixed $z$ assign the whole block to origin $i$ iff
$$
 (-1)^i=(-1)^c z_c q.
$$
Set $\tau_{iz}$ to the direct sum of twice its assigned blocks and zero elsewhere. This is a specification of states, not a measurement of the origin. For each $y$ the assigned coefficient after doubling is
$$
 p_z(y)\,[1+(-1)^i t(a y_0-b'y_1)/2]=P_{iz}(y),
$$
since the cross product $(a y_0+b'y_1)(a y_0-b'y_1)$ vanishes. Thus each state is normalized, dropping the flag gives precisely $\sigma_{iz}$, and the two origins have orthogonal supports for a fixed letter. A common flag does not determine the origin across different letters.

Local sign flips permute flag signs and conjugate the output by local $X$. Swapping the two systems exchanges the flag coordinate and the origin. The family is transitive. By concavity and group averaging the uniform prior maximizes its Holevo information. With $\bar\tau$ its uniform mean, [the quantum menu theorem](HiddenQuantum.md) gives the upper bound
$$
 U=S(\bar\tau)-S(\tau_{0,++})=1.272912791845479\ldots<C_{\rm cl}.
$$
The same witness at both destinations makes the zero potential an eigenvector for the map restricted to these witnesses. The actual reversible code uses the charged rank, clock and plan of that theorem. The terminal operation simply discards the flag. No run is grouped with future commands.

**Exact arithmetic.** For example, $4M_{z,0,q}=m_z+q(d\otimes b+a B/3+b'd\otimes d/2)$. Exchange the two factors and signs for $c=1$. [The checker](bloch.py) builds the eight states with rational entries, verifies their outputs and orthogonality and isolates characteristic roots by rational intervals. For $x$ scaled to $[1,2]$ it brackets $\ln x$ by the odd-power series in $(x-1)/(x+1)$ with a geometric remainder. [Receipt](../logs/bloch.txt). The strict improvement is certified without a floating-point optimizer.

The [classical balanced-flow rate and penalty](Transport.md) are unchanged. Here $Y$ is a candidate internal record and the demanded state is quantum. Insisting on an actual sample of $Y$ when stopping would change the experiment.
