# Blueprint 14 · Recovering distinct active sites

[Independent Rust implementation](moments.rs) · [Exact rank and wiring table](ranks.tsv) · [Checked results](checks.log) · [Replay script](verify.sh)

The input to this decoder is a bank of measured, projected differences. The caller supplies the activation window and a support budget. No decoder in this appendix supplies an activation or verifies custody of the taps. The hardware accounting for capture belongs to the enclosing study.

## 1 · The recoverable object

Write $K=\mathbb F_2[\beta]/(\beta^6+\beta+1)$ and $W=\langle 1,\beta,\beta^2,\beta^3\rangle_{\mathbb F_2}$. The Rust field test checks that $1,\beta,\ldots,\beta^{62}$ are distinct nonzero elements and have inverses. In particular this quotient really is a field. We use polynomial-basis bits, low coefficient first. A site label $i=1,\ldots,63$ denotes the element $\alpha_i$ with those six bits, not its discrete exponent. The eight-coordinate convention is $a=x+16y$ in integer packing, $q(a)=x\cdot y$ over the binary field.

For each installation position, let $y_i\in W$ be the XOR of the four high bits of its observed changes. An effective turn by an actor of norm one has $y\ne0$. Every nonzero $y$ is possible, with eight choices of $x$. With at most one effective contact per site, the support of the vector $(y_i)$ is the set of active sites. The $x$ values, order, responses and number of ineffectual attempts are outside this record.

For $1\le t\le63$, measure

$$M_j=\sum_{i=1}^{63}\alpha_i^j y_i,\qquad 0\le j<2t.$$

The zeroth word lives in $W$. The sequence has period dividing 63. Keep only $m=\min(2t,63)$ consecutive words before the binary row compression below. For $t=1$ the two words have ten significant bits. Zero means no effective contact under the promise. Otherwise the site is the label with value $M_1/M_0$ and the payload is $M_0$. Exactly 78 ten-bit strings fail this test.

## 2 · Exact decoding including zero leading moments

If two inputs of support at most $t$ agree, their difference is supported on $d\le m$ distinct labels and vanishes on the first $d$ moments. The corresponding square Vandermonde matrix is invertible. This proves injectivity, including for equal nonzero weights on different sites.

For $2t<63$ the decoder does the following.

1. Form $H_{r,c}=M_{r+c}$ for $0\le r,c<t$ and compute its rank $s$. On a valid input with $s_0$ distinct active sites, $H=V\,\mathrm{diag}(y_i)\,V^\top$ where $V_{r,i}=\alpha_i^r$. Its leading $s_0$-square block is invertible by Vandermonde, and its rank is at most $s_0$. Thus $s=s_0$. A smaller leading block can be singular even on valid data.
2. Solve $\sum_{c=0}^{s-1}p_cM_{r+c}=M_{r+s}$ for $0\le r<s$. The unique monic polynomial $P(X)=X^s+\sum p_cX^c$ equals $\prod_{i\ \mathrm{active}}(X+\alpha_i)$. That product satisfies the equations termwise. Scan the 63 labels for roots.
3. Solve the square Vandermonde system for the weights. Check the root count, all nonzero weights in $W$, and all observed moments by resynthesis. The empty case uses $P=1$. A singular required solve or a failed check yields refusal.

With a complete period use $y_i=\sum_{j=0}^{62}M_j\alpha_i^{-j}$. The geometric sum is one at matching labels because 63 is odd, and zero everywhere else. Check the support budget, alphabet and resynthesis. This branch needs no support search.

The sparse case uses $O(t^3+63t)$ field operations and $O(t^2+63)$ field words. The complete-period branch uses $O(63^2)$ field operations and $O(63)$ words. The Rust multiplier uses a 4,096-byte constant table. A product can equivalently use six binary shift-and-reduce steps. In this implementation an inverse is exponentiation to 62. These costs are for decoding a supplied bank. Accessing or storing it is extra.

## 3 · The exact binary cost of preserving the moments

Let $J=\{0,\ldots,m-1\}$. Let $O$ range over the orbits of doubling modulo 63, with $d=|O|$. On the **full** $W^{63}$ input space, the binary rank of the observation map is

$$R(m)=\sum_O d\,\min\!\left(4,\frac{6|O\cap J|}{d}\right).$$

To prove this, extend the binary matrix to $K$, preserving rank. Replace the six coordinate rows of each output word by its six successive Frobenius powers. The change of rows has entries $(\beta^{2^r})^b$ for $r,b=0,\ldots,5$. The conjugates of $\beta$ are distinct by its degree, so this is an invertible Vandermonde matrix. After this change the row indexed by $(j,r)$ has entries

$$\alpha_i^{\,2^rj}\left(\beta^{2^r}\right)^\ell,\qquad i=1,\ldots,63,\quad \ell=0,\ldots,3.$$

The site vectors for exponents $0,\ldots,62$ are a Vandermonde basis on the entire multiplicative group. For a fixed residue $k$ in $O$, exactly $6|O\cap J|/d$ rows have $2^r j=k\bmod 63$. Their $r$ values are distinct since multiplication by $2^r$ permutes the residues. The four remaining coordinates are a truncated Vandermonde matrix with the stated rank. Summing independent exponent spaces proves the formula. The use of all 63 labels and this particular four-dimensional subspace is material.

There are $2^{R(m)}$ unrestricted results. Therefore $R(m)$ bits suffice and are necessary for lossless representation of every such result. Selecting independent binary rows attains it. On a sparse promise this is an upper bound, with a separate converse below.

|Budget $t$|Raw $12t$ bits|Moment rank|Counting lower bound for recovering the sparse vector|Best binary linear site bank proved here|
|---:|---:|---:|---:|---:|
|1|12|10|10|10|
|2|24|22|19|22 within projections of these four moments|
|8|96|94|64|Open for general banks|
|9|108|100|70|Open for general banks|
|16|192|184|111|Open for general banks|
|17|204|184|117|Open for general banks|
|29|348|246|173|242|
|30|360|252|177|248|
|31|372|252|181|248|
|32|384|252|185|252|

The first extra savings beyond the two vacuous high bits of $M_0$ occur at $t=9$. In particular $M_{16}$ adds no rank after moments 0 through 15, while $M_{17}$ contributes six bits. At $t=17$ the moments beyond those for $t=16$ add no rank at all. Counts use $\lceil\log_2\sum_{s\le t}\binom{63}{s}15^s\rceil$, computed by exact Pascal recurrence on four binary limbs.

### Measurement and transport cost

`Plan::new` constructs the $6m$ by 252 binary matrix by multiplying the four input axes at each site by successive powers. It eliminates rows, retaining a basis of original output rows and a recipe for every discarded row. A direct construction uses $O(6m\cdot252^2)$ bit operations, with matrix storage and pivot tracking. The frozen Rust representation uses 32 bytes per row, $R$ encoder rows and $6m$ unpacking rows before vector headers. Logical retention is $R$ bits, while the code reserves a four-limb work word even for a ten-bit result.

There are 252 source bits once all projected differences are available. If only one-bit single-site reads are provided, all four at every site are necessary for a fixed linear bank without other side information. Otherwise some nonzero local payload would vanish. If capture instead measures arbitrary global linear rows, $R$ calls suffice for the full result, each wired to its own incidence list. For example the ten selected rows have 1,020 input incidences. Direct, unshared parity trees use 1,010 two-input XORs if retained outputs start clean and permit direct assignment. An accumulator adding every operand to an initial zero costs 1,020 updates. The analogous 22-row bank uses 2,556 incidences and 2,534 XORs. [The table](ranks.tsv) also charges reconstruction XORs for all discarded rows. These counts start at differences. They exclude the before/after measurements, physical fan-out, route lengths, storage reset, initialization, protected tapping, and execution of the interaction itself.

## 4 · A sharp obstruction at two sites

There are $1+63\cdot15+\binom{63}{2}15^2=440371$ vectors of weight at most two. The Rust check inverts each one and verifies that all packed words differ. **No binary linear postprocessing can shorten these four moments below 22 bits, even with the two-site promise.**

A nonzero kernel vector of such postprocessing would be fatal if it were the difference between two legal words. In `all_differences` the code enumerates all $16^4$ assignments on each of 1,044 deterministically chosen four-site supports and marks the actual four-moment results. It checks that all $2^{22}=4194304$ possible words have witnesses. Any witness on at most four sites splits into two disjoint parts of at most two sites each. Their code difference is the marked word. This is an exhaustive coverage certificate over output differences. The order of visiting supports only affects how soon the table fills. This result leaves the optimum over other binary banks open.

## 5 · A different optimal bank at high budgets

Here consider **any binary linear map on the projected inputs** $W^{63}$. A bank distinguishes all supports of size at most $t$ exactly when every nonzero kernel word has site weight greater than $2t$. Indeed a lighter word can be partitioned into two disjoint admissible inputs. Conversely any collision has a difference of weight at most $2t$. In this class recovering just the support and recovering the vector impose the same linear constraint. This statement does not extend the converse to arbitrary measurements on all eight actor bits.

Write $k$ for kernel dimension, so a rank-minimal bank uses $252-k$ bits. In a binary subspace of dimension $h$ on $n$ four-bit sites each coordinate vanishes on at least a $1/16$ fraction of the words. If every nonzero word has weight at least $D$, double counting gives

$$D(2^h-1)\ \le\ n(15/16)2^h.$$

* For $t=29$ require $D=59$. Restrict kernel words to those zero at a given site. This leaves dimension $h\ge k-4$ on 62 sites. The inequality gives $2^h\le59/(59-62\cdot15/16)<68$, hence $k\le10$. For equality take the words $i\mapsto \pi(\alpha_i u)+v$ with $u\in K$, $v\in W$ and $\pi$ projection to the low four bits. When $u\ne0$ there are at most four zeros because $\alpha_i u$ runs over $K^\times$ and the fibres of $\pi$ have size four on $K$. For $u=0,v\ne0$ all 63 sites are nonzero. Thus the parameter map is injective and its image has dimension ten and minimum weight 59. The optimum is 242 bits.
* For $t=30,31$ use $D\ge61$, $n=63$. Then $2^k\le61/(61-63\cdot15/16)<32$, so $k\le4$. The four-dimensional kernel of constant words has minimum weight 63. The optimum is 248 bits.
* For $t\ge32$ every nonzero word can be split into two allowed pieces. The required kernel is zero and the optimum is 252 bits.

`Dense` row-reduces this explicit kernel at setup. It adds kernel basis rows according to their pivot bits, and transmits the remaining coordinates of the representative with all pivot bits zero. This is a binary linear projection. With $k$ pivot bits it can be implemented by at most $k(252-k)$ XORs into directly assigned nonpivot outputs. A receiver zero-fills the pivots, adds each kernel word in turn, and returns the unique representative of weight at most $t$ if there is one. Setup uses $O(252k^2)$ bit operations. The direct receiver uses at most $2^k(k+1)\cdot63$ site operations up to fixed per-loop constants, plus storage of the $k$ basis rows and candidate. The largest search has 1,024 representatives. The tests enumerate every nonzero kernel word to check the achieved distances.

## 6 · What a larger receipt cannot repair

* At one site start with recipient `0x01`. Actor `0x11` hits, giving `0x10`. A second `0x11` hit restores `0x01`. Replacing the second actor by `0x13` also hits but yields `0x03`. Both actors have norm one. Both histories have projected changes $1,1$, so **all moments vanish** in either history. The second history even leaves a different full terminal recipient. Equal-site changes with different projections fuse into their XOR.
* Within the distinct-site promise, equal payloads on two different sites cancel $M_0$ but remain detectable in the rest. At budget one, `1:1 2:2` has the same first two moments as `3:3`. At budget two, `1:7 2:12 3:10` has the same four moments as `4:4 5:5`. The decoder reports the latter. Yet `1:1 2:2 3:3` gives $[0,0,6,0]$ and is refused at budget two. Passing all algebraic consistency checks only proves that a legal explanation exists.
* A single changed site substituted for another under a correctly connected bank changes the receipt. Replacing the capture path itself by a fabricated but identical code is invisible to this decoder. Recording separately before cancellation, retaining order or authenticating the tap all require additional access.

## 7 · Replay

Run `bash verify.sh` in this directory with Rust and rustfmt 1.90.0. It uses no third-party packages, treats warnings as errors, enables overflow checks and compares generated results and rank tables byte for byte. Rust counts 967,680 effective changes across all 120 allowed actors, 63 labels and 256 recipients. It checks all 252 independent input directions at every budget, 2,079 deterministic sparse examples spanning every allowed support size, the small exhaustive tests and the full-difference coverage certificate. These software tests complement the analytical proofs.

For interactive command-line use, invoke the following commands in an empty working directory containing a copy of `moments.rs`.

```sh
rustc -O --edition=2021 -C overflow-checks=yes -Dwarnings moments.rs -o demo
./demo encode 1 26:11
./demo encode 2 12:3 35:3
./demo decode 2 1000100000101010100000
./demo dense 29 1:1 5:7 62:15
./demo table
```

All numbers in the argument pairs are decimal. The left value is the site, the right the projected difference. Repeats are XORed by site. The printed bits list retained rows in selection order, starting at the low bit of $M_0$. `Some([])` is the idle explanation, while `None` means no admissible explanation. The sparse support bound is supplied by the caller.

