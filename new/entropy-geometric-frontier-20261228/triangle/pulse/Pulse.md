# What maximal reusable action forces

[Report 26](../README.md) · [Exact checks](pulse.py) · [Assignment data](family.json) · [Programs](wires.json) · [Replay](pulse.log)

**Rigidity of preparation, freedom of action.** For the actual trace every 64-pulse optimum in Report 25's minimal placement admits a 255-product, depth-three loader. Even fixing the entire prepared profile at each raw input and every pulse implementation leaves at least $2^{701}$ inequivalent assignments, allowing arbitrary relabeling of the supported pulse names. Two inequivalent assignments can differ at just two phases. The lower bound is about possible designs. It implies no choice distribution.

## 1. What is held fixed

Work at one of the eight active addresses of the [original packet](../../signed/atlas/partition1.csv). Use raw codes $q\in\mathbb F_2^9$ with sign bit $b=q_0$, all addresses implemented in parallel, and the 286 flats inert. The addresses keep their three original parities. A pulse is one original effective raw hit by a leaf sum preserving address, thus exactly $q\mapsto q+v$ with $v_0=1$. At the prepared boundary a lift must carry the state of $q$ to that of $q+v$ by a **fixed word of total turns**, without reloading. Intermediates can leave the packet. Supply the same listener and actor access as in [Report 25, Appendix E](../../action/Control.md).

Keep the exact [512 bits](../../cycle/winner.txt) $s_i$. An assignment $Q_i$ is a bijection to the codes with $b(Q_i)=s_i$. Write
$$
 j=i\bmod 8,\qquad t=i_3=s_i+s_{i+256},\qquad p=i_0.
$$
Regard them also as functions of $q=Q_i$. The increment is implemented by a fixed word. We use binary orbit dimension 265, public rows including all raw bits, a private constant and its partner $b+p$ up to a constant, and 254 variable silent rows. The induced comparison on phases is $p(i)+p(i')$. Hence $p$ is nonaffine on raw inputs, since otherwise the rank is at most $10+254$. These conditions describe the placement being optimized. The last section changes its capacity explicitly.

**Test for a fixed lift.** The linear readings of these states, in phase order, are exactly
$$
 \mathcal H=\{f:\Delta f(i)=f(i)+f(i+256)\in V\},\qquad
 V=\{g(j)+c t:g\text{ arbitrary},\ c\in\mathbb F_2\}.
$$
Indeed the successive signs already span this 265-dimensional space by [Report 23](../../cycle/Readout.md). A permutation preserves the linear dependencies precisely when its pullback preserves this space. The binary dual consists of repeated half-rows $(w,w)$ with $w\perp V$, by testing all functions on opposite pairs and then their differences. Two evaluations on the dual coincide exactly at opposite mates or identical phases. Otherwise $V$ contains a weight-two vector, but its minimum nonzero weight on the 256 pairs is 32.

It follows that permutations preserving $\mathcal H$ preserve the matching. On the pairs they must preserve $V$. Its minimum words are exactly the eight indicators of $j$. So they permute the eight colours $j$, and send $t$ to $t+g(j)$ by invertibility. Conversely these conditions suffice. For sign-preserving or sign-reversing permutations, $t$ itself is preserved by matching. Preserving comparisons additionally requires that $p$ change by a constant. These tests suffice for an actual fixed word by [the constructive extension](../../action/Control.md#5-the-actual-fixed-word-construction), including the address offsets. No guard is inferred from linearity.

## 2. A normal form at the ceiling

Let $K$ consist of raw translations on which the change in $p$ is constant. This is a subspace. Subtract a linear form agreeing with the constant changes on $K$. The remainder lives on the quotient. Its dimension must be at least two since a function of at most one bit is affine. Thus at most 64 odd masks can lift. Equality means exactly that $K$ has dimension seven, contains odd masks and all its translations preserve the matching and permute the colours. Indeed the 64 odd elements then span $K$.

At equality put $D(q)=q+Q_{i+256}$ for the **binary displacement** at $q=Q_i$. This local notation is independent of the real compression defect. Every element of $K$ preserves $D$. Consequently $t=b(D)$ is a balanced function of two quotient bits, hence affine and nonconstant. Complete it by an affine bit $a$ on that quotient. Necessarily $p$ has the form linear plus constant plus $a t$.

**The opposite map is affine.** Each raw bit is a linear reading of the prepared state, so
$$
 D(q)=\lambda(j)+t\mu
$$
with vector-valued $\lambda$ and constant vector $\mu$. Every $j$ occurs equally often within either $t$ level. Hence the multiset of displacements on one level is a translate of that on the other. Each level has just two equipopulated $a$-cosets. The XOR of the two values, counting repetitions, is therefore the same at both levels. This proves
$$
 D(q)=d_0+d_1 a+d_2 t.
$$
The span of the values has dimension $l=2$ or $3$. The constant $d_0$ is nonzero, $d_2$ changes sign and $d_1$ is sign-silent. If $d_1$ is nonzero it differs from $d_0$, since a zero displacement is impossible. In particular there is a raw linear bit $e$ with $\Delta e=1$. Every affine difference is itself invariant on pairs by involutivity.

**The colour action is restricted.** Translations in $K$ act transitively on each raw coset of size 128. Within fixed $t$ each colour has 32 occurrences. Each coset thus sees at least four colours and its image is an orbit of the elementary abelian group $K$. The possibilities are an eight-orbit or two four-orbits. In either orbit the transitive action is regular after quotienting the stabilizer, because $K$ commutes. Label the orbit by that quotient's bits. Within each coset the colour map then has a fixed linear part given by the quotient and a coset-dependent offset. This concerns a relabeling of the colours for the proof. It changes no phase.

## 3. Product count and depth are forced together

Charge the shared Boolean products of [Report 24](../../prepare/Design.md) with free linear combinations and reused outputs. The statement is about implementing an assignment, whose wiring must be specified. The original entropy data do not supply it.

Choose linear coordinates in the raw cube. Besides $e$, choose $l-1$ rows with independent nonconstant differences, taken to be $t$ for $l=2$ and $t,a$ for $l=3$. Complete with invariant rows. For $l=3$, $a$ is invariant because it occurs as a difference. Include the independent invariant bits used as differences in the completion, allowing affine offsets. For each chosen row $x$ of difference $w$, use $x'=x+e w$. These corrected bits together with the unchanged invariant rows are eight independent binary coordinates on the opposite pairs. Indeed at $e=0$ they coincide with the original complementary coordinates and each pair has exactly one such representative.

Compute all 247 nonsingleton monomials on these eight coordinates. Together with the raw bank and $l-1$ corrections this supplies all pair functions. Complete the difference basis to $V$ by $9-l$ more functions $f$ and use $e f$. The resulting rank is 265. The exact product price is
$$
 (l-1)+(256-1-8)+(9-l)=255.
$$
The lower bound is the rank increase from ten raw affine columns. One can select the 254 silent rows by completing the public rows and $b+p$ inside this basis. [Report 24's fixed transfer](../../prepare/Loading.md) then applies. The change from difference coordinates to this basis gives the same 527-turn advance construction, since the alternating row is $p$ up to a constant and the comparisons agree.

Here are details ensuring simultaneous **depth three**. In an invariant monomial group each correction $x'$ with its corresponding variable $w$. If only $x'$ occurs, charge weight two. If both occur, use $x'w=(x+e)w$ at weight two. Other single factors have weight one. Each monomial has weight at most eight. Split its blocks into two parts of weight at most four, and blocks of total weight at most four into parts of weight at most two. Such packings exist since the blocks have sizes one and two. The single weight-two correction or corrected pair costs depth one. This recursively computes each monomial once with depth at most three, and every monomial of weight at most four by depth two. We now show that all of $V$ is spanned by the latter monomials. This leaves the final orientation products within depth three.

* **One eight-orbit.** On the coset $a,t$ every colour occurs. Thus $D$ is constant at each $t$ and $l=2$. Label the colours by three bits $J$. Extending the common linear part on $K$ to the whole cube gives $J=L(q)+c a t$ for affine $L$ and a vector $c$. Invariance on pairs gives $L_{\rm lin}(d_0)=0$ and $L_{\rm lin}(d_2)=c\,a_{\rm lin}(d_0+d_2)$. Change colour basis to put $c$ on the first axis if nonzero. On the section $e=0$, the last two bits are affine in ordinary invariant coordinates alone, because their linear parts annihilate both displacement directions. Only the first can involve the corrected variable, and only affinely or multiplied by $t$. Its other quadratic terms also have a factor $t$. Thus every product of the three bits has weight at most four.
* **Two four-orbits.** Within either $t$ the two cosets cover different orbits. The orbit index is $a$ up to an affine change by $t$ and a constant. Use this index as the new $a$. It is invariant, so both displacements for a fixed $a$ lie in $K$. On each orbit use two linear quotient bits as colour labels. Their common linear part on $K$ annihilates the two displacements for that orbit, hence annihilates their difference $d_2$. The offset within the orbit depends only on $t$ and is affine. On the section $e=0$ these two bits are therefore affine without the corrected variable of difference $t$ (take the row dual to $d_2$ as that variable). At most the one correction of difference $a$ can occur. The indicator of this orbit times any product of its two bits has weight at most four, using square-free reduction. These functions span all colour readings.

In both cases $t$ is already available. Depth two on nine input bits has degree at most four and hence dimension at most $\sum_{j=0}^4\binom9j=256$. This proves the matching lower bound.

## 4. Exact ambiguity with the entire loader fixed

Fix the optimized [Report 24 installation](../../prepare/design.json), including its private profile at **every** raw word. Keep all 64 pulse actions. Ask which assignments to the given trace admit a new fixed advance on those same profiles.

Every new phase order is $Q'_i=Q_{\tau(i)}$. Its linear reading space contains every shifted sign and therefore equals $\mathcal H$ as before. Its pair comparison is the parity difference of the new indices. Indeed the old parity must alternate or stay constant under the new cycle because all comparisons are preserved. It cannot stay constant on a transitive cycle. Consequently $\tau$ lies in the group $G$ of sign-preserving permutations of the phases preserving $\mathcal H$ and parity differences. Conversely every such $\tau$ is admissible by conjugating the old advance on the orbit. The pulse maps on raw words stay exactly as before, so even their original turn lists can remain unchanged.

By the test in section 1 the exact number is
$$
 |G|=2(4!)^2(8!)^{16}(16!)^8\,2^{128}.
$$
The permutation of eight colours keeps or exchanges the two parity halves. For $t=0$ each colour has eight pairs per sign, permutable within sign. Each of these 128 pairs also admits an independent orientation exchange. For $t=1$ each colour has sixteen pairs with forced sign-preserving orientation after permuting the pairs. The [check](pulse.py) uses the actual trace and the original construction. The nine-bit windows identify every phase, so no two assignments give the same successor on named raw codes.

**Quotient by operational symmetries.** Even allow arbitrary bijections of the raw states carrying the directed advance, sign and 64 pulses to their counterparts, with a single permutation of the pulse names. One known address suffices. The exact number of equivalence classes is
$$
 \frac{|G|}{1008\cdot2^{25}} .
$$
This takes 702 bits to index in the worst case. To prove it, observe that an isomorphism between two cycles must match phases up to a shift. Preserving signs forces shift zero since the trace has exact period 512. On raw inputs the allowed relabelings therefore lie in the copy of $G$ transported by $Q$. We must intersect this group with the normalizer of the pulse menu. Its action on assignments is free.

In the original optimized chart write the raw bits in the following order, with $z$ a two-vector and $r$ a three-vector.
$$
 (b,a,z,t,x,r)=(q_0,q_1,(q_2,q_3),q_4,q_5,(q_6,q_7,q_8)).
$$
Then $p=x+b+at$, $j=(p,z)$, and the opposite mate toggles $a$ and adds $t$ to $b$. The pulses translate within each $(a,t)$ in all directions with $b$ increment one. Their generated group translates all seven remaining bits. A normalizer necessarily permutes the four orbits with a common invertible linear map of their translations and an offset on each orbit, since conjugation gives one group automorphism. Preserving sign and matching fixes $b,t$. Thus $a'=a+\alpha_t$. Parity preservation up to a constant implies $x'=x+\delta+t\alpha_t$.

The complete remaining freedom, writing $R,S,c_t$ as three-vectors, is
$$
 \begin{aligned}
 z'&=M z+\eta p+\lambda,\\
 r'&=N r+Pz+Sx+Rb+c_t+atR.
 \end{aligned}
$$
In fact the common linear part and the dependence of $z'$ solely on $(p,z)$ force the first line by restriction to $a=t=0$. The second line starts with an arbitrary common linear part. Commuting with opposite matching forces the offset change $tR$ on toggling $a$. Invertibility requires $M,N$ invertible in dimensions two and three. Every map displayed works. Counting the $6\cdot168$ choices of matrices and the 25 free binary entries gives the denominator. Requiring an affine raw relabeling removes $\eta$ and $R$, reducing it by $2^5$. Requiring all pulse names fixed sets the common linear part to the identity, leaving exactly $2^{11}$ possibilities ($\alpha_t,\delta,\lambda,c_t$).

**Exact program information.** If the design is unknown within this fixed-loader family, the following are worst-case capacities. With a specified input $q$, advance alone allows 128 different future sign rows. Its sign and $t$ are fixed, and every phase with those two labels is possible under $G$. Thus seven bits suffice and are necessary. Adding all 64 **named** pulses changes the answer to $|G|/16$ rows, requiring 733 bits.

Indeed the complete controlled future identifies the initial phase and every pulse permutation in phase coordinates. Query nine signs after any specified script by appending advances of lengths zero through eight in separate tests on the same initial case. Varying the number of initial advances visits every possible argument of every pulse. Equality of rows is therefore exactly conjugacy fixing pulse names and the given input. The named subgroup of size $2^{11}$ acts transitively on the 128 inputs with fixed $b,t$ by the formulas above. Its stabilizer at $q$ has size sixteen. For a device supplied just the present sign, with both the implementation and current phase variable, the corresponding number per sign is $256|G|/2^{11}=|G|/8$, requiring 734 additional bits. This last quotient updates reversibly since the controlled futures carry induced permutations. If every raw code is displayed at every step, the orbit reveals the entire successor, giving $|G|$ possibilities per code and 737 additional bits. These costs are for uncertainty about a whole implementation. A known fixed program requires none of these program-identification bits.

## 5. A minimum change and a different displacement rank

Define the following observable of the directed action. Count the phases where the next state can also be reached by one of the supported pulses. Equivalently count the edges of the cycle lying in the undirected pulse graph. This count survives arbitrary conjugacy, renaming the pulses, and even time reversal. It needs no occurrence law.

* The old optimized assignment gives 224 such edges. Exchange only phases 7 and 263, an unsplit opposite pair carrying codes 13 and 15. The count is then 222. Two changed phases are the smallest possible positive number for a bijection. One next sign at input 13 already separates the two. The signed sum against raw bit one drops from 4 to 0 on the 512 words. Every original pulse lift, the prepared states, even the raw loader wiring agree. What changed is the advance.
* A third assignment gives 128 such edges. Its displacement rank is three, versus two in the first pair. At phase $i$ set $b=s_i$, $a=i_1$, $t=i_3$, $x=i_0+at$. If $t=0$, take $e=i_8$ and $r$ the zero-based rank of $i\bmod256$ among the first-half positions of the same sign and residue modulo sixteen. If $t=1$, take $e=b+i_4$ and $r=(i_5,i_6,i_7)$ in low-first order. Set the raw bits to
$$
 (b,a,e,r_0+ae,t,x,i_2,r_1,r_2).
$$
The displacement toggles bit two and adds $a$ to bit three and $t$ to bit zero. Its three independent directions are visible on the four cosets. Every odd mask leaving bits one and four unchanged preserves the matching and translates the three low phase bits by a constant XOR. This gives all 64 lifts.

For each chart [the programs](wires.json) include the actual 255 products, the change to the private rows, 527 fixed advance turns and fixed lists for seven generating odd pulses. The near chart uses the same pulse lists as the old chart. Every odd supported mask is the XOR of an odd subset of the seven. Concatenate the corresponding words. Their actions commute on the prepared boundary, with no such requirement on intermediate states. Run `python3 -I pulse.py` here and compare with [the log](pulse.log). This replays the raw and private assignments, steps and inverses, and the generators on all 512 inputs and the address offsets. All these total actions vanish on the inert component. [The data](family.json) include every assignment, supported mask, residue factor, edge match, successor, next sign and signed sum against each raw mask for these three witnesses.

## 6. Why 64 requires a placement hypothesis

The nonconstant split bit $t$ is invariant under every lifted translation on **any** such 265-dimensional orbit, because the sign character fixes the matching test. Its translation periods form a proper subspace, so 128 odd masks is an absolute upper bound here.

Allow one more variable silent row and its listener, keeping the comparison pair. This attains 128. Use $a=i_8$ on unsplit pairs and $a=b+i_4$ on split pairs. Use $r$ from section 5 and set
$$
 (q_0,\ldots,q_8)=(b,a,i_1,i_2,t,i_0,r_0,r_1,r_2).
$$
Now parity is affine and the private partner $b+p$ is redundant as a reading. The 255 silent rows can hold the nonlinear complement to the ten affine columns by the same pair construction ($\Delta a=1,\Delta b=t$). The orbit span is still 265. Odd masks preserving bit four preserve matching, translate the colour and keep parity differences. The fixed-word extension applies. This extra case in [the data](wires.json) checks the assignment and lift criteria. Its existence proof uses the general extension, without serializing another 128 lists. Thus maximizing reusable action alone neither chooses the optimized assignment nor specifies the physical capacity being offered.
