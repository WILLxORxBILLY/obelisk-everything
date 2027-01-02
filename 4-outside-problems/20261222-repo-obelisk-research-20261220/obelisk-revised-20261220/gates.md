@gmodel|The cost of compression|From exact bits to paid gates
# What one AND buys

In a complete two-level order, put each of the lower points below each upper point. Centre its indicator vectors by flipping all lower coordinates. Relabel the sides so $a\ge b\ge1$. The set of valid inputs becomes

$$S=(\mathbb F_2^a\times 0)\cup(0\times\mathbb F_2^b).$$

It has $2^a+2^b-1$ states. It fills the difference space. Affine encoders need $a+b$ bits. Arbitrary fixed-width encoders need $a+1$. Both bounds are sharp.

Charge one unit per binary AND in a common straight-line encoder. XOR, constants and reuse are free. Require injectivity only on $S$. What happens off $S$ is irrelevant. The decoder is unrestricted. If $m$ bits are emitted, write $s=a+b-m$ for the saving.

<div class="accent"><b>For s positive, k AND gates imply</b></div>

$$s\le 2k-1,\qquad k\ge\lceil(s+1)/2\rceil.$$

With just one parallel AND layer, the stronger bound is $s\le k$. Two sequential ANDs can save three bits.

@glower|Lower bound · written proof|Why a shared circuit matters
# Count the last gate once

For a common encoder $F$ consider the Boolean function

$$D(u,v)=\prod_{i=1}^m(1+F_i(u,0)+F_i(0,v)).$$

It equals one only at the origin. Its unique multilinear polynomial is the product of all $a+b$ complemented variables and has degree $a+b$.

Treat the outputs of ANDs as new variables. Every output is now affine. Because the two evaluations use the same wiring, each factor sees each pair of gate variables only through its XOR. Before substitution the product has degree at most $m$.

If there is no AND, this already forces $m\ge a+b$. Otherwise reduce powers of the **last gate difference** to one before expanding it. Each monomial contains at most one copy of its two evaluations. Substituting the product of its two affine inputs increases degree at most once.

Eliminate the remaining gates backwards. Each has two copies. Reduce powers before every substitution. Each copy costs at most one degree. Hence

$$a+b\le m+1+2(k-1).$$

@gdepth|Depth and width|Where the bound becomes exact
# Two sharper regimes

**One parallel layer.** No AND uses the result of another. Every gate difference is quadratic in the original bits. Regard all $k$ differences as single variables, reduce repeated factors, then substitute. Degree increases by at most $k$. Thus $s\le k$.

**One extra bit after paired XORs.** Emit $u\oplus\iota(v)$, with $\iota$ the zero-padding inclusion into $a$ bits, and one additional flag. Only pairs with $u=\iota(v)$ remain to separate. The XOR of the two flag evaluations must equal the OR of the $b$ matched bits. Its degree is $b$.

Each flag evaluation has degree at most $k+1$ by the same backward substitution. Their sum cannot exceed it. Consequently $k\ge b-1$. A flag equal to the OR of the second input block attains this.

<div class="accent">This second minimum assumes the specified first a outputs. At arbitrary output widths the universal bound still applies. There is no general proof here that every best encoder has this form.</div>

@gparity|Optimal width · written proof|The missing output fixes the gate cost
# One missing word

**For two levels of equal size $b$, every minimum-width encoder costs at least $b-1$ ANDs. An OR flag attains it.** All $b+1$ outputs may be chosen freely.

There are $2^{b+1}-1$ states. So exactly one output word $w$ is missing. Write $p=F(0,0)$. If $k<b-1$, each output coordinate restricted to either $b$-dimensional side has degree below $b$. Every monomial then omits a variable and occurs an even number of times. The XOR over each side is zero.

When the two lists are joined, the origin is counted twice. Counting it once gives total XOR $p$. But XOR over the entire output cube of dimension $b+1\ge2$ is zero. Removing the missing word leaves total XOR $w$. Therefore $p=w$, an impossibility.

<div class="accent"><b>The ten-coordinate example</b><br>Six output bits require exactly four ANDs. Seven output bits require exactly two. Giving the encoder one more bit halves the optimal nonlinear work.</div>

The argument uses equal side dimensions. For unequal levels there are several missing words, and the same inference does not follow.

@gcode|Two sequential gates · Lean|A 63-state witness
# Ten bits become seven

Take $a=b=5$. On the permitted inputs at most one of $u,v$ is nonzero. Number the coordinates $x,y,z,w,t$. Output the five paired XORs, then the two flags below. All operations are binary, and addition is XOR.

$$g=(u_y+v_z)(1+u_x+v_w)$$
$$h=(g+u_x+u_w)(1+u_t+v_z)$$
$$\text{flags}=(g+u_x,\ h+u_t).$$

Within each side, the first five outputs recover the input. Across sides, only equal five-bit words can collide. Call their common coordinates $x,y,z,w,t$. Set $P=x\lor y$. Equal first flags require

$$P=z(1+w).$$

The right second flag is zero because $z(1+z)=0$. The left second flag is $(P+w)\lor t$. Since $P+w=z\lor w$ under the collision condition, the second equality forces $z=w=t=0$, then $x=y=0$.

<div class="accent"><b>Exact cost at width seven</b> is two sequential ANDs. Two parallel ANDs cannot do it. The preceding parity argument fixes the six-bit cost.</div>

@gcheck|Results and limits|Where the generalization stopped
# An honest upper bound

For $a+c$ outputs, $1\le c\le b$, let $s=b-c$. Keep all $a$ paired XORs. A block of five matched coordinates uses two flags and two gates, saving three bits. A block of $r+1$ coordinates uses one OR flag and $r$ gates, saving $r$ bits. For unused coordinates give the second side verbatim.

Choose $q$ five-coordinate blocks, put $r=s-3q\ge0$, and require $2q+\mathbf1_{r>0}\le c$. The construction costs $s-q$ ANDs. The blocks must all use the same active side.

<div class="grid four"><b>a=b</b><b>Bits</b><b>Lower</b><b>Built</b><span>2</span><span>3</span><span>1</span><span>1</span><span>5</span><span>7</span><span>2</span><span>2</span><span>7</span><span>10</span><span>3</span><span>3</span><span>10</span><span>14</span><span>4</span><span>4</span><span>5</span><span>6</span><span>4</span><span>4</span></div>

The degree bound matched 100 of 156 tests. Parity adds nine more. An attempted recursive extension lost a state at $a=b=7,c=3$. The working encoder uses independent blocks. For unequal levels 6 and 5, seven bits still cost three or four gates by these arguments.
