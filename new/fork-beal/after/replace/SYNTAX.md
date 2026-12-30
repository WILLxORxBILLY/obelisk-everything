# 3. A near-full syntax cost even with arbitrary seed replacement

[Exact controls](syntax.py) · [Circuit format](../exclusion/PROMISES.md#32-uniform-circuits-and-serialization) · [Shared product model](../../ALGORITHM.md)

## 3.1 Which resources are charged?

The input is the entire $H$-bit circuit description. Work in the original model with constants and XOR free, $s$ paid binary products with arbitrary shared intermediates, and an unrestricted decoder of $w$ exposed bits. All syntax preprocessing counts. For a randomized sampler fix the random tape first. Allow even different implementations for different lengths and fixed tapes. No test of an unknown truth table is involved.

**Theorem.** At all sufficiently large circuit lengths (§3.6), $s+w\ge(1-o(1))H$ for each of the following tasks, in worst case over the fixed tapes or proof strings. This holds even restricted to a uniform family of exact-half instances.

1. Emit blank or a valid replacement seed, succeeding with positive probability on every legal input. This includes any sampler of certificates from which a valid seed must be recovered, charging the whole recovery. The payload may be constant.
2. Emit blank or the correct bit, with or without an auxiliary proof, succeeding with positive probability on every legal input and never emitting a wrong bit.
3. Check a proof of the answer with completeness and soundness on legal inputs. Only a single fixed proof of answer 1 is needed for the lower bound. A checker of a replacement seed has the same obstruction.

The fraction is optimal with arbitrary final decoding since exposing every input costs $s=0,w=H$. With only one direct Boolean output, $s$ alone is at least the displayed finite bound minus one. These are structural implementation costs. Even a deterministic algorithm solving all the examples by evaluating the given circuit on two seeds is polynomial. The theorem by itself places no restriction on the existence of a polynomial-time sampler.

## 3.2 An affine obstruction

On an affine syntax face of dimension $D$ over the binary field, through any point there is an affine subspace of dimension at least $D-s-w$ preserving the entire decoded output. Process products in order. Once earlier products are affine on the current space, both inputs of the next product are affine. Restrict one to its value at the point, losing at most one dimension. The new product is affine. After all products, freeze the exposed affine wires, losing at most $w$ dimensions. This argument allows arbitrary sharing and nonlinear final decoding.

Let $B=2^u$, with $B\ge4$. Choose a set $Z$ of **holes** among the $B$ binary addresses, so that every affine subspace avoiding $Z$ has dimension at most $d$. Put $G=B-|Z|>0$. There are $R\ge1$ successive layers and one initial bank. All start on multiples of $B$. Use one seed $y$ at wire 0, constants 0 and 1 at wires 1 and 2, and $B-3$ padding ANDs of zero with itself. In the first bank, positions outside $Z$ are ones and holes are zeros, each computed as a repeated-operand constant AND. In each successive layer, holes are fixed zero ANDs. Every other gate has two independently variable addresses into the previous bank. Their upper bits are fixed. Their low $u$ bits vary freely. The origin sets both addresses at position $i$ to $i$ in the preceding bank.

Let $F$ be the conjunction of all final nonhole positions. At the origin $F=1$. Enable iff $y=F$ using
$$\neg(y\land\neg F)\land\neg(F\land\neg y).$$
Take payload $F$, or constant one for the pure seed task. All $2^{D}$ descriptions are legal, with $D=2RGu$. Each has a unique successful seed. For any seed length from 1 through $B-2$, introduce the additional seed bits before the constants and remove the same number of padding gates. This leaves the banks aligned and still forces the first bit, now allowing many successful seeds. The displayed counts use one seed.

**Bound.** On any affine space through the origin with $F=1$, each final nonhole gate has both inputs true. The projection onto each of its two address fields must avoid $Z$. Each projected space therefore has dimension at most $d$, so their combined projection has dimension at most $2Gd$. Restrict those fields to the origin, losing at most that many dimensions. Now the final layer reads every nonhole gate of the previous bank, forcing all those values to one. Repeat backwards. After $R$ steps all variable addresses are fixed. The original affine space had dimension at most $2RGd$. It follows that
$$s+w\ \ge\ 2RG(u-d).$$

Indeed fix any successful tape at the origin. The same decoded success and seed 1, or success and bit 1 in the variable payload case, forces $F=1$ on the preserving subspace. Alternatively freeze any accepting proof at the origin and apply soundness. This tolerates arbitrary dependence on syntax, a freely chosen replacement, and any number of sampled words. No inference uses an off-promise reply. The backwards restriction matters because changing several addresses can bypass an earlier faulty gate.

## 3.3 Raw lengths and tagged formulas

With the indicated padding and a chain of $G-1$ conjunctions, the gate counts are
$$a=(R+2)B+G-1,\qquad b=4.$$
Let $g(n)=2\lfloor\log_2 n\rfloor+1$, $w_0=\lceil\log_2(3+a+b)\rceil$. The exact circuit length is
$$H=2g(2)+g(a+1)+g(b+1)+a+b+(2a+b+2)w_0.$$
The tagged formula has $V=a+b+4$ variables and clause counts $(m_1,m_2,m_3)=(3,2a+2b+2,a)$, retaining repeated literals and duplicate clauses. With $c=\sum m_i$, its raw length is
$$L=g(V)+g(1)+g(c+1)+\sum_{i=1}^3m_i\left(g(i+1)+i(1+\lceil\log_2 V\rceil)\right).$$
Assert the enable, both constants, all gate equivalences and prefix equivalence to the payload. The unique successful seed gives the sole model.

The preceding affine proof counts bits of the **circuit**. For a related raw-CNF lower bound use one fewer padding gate for $B\ge 8$, shifting the banks one position earlier. Replace $a$ by $a-1$ in these counts. Since CNF variable 0 is reserved for the prefix, each variable input address plus one is now bank aligned. Its $u$ variable bits are copied into both input occurrences in the AND equivalence. Everything else is fixed. Thus the CNF encoding contains an injective affine image of dimension $D$, allowing exactly the same lower bound for procedures on the raw tagged input. The ratio to $L$ tends to $2/7$ in §3.4. There is no optimality assertion for this second ratio. This encoding argument would fail if an uncharged nonlinear normalization changed the coordinates.

## 3.4 Uniform sparse holes

A random construction suffices for existence, but a deterministic polynomial-time family is available. Take $R=u$, $k=2\lceil\log_2u\rceil$, $q=k+1$ and $u$ large. Partition the address into $q$ chunks of lengths $b_i$ differing by at most one. Each length is at least $k$. In chunk $i$ enumerate all affine $k$-flats by a translate and $k$ independent directions. Keep multiplicities if convenient. There are at most $2^{b_i q}\le 2^{u+q}$ descriptions. Repeatedly choose the point hitting the largest number of remaining flats, breaking ties in binary order. Each step hits at least a $2^{k-b_i}$ fraction by averaging over points. Thus $2^{b_i-k}(1+b_i q)$ steps suffice, since the residual count is bounded above by $2^{b_i q}\exp(-1-b_i q)<1$.

Declare an address a hole if any chunk hits its chosen set. Pad with the first remaining addresses until the number of holes is exactly
$$|Z|=\sum_i 2^{u-k}(1+b_i q)=2^{u-k}q(1+u).$$
This upper bound on the union is $o(B)$. An affine subspace avoiding $Z$ must project in each chunk to dimension below $k$, since otherwise it contains a projected $k$-flat missing the chosen set. Its dimension is at most $d=q(k-1)=o(u)$. The enumerations, membership checks and greedy steps are polynomial in $B$, hence polynomial in the full circuit length. All address variations are ordinary input bits. There is no precomputed advice. Now $G/B\to1$ and $H\sim 2RBu$, so the bound divided by $H$ tends to one.

## 3.5 Finite checks and scope

Run `python3 -IB syntax.py`. The small example uses $u=R=3$ and good positions $\{0,1,2,4\}$. These four addresses have nonzero XOR, excluding an affine plane. Thus $d=1$. There are 72 free syntax bits, giving $s+w\ge48$ in a 621-bit circuit with a 2,807-bit tagged formula. Five explicit descriptions test the origin, a failure in each end layer, a redirection to a live gate, and a bypass of a failure by the next layer. Each circuit and formula is serialized and parsed again. Each seed is evaluated against both prefixes, and the full satisfying assignment is recorded. The larger rows in the atlas use exact size formulas and rounded plotting ratios. Their gates and hole sets were not materialized.

The affine proof is a written argument. Its use of a fixed tape is valid for zero error even if successes are rare. A small probability of a wrong nonblank answer would invalidate that inference. The bound also does not apply if the decoder receives raw syntax in addition to the charged exposed bits.

## 3.6 Removing gaps between circuit lengths

In fact the circuit bound holds at **every sufficiently large integer $H$** in this encoding. Here are the details because gate-reference widths change discontinuously. This refinement is for circuit bits only.

Use $w$ locally for address width. Let $w$ be the least integer at least 100 such that, with $M=2^w$ and $n_0=H/(2w+1)$,
$$n_0\le M(1-8/w).$$
For sufficiently large $H$ the preceding integer fails, so
$$n_0>\frac M2\frac{2w-1}{2w+1}\left(1-\frac8{w-1}\right)>
\frac M2(1-10/w).$$
Write $n=a+b$ for the total gate count. For integer NOT counts $12M/w\le b\le14M/w$, put
$$n_*=n_0+\frac{wb}{2w+1},\qquad a_*=n_*-b.$$
These bounds give $M/2+M/(2w)<n_*<M-M/w$ and $M/3<a_*<M$. To hit the exact length we want
$$n=\frac{H+wb-2g(2)-2w-g(a+1)-g(b+1)}{2w+1},\qquad a=n-b.$$
The subtracted header and output terms change $n_*$ by less than five. Discard $b$ for which $a_*+1$ is within six of any power of two. This discards only boundedly many integers, since $a_*$ decreases at slope of magnitude at least $1/2$ and crosses only a bounded number of such thresholds. On the rest, $g(\lfloor a_*\rfloor+1)$ remains valid for any integer $a$ within five of $a_*$. Split the remaining intervals at thresholds of $g(b+1)$. Both gamma lengths are fixed on each resulting interval. There are boundedly many intervals, so one contains $2w+1$ consecutive integers for large $H$. Since $\gcd(w,2w+1)=1$, one such $b$ makes the desired $n$ an integer. The margins ensure $M/2<3+n\le M$, exactly the required address width.

Take $u=w-2\lceil\log_2w\rceil$ and $B=2^u=\Theta(M/w^2)$. Construct the same uniform holes for $u$. Set $R=\lfloor a/B\rfloor-3=\Theta(w^2)$, keeping $G=B-|Z|$. The base circuit needs $(R+2)B+G-1\le a$ ANDs and four NOTs. Append unused gates of the two kinds to attain exactly $a,b$, keeping output references fixed. Fewer than $2B+1$ extra ANDs suffice and $b=O(M/w)$. All choices are computable in polynomial time in $H$. Since $H\sim2aw$, $RB\sim a$, $u\sim w$, $G/B\to1$ and $d=o(u)$, the same $2RG(u-d)$ lower bound is asymptotic to $H$. No extra syntax rule or promise on the padding is used.
