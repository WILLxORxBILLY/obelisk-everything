# How many outputs buy a saving on disjoint cubics?

For the full Boolean cube let $F_m=\bigoplus_{i=1}^m a_i b_i c_i$. A paid gate multiplies two arbitrary affine forms in inputs and previous paid results. All fan-out, XORs and constants are free. The encoder sends at most $w$ affine forms of the available wires to one arbitrary Boolean truth table. Only encoder ANDs count toward $J_w$.

**Exact width theorem, written proof.** For every $m\ge1$ and $1\le w\le3m$,
$$
\boxed{J_w(F_m)=
\begin{cases}
2m-\lfloor 2(w-1)/3\rfloor & w\le3m-2,\\
1 & w=3m-1,\\
0 & w=3m.
\end{cases}}
$$

For $1\le j\le2m-2$ the minimum width to save $j$ gates is $1+\lceil3j/2\rceil$. The last two savings thresholds are $3m-1$ and $3m$. In particular $w\ge j+2$ is necessary for positive savings when $m\ge2$, and often too weak. No nonlinear batching beats exposing whole triples, one partial product when useful, and one accumulator when needed.

| Blocks | Exact costs in order of increasing width |
|---:|---|
| 1 | 2, 1, 0 |
| 2 | 4, 4, 3, 2, 1, 0 |
| 3 | 6, 6, 5, 4, 4, 3, 2, 1, 0 |
| 4 | 8, 8, 7, 6, 6, 5, 4, 4, 3, 2, 1, 0 |

**Collision.** The functions $f=a(bc+de)$ and $g=a(bc+de)+(1+a)b$ have costs $(J_1,J_2)=(3,2)$ and $(3,3)$. All additions inside Boolean expressions are in $\mathbb F_2$. Both are signed restrictions of directed HC₄. Their normalized Walsh residues agree at every named frequency. Minimum circuits have identical raw operand and bypass masks. One extra bit separates them. Equation (4) gives a necessary and sufficient hyperplane test for the wider class with $2k+1$ inputs, cost $k+1$ and all $W/2^k$ odd. A family in this class defeats every fixed precision of normalized Walsh residues. The minimum statements have written proofs and exhaustive Python checks.

**Proof boundary.** [Sink.lean](Sink.lean) proves the general terminal-sink implication from a signed modulo-four expansion and a polar row count, the actual five-bit spectral equality, circuit evaluations and the Obelisk collision and repair result for opposite labels. The expansion from DAGs, its spectral rank estimates, the general width theorem and the classification of the gate minima are written arguments. No claim of a Lean proof of those additional steps is made.

## Width proof

### 1. Restrict the encoder before paying for the decoder

For a Boolean function on $n$ bits write $W(t)=\sum_x(-1)^{f(x)+t\cdot x}$. Its bias is $W(0)/2^n$. Use the denominator exponent of this dyadic rational after reduction. A zero summand can always be ignored. For $F_m$ each block has bias $3/4$, so the initial exponent is $2m$. Moreover
$$
 W_{F_m}(t)/2^m\equiv(-1)^{m+|t|}\pmod4. \tag{1}
$$
Indeed each block has coefficient 6 at zero and $-2(-1)^{|t|}$ elsewhere. The block spectra multiply.

A cubic or lower degree Boolean function on $k$ variables has every Walsh coefficient divisible by $2^{\lceil k/3\rceil}$. Expand the sign of its ANF, including the frequency term, as a product of factors $1-2M$ for monomials $M$. Selecting $j$ monomials with union size $u$ gives a multiple of $2^{k-u+j}$ upon summation, with $u\le\min(k,3j)$. This proves the bound even after affine restriction. Thus its bias denominator exponent is at most $\lfloor2k/3\rfloor$.

Process paid gates in order. With all earlier results affine on the current affine subspace, the next two operands are affine. If needed, fix one nonconstant operand by selecting a half. The old bias is the mean of the two child biases, so a child with nonzero bias loses at most one denominator bit. If the product is already affine take no cut. After $s$ gates the entire encoder is affine on the selected subspace. Its image is an affine space of dimension $k\le w$ with uniform distribution. Pulling the target back through an affine section proves degree at most three on that image, even for an initially arbitrary decoder. Consequently
$$
 2m-s\le\lfloor 2k/3\rfloor\le\lfloor 2w/3\rfloor. \tag{2}
$$

This already proves the needed lower bound at $w\equiv1\bmod3$ and the last two widths. For $w=3q$ or $3q+2$ below the last two widths, suppose equality at the right end of (2), i.e. $s=2m-\lfloor 2w/3\rfloor$. The floor strictly increases from $w-1$ to $w$. Therefore $k=w$, and the decoder $h$ on **all** $w$ bits is cubic or lower. Its zero-frequency coefficient divided by $2^\ell$, $\ell=\lceil w/3\rceil$, is odd.

### 2. The decoder's residual sign has degree at most two

Set $H(\beta)=W_h(\beta)/2^\ell$. Expand the character as $\prod_i(1-2\beta_i z_i)$ and sum over $z$. The coefficient of a squarefree $\beta$ monomial of size $j$ in this integer multilinear expansion is $(-2)^j/2^\ell$ times the signed sum on the face setting those $j$ inputs to one. Its valuation is at least
$$
 j+\lceil(w-j)/3\rceil-\ell.
$$
For both width classes this is at least one for $j\ge1$. Thus every $H(\beta)$ is odd. For $w=3q$ it is at least two for $j\ge2$, and for $w=3q+2$ at least two for $j\ge3$. Hence
$$
 H(\beta)\equiv(-1)^{p_h(\beta)}\pmod4
$$
with $p_h$ affine or quadratic respectively. This is the step allowing an arbitrary free decoder in the original model.

### 3. Expand the whole shared circuit

Use independent symbols $x\in\mathbb F_2^{n}$, $n=3m$, and $y\in\mathbb F_2^s$. Stack operand pairs as $z=Rx+Cy+d$, where block $i$ of $C$ uses only earlier gates. Enforce $y_i=z_{i,1}z_{i,2}$. The output record is $Lx+Dy+e$. The target is $h$ of this record. Since $F_m$ has no nonzero period and $w<n$, $D\ne0$. For a nonzero shift a changed input leaves a unique quadratic term in the derivative of its block, proving the period claim.

Put $Q(\lambda)=\sum_i\lambda_{i,1}\lambda_{i,2}$ and
$$
 M(\lambda,\beta)=(R^T\lambda+L^T\beta,\ C^T\lambda+D^T\beta).
$$
With $1_S$ the indicator of the active set $S$ of gates, Fourier inversion gives
$$
 \frac{W_{F_m}(t)}{2^{n-s-w+\ell}}=
 \sum_{S\subseteq[s]}2^{s-|S|}
 \sum_{\substack{M(\lambda,\beta)=(t,1_S)\\\lambda_i=0\ (i\notin S)}}
 H(\beta)(-1)^{Q(\lambda)+d\cdot\lambda+e\cdot\beta}. \tag{3}
$$
For verification, insert the decoder's Fourier expansion and one factor $(1+(-1)^{y_i+z_{i,1}z_{i,2}})/2$ per gate. Only the actual DAG values of $y$ survive. For each active gate use the two-bit sign transform $(-1)^{ab}=2^{-1}\sum_{u,v}(-1)^{uv+ua+vb}$. Summation over $x,y$ imposes the displayed equations. This argument retains every use of a shared wire.

At the assumed equality $n-s-w+\ell=m$. Modulo two only the full set survives. Each summand there is odd, and each affine solution set has size zero or a power of two. By (1) every top fibre is a singleton. Thus $M$ is injective. Its image contains $(t,\mathbf1)$ for all $t$, hence the full first coordinate space by differences. Writing
$$
 W=\operatorname{im}[C^T\ D^T],\qquad r=\dim W=2s+w-n,
$$
we have $\mathbf1\in W$. Top solutions describe an affine translate of $H_0=\ker[C^T\ D^T]$ of codimension $r$, parametrized bijectively by $t$. Let $P$ denote their exponent in (3) including $p_h$.

### 4. How many single omissions are necessary?

Write $I=\{i:e_i\in W\}$. Omitting only gate $i$ is impossible off $I$. For $i\in I$, shift the top solution by the unique preimage of $(0,e_i)$. The shifted solution contributes iff both coordinates of its omitted block vanish. Its indicator $A_i(t)$ is a product of two affine bits. Signs disappear after multiplying by two modulo four. Two or more omissions vanish there. With $\delta(t)=m+|t|\bmod2$, comparison with (1) gives
$$
 P+\delta=\sum_{i\in I} A_i\quad\text{over }\mathbb F_2.
$$
The polar rank on the left is at most $2|I|$. If it is at least $2r$, then $|I|=r$ and the $r$ coordinate vectors span $W$. But $\mathbf1\in W$ then forces $s=r$. We show the required rank and $s>r$ in both cases.

* **$w=3q$.** Here $s=2(m-q)=2r$ and $r>0$. The ambient polar form of $Q+p_h$ has rank $2s$. Restricting to codimension $r$ loses at most $2r$ in rank, proved by deleting $r$ rows and columns in an adapted basis. The result has rank at least $2r$. Affine terms including $\delta$ change no polar form.
* **$w=3q+2$.** Here $r=m-q\ge2$ and $s=2r-1>r$. If $p_h$ has nonzero polar form its rank is at least two, giving $2s+2-2r=2r$ after restriction. Otherwise project $H_0$ to the $\lambda$ coordinates. The kernel of this projection has dimension $w-\operatorname{rank}D$, so its image has codimension $r-\operatorname{rank}D\le r-1$ in the $2s$ operand coordinates. The restricted polar is the pullback of the symplectic form on that image. Its rank is at least $2s-2(r-1)=2r$.

Both cases contradict $s>r$. This one-bit improvement over (2) is essential. At $w=3m-1$ one has $r=s=1$, so the contradiction would be invalid.

### 5. Attainment

For $w\le3m-2$, expose $\lfloor(w-1)/3\rfloor$ whole triples. When $3\mid w$ also expose one pair product and its unused third input. Send one accumulator containing the XOR of the remaining computed triple products. Decode by multiplying the exposed factors in each term and XORing all terms. At the last two widths expose all inputs, combining two from a single triple at cost one when short by one bit. [widths.json](widths.json) contains explicit masks for all 63 widths through $m=6$. [verify.py](verify.py) checks the full cubes. The mask convention is constant, inputs, then prior products in order.

## Overlap, degree and the collision

On five bits set $q=bc+de$, $f=aq$ and $g=aq+(1+a)b$. For frequency $(u,v)$ split off the first bit. Let $q^*(v)=v_bv_c+v_dv_e$. The $a=1$ slice is common. The $a=0$ slices are zero and $b$. Thus
$$
 W_f(u,v)=4(-1)^{u+q^*(v)}+16[v=0],\qquad
 W_g(u,v)=4(-1)^{u+q^*(v)}+16[v=e_b].
$$
Every coefficient has valuation two. Their full named spectra divided by four agree modulo four. Their exact periods and constant-derivative subspaces are trivial, since each has full spectral support.

Both scalar costs are three. The lower bound follows from the scalar version of (3), or from fixing the paid gates until the output is affine, starting at bias denominator exponent three. At mode $\mu=0,1$ compute
$$
 u=b(c+1+\mu),\quad v=de,\quad t=(a+1+\mu)(u+v+b),\quad
 o=b+t+(1+\mu)(u+v).
$$
The input masks of all operands are $b,c,d,e,a,b$ and the free output bypass is $b$ in both circuits. Every raw prefix kernel agrees, also if the bypass is included, hence the family of available operand-kernel subspaces agrees. Even $C$, its coordinate incidences, and the top signs agree. In fact $W$ for the scalar internal matrix is spanned by $(1,1,0)$, with no coordinate units, and $P+\delta$ has just one polar row. This attains the excluded boundary of the strict row threshold at $r=1$.

### Exact two-bit exclusion for g

For $f$ compute $bc,de$ and send $(a,bc+de)$. A two-bit decoder can always be implemented with one AND and free affine operations. Hence $J_2(f)=2$. For $g$, suppose two paid gates suffice. A nonlinear two-bit decoder selects one corner up to complementing the target. Translate it to zero, and take invertible linear combinations of the two zero tests to remove the second gate from the first equation $H=0$. The other equation is $J=0$. The first equation cannot be identically zero since a one-bit panel would suffice. The support of $T$, either $g$ or $1+g$, is the common zero set.

Here is a direct exclusion. The weight of $T$ is 14 or 18. A nonzero affine function plus an optional single product can have weight 8, 16, 24 or 32, by choosing coordinates for the two factors. Weights above 16 cannot avoid $T$. In the balanced case the zero set has size 16, so it must contain the weight-14 choice of $T$ with just two points to spare. The Walsh coefficients of its indicator as a Boolean sign function then differ from those of $T$ by at most four each. A balanced affine sign has one coefficient of magnitude 32. A balanced quadratic of polar rank two has four of magnitude 16. Both are impossible, since $T$ has one coefficient of magnitude 20, one of magnitude 12 and all others of magnitude four.

Thus $H$ has weight eight, and is the indicator of a codimension-two flat. On $H=0$ the first gate becomes affine, so $J$ restricts there to a quadratic. Hence $T$ differs from a quadratic by a cubic-or-lower function supported on that flat. In coordinates where the flat is given by two fixed bits this difference is their two literal factors times an affine function. Its leading cubic would be decomposable. But contracting $abc+ade$ in the $a$ direction gives polar rank four, while any contraction of a decomposable cubic has rank at most two. Indeed the derivative of a product of three linear forms has its quadratic part on at most three linear coordinates, and alternating rank is even.

For a fully finite exclusion independent of that last argument, [verify.py](verify.py) enumerates the 155 possible first planes of linear factors on five bits. Basis changes and added constants only change the product by an affine term. A dependent first gate can be removed. Try every nonzero $H$ in the span of the first product, inputs and one. Exactly eight choices over both output polarities avoid the selected support, each of weight eight. On $H=0$, test $T$ modulo that entire restricted span against zero and every second product, using all 651 planes on six nonconstant generators. The constant in $1+T$ is already available. No match in 5,208 plane checks. [collision.json](collision.json) records the slices. Therefore $J_2(g)=3$. The witness $g$ has a quadratic and a linear correction. Thus the separating pair lies in the degree-three class. The homogeneous overlap examples in the table separately test the common-factor assumption.

### Exact classification at one internal dimension

There is a more general written theorem. Let $n=2k+1$, $k\ge1$, and suppose $J_1(h)=k+1$ and $W_h(t)/2^k$ is an odd integer for every $t$. Then a width-two saving **requires** a constant affine hyperplane, in every degree. It is also **sufficient**. The degree bound needed below follows from the two stated hypotheses. Thus
$$
 J_2(h)=k+1-\left[\,|W_h(0)|+\max_{t\ne0}|W_h(t)|=2^n\,\right]. \tag{4}
$$

Indeed, every nonlinear two-bit truth table is a product of two shifted bits up to an output constant. Appending this one product to a saving encoder gives an optimal $s=k+1$ gate circuit with sole output $y_s$ up to a constant. In the scalar version of (3) the output is $l\cdot x+b\cdot y+e$ with $b=e_s$ and $l=0$. The normalization is $2^{n-s}$ and the full-set equations are
$$
 (R^T\lambda,C^T\lambda)=(t+l,\mathbf1+b).
$$
Every top fibre is a singleton by oddness. Taking differences as in (3), $\operatorname{rank} C=2s-n=1$. The row space of $C$ contains $\mathbf1+b=(1,\dots,1,0)$, so that word spans it. Earlier gates cannot use this row by triangularity. At the last gate at least one operand contains the full sum of previous gates. If both do, replace $AB$ by $A(1+A+B)$, valid for bits. Now one factor is affine in the raw inputs alone. A constant factor would eliminate the last gate, so this factor vanishes on a hyperplane. This proves necessity.

To remove the degree assumption entirely, take any optimal scalar circuit under the two stated hypotheses. Here $b,l$ may be arbitrary. The same top-fibre argument gives $\operatorname{rank} C=1$. Write $v$ for the unique nonzero row. The first operand using it can use only earlier gates, all pure products of raw affine forms. Hence $U=v\cdot y$ has degree at most two. Every gate has the form $(A+cU)(B+dU)$ for raw affine $A,B$ and constants $c,d$. Since $U^2=U$, this has degree at most three. So does the output.

Conversely, choose affine coordinates $(z,x)$ making a constant slice $z=0$. After subtracting the constant the target is $zQ(x)$, where $\deg Q\le2$ by uniqueness of multilinear ANF. On $2k$ bits any quadratic uses at most $k$ products. To see this, split off a pair with coefficient one, rewriting $xy+xL+yM+N$ as $(x+M)(y+L)+N+ML$, with $L,M,N$ in the remaining variables. Repeat. Send $z,Q$ and decode their product with the constant restored. Finally the sign sum on $t\cdot x=j$ is $(W_h(0)+(-1)^j W_h(t))/2$. Its absolute value equals $2^{n-1}$ exactly for a constant slice. Maximizing over $j$ gives (4).

### Collision at every fixed spectral precision

For $k\ge2$ put $q=\sum_{i=1}^k b_i c_i$ on $2k$ bits and consider
$$
 f_k=a q,\qquad g_k=a q+(1+a)b_1.
$$
Mode $\mu=0,1$ chooses the respective function. At named frequency $(u,v)$ the exact formula is
$$
 W_\mu(u,v)/2^k=(-1)^{u+q(v)}+2^k[v=\mu e_{b_1}].
$$
This follows by transforming each pair separately on $a=1$. The two functions agree modulo $2^k$ after normalization. For both, the bias denominator exponent is $k+1$. To attain it use $u_1=b_1(c_1+1+\mu)$, $u_i=b_ic_i$ for $i>1$, $U=\sum_i u_i$, then $t=(a+1+\mu)(U+b_1)$ and output $b_1+t+(1+\mu)U$. The two optimal DAGs agree in all raw operand masks, the raw bypass mask and the full matrix $C$. Their gate-output coefficients differ. This proves equality of every operand-prefix kernel also with the bypass present.

The first function vanishes on $a=0$. For the second the left side of the test in (4) is $2^{2k}+2^{k+1}<2^{2k+1}$. Thus their respective costs are $(k+1,k)$ and $(k+1,k+1)$. Given any fixed positive number of residue bits, choosing $k$ at least that large defeats the record. The next bit of the normalized DC coefficient always distinguishes the two. [precision.py](precision.py) checks every frequency and truth table for $2\le k\le7$, with [exact results](precision.json) and additional [native requests and responses](precision_receipts.json) for $2\le k\le4$.

The correction in $g_k$ matters. Even an invertible linear change cannot make $g_k$ homogeneous cubic. Such a basis would have zero values on each vector and on each sum of two distinct vectors. Each basis vector with $a=0$ must have $b_1=0$. All with $a=1$ must have the same $b_1$, by testing their pairwise sums. This would make $b_1$ proportional to $a$ on the whole space. Thus the homogeneous examples below and the collision establish different statements.

### Controlled families

| Decision | Scalar cost | Two-bit cost | Evidence |
|---|---:|---:|---|
| $abc+ade$ | 3 | 2 | Common factor and bias |
| $abc+aef+def$ | 4 | 4 | Change coordinates to $a,b,c,d+a,e,f$ and apply the width theorem |
| Directed HC₃ | 4 | 4 | Two disjoint directed cycle monomials |
| Hub times cycle-edge parity on 5 or 6 rim bits | 3 | 2 | Rank-four rim quadratic |
| Four-by-four crown $x^T(J+I)y$ | 4 | 4 | Polar rank eight and the [quadratic width proof](../multi-output-amortization/Width.lean) |
| Hub times that crown | 5 | 4 | Common factor and rank-eight quadratic |
| Two disjoint quadratic products | 2 | 2 | Polar rank four |
| Two disjoint quartics | 6 | 5 or 6 | DC denominator and the scalar construction |
| Directed HC₄ on 12 loopless arcs | 8 to 18 | 7 to 18 | Exact spectrum and six-term construction, with $J_1-1\le J_2\le J_1$ |

For the hub controls a quadratic of rank $2k$ has some Walsh coefficient of magnitude $2^{n-k}$. This follows by factoring its paired normal form and shifting the spectrum for affine terms. For $a q$ there is a nonzero rim frequency with normalized magnitude $2^{-k-1}$, since the $a=0$ slice then contributes zero. Any scalar $s$-gate circuit has normalized coefficients in $2^{-s}\mathbb Z$ by the gate expansion. Compute $q$ in $k$ gates, then use the hub in the decoder. This proves both costs. The rim matrices for lengths five and six have kernel the two-periodic strings on the cyclic index set. For disjoint products of common degree $d\ge2$ the scalar cost is $(d-1)m$ by the same bias argument. At $d>3$ the previous rank comparison only forces at least $m$ singleton units in dimension $(d-2)m$. The equality forcing the sink count is lost.

**HC₄ test.** Label arcs 0 through 11 in lexicographic order on vertices 0 through 3, omitting loops. The substitutions
$$
 (a,\mu,0,0,c+\mu,1,e,1,1,b,0,d)
$$
give exactly the two collision functions, as [slices.py](slices.py) checks using the original six-cycle DAG and all 32 rows per mode. On the unrestricted cube 968 assignments have odd cycle parity. The minimum Walsh valuation is four, and the normalized sign modulo four has polar rank six. Thus the prior affine-sign argument does not apply. The six individual cycle indicators leave 3,027,904 opposite pairs before probing, 458,196 after five and zero after six. Each is individually necessary in this particular library, as an isolated cycle versus the empty graph shows. This does not determine optimal unrestricted encoder cost. Neither the HC₄ nor the two-quartic row is labeled a proved saving.


## Replay and scope of checks

Run **sh replay.sh** in this folder. [check.sh](check.sh) uses the local Lean 4.36.0 toolchain, one job, warnings as errors, and a local olean. [lean.log](lean.log) has the nine printed axiom lists. All use at most propext, Classical.choice and Quot.sound. [canon.log](canon.log) records the live queries. [inputs.sha256](inputs.sha256) pins inputs and earlier manifests. [replay.log](replay.log) and [receipts.sha256](receipts.sha256) cover the run and package. No project build is part of the replay.

* [verify.py](verify.py) evaluates the attaining panels, the five-bit exclusion, Walsh valuations, and the decoder-phase degree calculation. [expansion.py](expansion.py) compares the full panel expansion with direct integer transforms on 180 additional deterministic arbitrary DAGs and both collision circuits. It also checks the identical top signs. [phase_checks.json](phase_checks.json) separates all small tables from deterministic larger samples.
* [engine.py](engine.py) uses local orthogonal_panel and core boolean and finite on all assignments of the named cases, with the 4,096 HC₄ rows in eight pages. [families.json](families.json) recomputes the global opposite counts across page boundaries. [slices.py](slices.py) feeds both signed slices into the full twelve-input circuit, checks new minimum-circuit representations and tests the pair in core finite. [Engine hashes](engine_receipts.json) and [slice hashes](slice_receipts.json) include exact request and response SHA-256 values. Core jobs additionally run again with their own expected native digest. Local launcher responses use file hashes.
* The supplied probe-repair experiment has two choices, a constant and a distinguishing bit. Selecting only the second is feasible. Banning it makes repair impossible. Local [duality_study](engine/duality.reply) checks these two small CNFs, [joint_repair](engine/joint0.reply) and [its negative control](engine/joint1.reply) give minimum interiors 0 and 1. Core force_compile followed by phase_fold returns forced false and true respectively. These test a specified reduction of the probe choice. Neither engine performs general circuit minimization here.
* The separate [UV](engine/memoryUV.reply) and [VU](engine/memoryVU.reply) memory_gates controls at $a=1/3,b=2/3$, contrast $1/2$ both need three states. The first final mean is respectively $(0,1/9)$ and $(0,-1/9)$. Order can disappear from a state count. This tool models different observables and supplies no Boolean gate lower bound.

## 1. What the record forced

In the class of (4), one internal dimension forces a constant hyperplane whenever width two saves a gate. For larger internal dimensions the signed one-omission calculation forces a terminal theorem. [Sink.signedRigid](Sink.lean#L207) takes an XOR-closed internal word space $W$ of size $2^r$ containing zero. It takes an observed sign $\delta$, a top sign $P$, arbitrary single-omission signs, a product of two affine tests for each feasible unit index, a multiple-of-four tail, and $\mathbf1+b\in W$ for output coefficient mask $b$. If $r=0$ or the polar row count of $P+\delta$ exceeds $2^{2(r-1)}$, exactly $r$ unit words occur. The supported coordinates are precisely their indices. The other $s-r$ gates feed no subsequent operation in the matrix being examined and all must enter $b$. In (3) $b=0$ and the matrix includes decoder inputs. In the scalar expansion the matrix is $C$ alone.

The Lean proof factors polar rows through two bits per feasible omission, fills the coordinate subspace by XOR closure, and uses equality of cardinalities. No hypothesis of disjoint cubics, homogeneous degree, invertibility of a global transform or affine observed sign enters this terminal implication. Those conditions can enter the **derivation** of its numerical premises. In particular, the full width proof needs the cubic degree bound only for the restricted target and the recovered decoder.

## 2. What it did NOT force

The observed spectrum alone does not determine the cost of a second decoded wire. The two functions above have identical short records even after adjoining the entire raw mask sequence of the displayed circuits. Their own top signs agree as well. Here $r=1$, the only nonzero internal word is 110 in gate order, and the polar row count of $P+\delta$ is one. Replacing the strict threshold by equality would predict two sinks when these circuits have one. The actual two-bit decisions differ. This is a sharp failure of that weakening.

A target by itself does not specify a unique operand list. The collision includes explicit attaining encoders. It preserves their operand kernels and the collection of subspaces thereof. It does not promise equality of all restriction-table labels or equality of the sets of all possible minimum circuits. Different output weights already distinguish the targets. A free decoder, affine preprocessing, the choice of record and the signed HC₄ substitutions are supplied features of the experiments.

## 3. Exact minimum repair

For this two-case record zero extra bits fail. One bit suffices, namely $[W(0)/4\equiv5\bmod8]$. It reads one on $f$ and zero on $g$, exactly the predicate that width two saves a gate. [Sink.sameSpectrum](Sink.lean#L161) checks all frequencies in the kernel. [Sink.collision_repair](Sink.lean#L171) invokes the imported Obelisk fibre theorem to show that every adequate extra probe must distinguish the modes. [Sink.actualPair](Sink.lean#L243) instantiates the recovered mode label. The arithmetic cost classification is supplied by the argument above.

Local [recovery](engine/repair.reply), [finite_model](engine/model.reply), [orthogonal_panel](engine/spectra.reply) and the [full-record core run](engine/paired.reply) agree. The first three use the compressed two-case record after the full residue equality check. The core run includes every normalized residue and every bypass-prefix kernel. Its minimum repair is one. This minimum is measured in extra bits for these cases. For the whole class of (4), the single bit testing for a constant hyperplane is sufficient, and the pair proves necessity in bit count. Neither assertion assigns a cheap implementation to a general Walsh probe.

## 4. Next foundational reduction

At $J_1=s>0$, a saving at width two is exactly the existence of a size-$s$ circuit whose output is the last product up to a constant. One direction appends the shifted product decoder. The reverse sends the last two operands. Equation (4) reduces this existence question to one target test when every scalar top fibre is a singleton and $2s-n=1$. The next case is $2s-n=2$. Under the same singleton condition a prospective last product forces the internal row space to contain $(1,\ldots,1,0)$. All rows before the last gate lie in the kernel of the penultimate coordinate, of dimension one inside that space. Hence every earlier nonlinear dependency is through one common XOR of earlier products. The next reduction is to characterize those targets allowing this common XOR and a final product. Increasing the fixed number of spectral residue bits alone already fails in dimension one.
