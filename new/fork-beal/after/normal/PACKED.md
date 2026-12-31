# 18D · One installed product suffices for every base continuation

[Report](REPORT.md) · [Compiler](pack.py) · [Program](Packed.obl) · [Exact traces](pack.json) · [Tests](pack.log) · [Lean](Packed.lean)

## 13. A universal vector query

**Theorem 18.8.** On any certified affine family, two public vectors $x,y$ can be found in polynomial time such that the single returned vector $W=x*_p y$ is an injective record of the entire effective world. The same query serves every fixed-input base continuation. Its answer is a known affine image of $W$. Under a sealed vector-product interface with public affine processing, no other access to the varying source, and fixed public inputs, the minimum number of source products is therefore zero for a constant demand and one for any other base demand. Under scalar-only access the rank law in §4 still applies. A vector reply is a richer resource.

**Construction.** Choose one component per independent row $q_i=\lambda_i p$ of a basis of the full switch span. As in §3, find distinct first-side atoms $x_i,y_i,z_i$ with alternative cubic value one. Set $x=\sum x_i$, $y=\sum y_i$. Cross products between components vanish, and $x_i*_{0}y_i=0$ within the first side. With $d_i=x_i*_{1}y_i$,
$$
 W=\sum_i q_i d_i,\qquad g(z_i,d_j)=[i=j].
$$
This is a simultaneous set of independent readings with the first two legs **shared**, and each required parity can be read by summing the corresponding third legs. The full vector image has exactly $2^h$ words, $h$ the switch rank. The same fixed pair of legs can thus serve the adaptive query theorem and the in-family holdout theorem when the scalar port accepts arbitrary final legs. New physical trials against a live source must still be issued. Rereading memory has no fresh evidential force.

At fixed public inputs, compute the base term code of §3. With $T_0=T(0)$ solve for a parameter $p_j$ having effective word $e_j$ and set $U_j=T(p_j)+T_0$. These choices are made on **declared** possible worlds, independently of the actual one. Affinity gives
$$
 T(p)=T_0+\sum_j U_j\, g(z_j,W).
$$
Rows with zero $U_j$ may be discarded **for this demand**. The compiler does this, so its query can be smaller in support than the universal query. A list of demands shares one $W$ by taking the union. A completely unknown runtime data input can instead be treated by compiling the $h+1$ evaluators and a data-dependent Boolean decoder, paid separately. The zero-or-one law here concerns the stated source interface. It does not lower-bound the number of individual physical turns of a program allowed to inspect the header.

[Packed.lean](Packed.lean) proves diagonal collapse and simultaneous decoding from bilinearity, orthogonal off-diagonal zeros, separation and calibration. Instantiate decoder $i$ by $v\mapsto U_i g(z_i,v)$ and payload by $U_i q_i$. The frame witnesses and the realization below are written proofs. The module does not check the emitter.

## 14. Public turns realize the affine decoder

Assume the [native comparison model](native/README.md) with public axes and one port per actual frame atom, in any order. Use $n=r$ even, or explicitly install an extra known orthogonal line and take $n=r+1$ for odd $r$. This padding is a condition on the installation. A device without those ports is outside this implementation. Take $L$ swapping adjacent axes and $B(a,b)=g(La,b)$. Turn by $a$ adds $B(a,t)a$ to $t$.

The compiler prints $a=Lx$ and $z=Ly$ as public XORs. Apply the three-turn conjugate for each resident to $z$, XOR the differences and run each undo. By the expansion in [the native proof](native/README.md) this returns
$$
 W+B(a,z)x+B(x,z)a.
$$
Here $B(x,z)=g(x,y)=0$, because the chosen first-side atoms are mutually orthogonal. Correct the other term by a known constant. There are exactly $6n$ turns including undo. XORs, profile comparisons and the public table are also charged. Host code never supplies $W$ or an actual switch.

To realize the $i$th summand take $b=Lz_i$ and the turn difference $\Delta_b W=T_b W+W=q_i b$. If $b=U_i$ this suffices. If $B(U_i,b)=1$ apply $\Delta_{U_i}$ next. Otherwise solve $B(m,b)=B(m,U_i)=1$ for a public middle vector and apply $\Delta_m$ then $\Delta_{U_i}$. The two nonzero distinct endpoints give independent equations. Thus the cost is at most $6n+3h$ turns for one vector, independent of the original fixed-input term's depth. Public precomputation still reads and evaluates that term. A list shares the acquisition and may share first differences. The host arithmetic is polynomial, including printing $4n^2$ comparison entries, public vectors and the sources. Diagnostics do not feed the selected result.

**Beyond coordinate blocks.** [The fixture](pack.json) conjugates a six-dimensional complement, two four-dimensional complements and a fixed line by four public binary isometries. Switches have masks $3,5,6$ in three raw parameters. There are four distinct cubics, each with two raw descriptions. Recognition rediscovers sizes $6,4,4,1$ from the packed origin and columns. The 11-node term contains four products. The compiler finds $(x,y)=(160,14865)$, readers $14674,23066$, base 2756 and output directions 11901 and 28049. The three-parameter input never enters the body. Only the comparison header changes, with independently permuted presentations. The fixed body uses 101 turns, 94 XORs, 16 final coordinate comparisons and 256 restoration comparisons, 4,996 body bytes, 32 ports and 1,024 table bits before textual overhead. All eight outputs match direct evaluation. Discarding the first resident contribution fails five times and zeroing the decoder signals fails six. A constant demand needs zero turns.

The program exercises a simulated installed interface. Port permutation invariance is desirable for the answer and simultaneously precludes inferring enumeration order from it. A replacement producing the same observations cannot be authenticated by this argument.
