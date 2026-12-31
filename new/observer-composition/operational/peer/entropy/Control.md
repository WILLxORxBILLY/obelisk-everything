# Which assignment admits the next action?

[Report 25](README.md) · [Compiler](physical.py) · [Actual F18 words](actors.json) · [Exact results](physical.log) · [Kernel counts](lean/Pulse.lean)

## 1. What the packet permits directly

Use the original public star. An active input is $C+\sum w_i e_i$ with centre $C$ incident to every leaf, and leaves mutually silent. The address retains $w_j+w_{j+3}+w_{j+6}$ for $0\le j<3$. Raw code $q$ has total parity in bit zero, $w_0,\ldots,w_5,w_{10},w_{11}$ in the remaining eight, low first. This determines the word. An effective turn between two raw states in the same address has actor their sum. It must therefore be a leaf sum of zero address and odd parity. Conversely every such sum acts on **every** active word as XOR of its odd code mask $v$, preserving the address and reversing the sign. Exactly 256 work. They fix the zero active component of each inactive flat.

At positive length $n$ every attained endpoint displacement has parity $n\bmod2$. The first $n-1$ masks can be chosen freely, and the last is forced by the endpoint. The ordered spelling therefore costs exactly $8(n-1)$ bits beyond start, length and endpoint even with the complete sign history. The projected sign is deterministic given its initial value and every empirical even-length sign sequence is balanced. This result uses only boundary-preserving single hits. [Appendix C](native/Native.md) imposes the stronger guarded-effect disclosure on a two-actor subalphabet.

## 2. Construction without a supplied answer table

Let $Q_i$ map the phase to its actual raw code. In the prescribed chart these are the nine chronological bits. In the free chart use the [Report 24 construction](../prepare/Design.md). Its inverse can be generated as follows, without reading either stored permutation.

Regenerate the trace by [Report 23's paired-cycle construction](../cycle/Orders.md). Given $q=b+2a+4z$, with $a,b$ bits, put $d=z_2$ and $h=b\oplus ad$, indexing bits from zero. Find the residue
$$
 j=2(z\bmod8)+(h\oplus z_3).
$$
Scan $u=j,j+16,\ldots<256$. For $d=0$ keep only the entries $s_u=h$, taking zero-based entry $\lfloor z/16\rfloor$. For $d=1$ keep all entries, taking entry $\lfloor z/8\rfloor$. Set
$$
 i=u+256\,\begin{cases}a&d=0,\\s_u\oplus b&d=1.\end{cases}
$$
Indeed $s_u\oplus s_{u+256}=u_3$, the unsplit classes have eight of each sign, and the four possibilities for $(a,b)$ label the two pairs in a group bijectively. [The independent inversion](dynamics.py) regenerates the trace, checks these properties and compares all computed phases to the supplied fixture. The step uses at most sixteen candidate residues per code after generation. The arithmetic specifies the wiring. The [compiled Boolean program and reversible expression](../prepare/Loading.md) implement it without a live phase query, under their stated access to raw bits, listener probes and repeated expression arguments.

This construction still uses a specific trace, ordered coordinate names and an ordering of the tied choices. Geometry alone cannot choose them equivariantly. With only address, sign and incidence on the public star, translations of the code by even masks preserve these readings and act transitively within a sign. A distinct *rooted* assignment cannot be invariant. Even allowing a change of cyclic origin fails. An equivariant cycle would commute with this translation group, whereas the centralizer of a single cycle consists of its powers, with just one nonidentity involution here. The named individual probes remove this symmetry by distinguishing the words. Once the interface and design convention are fixed no extra random information is needed.

Both traces agree even as unanchored histories at uniform phase. Anchor the next sign to bit one of the same incoming raw word. The signed correlation is $1$ in the prescribed chart, $4/512$ in the free chart. Code 1 already separates them in one advance, while the present sign cannot. If the assignment flag is unknown and one must predict all later signs at arbitrary given input, one bit of implementation identity is necessary and sufficient in the worst case. If the implementation is known the raw code suffices. A named comparison is different from an unlabelled distribution of comparisons.

There is a general price of achieving fewer than 258 products for this same trace. If all first nine signs were affine on raw inputs, the window map would be an affine bijection, preserving the original lower bound under substitution. At least one subsequent sign must be nonlinear. A balanced binary reading has a fibre of affine dimension eight precisely when the fibre is an entire hyperplane, making both fibres affine. Thus at least one fair answer in any improved chart fails to double the common hit count. For the displayed free chart all eight later signs do so. Even the spans of the two raw affine banks in phase order intersect only in the constant and the present sign, by [rank 18 of the union](dynamics.log).

## 3. One original pulse changes the minimum from 265 to 511

Demand two fixed linear actions on the same phase states. Advance by one position, or change the raw word by leaf 9 and return to the phase of that changed word. The latter permutation is $\pi_1(i)=Q^{-1}(Q_i\oplus1)$. Both actions must be reusable in any order. The raw flip at a blank boundary is one hit. Its lift to a prepared state can cost considerably more.

**Prescribed chart.** Read the bit ten advances after the pulse,
$$
 y_i=s_{\pi_1(i)+10}.
$$
There are 129 ones at even $i$ and 127 at odd $i$. [Lean](lean/pulse.log) reduces both counts using the original [witness and window inverse](../cycle/lean/Witness.lean). The binary polynomial $Y(X)=\sum_i y_iX^i$ has $Y(1)=0$ and $Y'(1)=1$. Its cyclic shifts therefore have rank **511**. Indeed the cyclic module is the ideal of $Y$ modulo $(X+1)^{512}$, and the root has multiplicity exactly one. All these answers are linear reads of the prepared state by inserting initial advances. Thus at least 511 dimensions are necessary even with a completely new encoding.

Conversely all the balanced answers under permutations of these phases have even weight. The even-weight space has dimension 511, includes the constant and is invariant under every permutation. This suffices for linear prediction. Section 5 achieves it by reversible turns while retaining the old display and old private data.

**Free chart.** Every phase reading of the original 265-dimensional carrier lies in the binary space $\mathcal H$ of functions with opposite differences in
$$
 V_9=\{\text{arbitrary function of }u_0,u_1,u_2\}+\langle u_3\rangle
$$
by [Report 23](../cycle/Readout.md). All such readings occur since the kernel of opposite differences has dimension 256. In the free chart the opposite mate of $q$ is $q\oplus2\oplus z_2$. Hence flipping bit zero preserves pairing of opposites. It toggles phase bit zero and preserves phase bits one through three by the formula of section 2. Thus $\pi_1$ preserves $\mathcal H$ and preserves phase parity differences. These are precisely the two checks for a fixed turn lift on this embedding. The [387-actor word](actors.json) realizes it, in the existing carrier. The advance already requires 265 dimensions. These two lower and upper bounds prove the exact gap of 246.

## 4. All 256 choices and a sharp symmetry bound

On either actual minimal embedding the pair comparison at phases $i,j$ is $(i+j)\bmod2$. Indeed the public sign comparison cancels the sign part of the private comparison, leaving just their alternating row difference. For an invertible phase permutation to act linearly on this span it is necessary and sufficient to preserve $\mathcal H$ by pullback, since this is exactly the preservation of all linear dependencies of the state columns. To preserve the pairing it must additionally keep or reverse phase parity everywhere. Section 5 proves sufficiency for the specified full actor access.

The [exhaustion](menus.json) gives only mask 511 in the prescribed chart. In the optimized chart the exact 64 masks are the odd masks with bits one and four zero. For a direct check of sufficiency, these preserve the opposite matcher, and change each of the four low phase bits by a fixed XOR. For necessity, bit four changing alters whether the opposite signs split. To justify why the matching itself must survive, the binary dual of $\mathcal H$ is exactly the repeated vectors $(w,w)$ for $w\perp V_9$. Two distinct pair indices are separated by such a vector. Otherwise $V_9$ contains their weight-two difference, impossible since every nonzero weight in it is at least 32. Thus equal evaluations on the dual recover exactly the pairs. With bit four fixed, changing bit one would change phase parity by a nonconstant function of $z_2$.

**No chart of this minimal one-pair type can do better.** More generally suppose on a $2^k$-cycle the induced comparison is phase parity difference and phase parity as a function of the raw code is nonaffine. Translations that preserve it up to a constant form a subspace $K$. If its codimension were zero or one, subtract a linear form agreeing with its constant differences on $K$. The remainder is a function of at most one bit, hence affine. Thus at most $2^{k-3}$ odd translations can work. Nonaffinity here is forced by the minimal placement with $M-2$ private leaf rows, the private constant and $g=s+J_{r-2}$. If phase parity were affine in the raw code, $g$ would add no dimension, leaving at most $(k+1)+(M-2)<M+k$. At nine the bound is 64. The free chart simultaneously attains it and the initialization bound. Neither objective is compulsory.

For an arbitrary menu, the smallest linear observation space is the span closed under all letter pullbacks starting with the required answers. The matrix test uses the binary Pascal rows $\binom ij\bmod2$. Advance-invariant spaces on a power-of-two cycle are exactly initial segments in this basis by the single nilpotent difference chain. For each letter pull back every retained row, take its last nonzero coefficient plus one and close by increasing the length until stable. [The compiler](physical.py) uses subset summation modulo two, which is its own inverse. Over the 256 single-pulse menus the least binary dimensions with advance are
$$
\begin{array}{c|rrrrr}
 &265&271&496&510&511\\\hline
 \text{prescribed}&1&0&1&2&252\\
 \text{optimized}&64&64&0&0&128 .
\end{array}
$$
These are also attainable orbit spans with freely supplied silent directions, listeners and orthogonal private compensation. Take a basis including the public readings, store the other rows privately, and cancel the public comparison with a private copy of constant and sign. The resulting isotropic span admits every required permutation in its closed linear space by the next construction. The initialization of any additional rows is a separate cost.

## 5. The actual fixed-word construction

At a fixed address use the public and private coordinates of [Report 24](../prepare/install.py). With all listeners present the only radical is the hub plus the twelve public listeners. Project along this radical onto the zero-hub subspace. The latter is nondegenerate. Projection is injective on the stated boundary spans since no listener coefficients occur there. A zero-hub actor works on these representatives and keeps the original hub coefficient. The other addresses contribute three independent offsets, fixed throughout the required boundary maps, silent against the orbit. They are independent of the span on one address by the address equations. These are per-address dimensions.

To extend the prescribed embedding to 511 keep its low coordinates, add 246 silent leaves for Pascal rows 265 through 510 with their listeners, and one orthogonal comparison pair for constant and phase parity. This cancels the old pairing on the orbit. The added dimensions in the orbit are exactly 246. The extra pair is required in rank if the old pairing is retained and correction uses a new orthogonal summand. Indeed $\pi_1$ fails to preserve the old pairing, so a silent correction alone cannot work. We do not assert minimum total ambient size. Each new bit is determined by the phase. It can be initialized from the raw code with the existing Boolean construction and the reusable transfer of Report 24. These extra initializations are outside its quoted 258 products.

Here is the extension algorithm on independent state columns in the nondegenerate representative space. At any stage let $W$ be the span of already matched targets. Next match current $a$ to required $b$. They have equal comparisons on $W$ and both lie outside $W$. If equal do nothing. If mutually incident turn by $a+b$, which fixes $W$. Otherwise choose $w$ perpendicular to $W$ pairing to one with both $a,b$. These equations are consistent since the only possible dependency modulo $W$ identifies their cosets. Nondegeneracy supplies a solution. Turn by $w$, then by $w+a+b$. Both actors fix $W$, the first sends $a$ to $a+w$ and the second sends it to $b$. This constructive argument also fixes the three address offsets.

[The lists](actors.json) use the old 535 coordinates. Additional leaves start at bit 535 and additional listeners at 781. The compensating pair starts at 1027. [Replay](physical.log) verifies the actual prescribed 265-dimensional mask 511, the optimized 265-dimensional mask 1, and both actions on the extended prescribed carrier. It checks every phase and the offsets, forward and reverse. All actors vanish on the inert summand. Intermediates are allowed to leave the packet. The words are fixed F18 lists with possible misses. A controller with nonlinear reloading between calls changes this contract. For example unpreparing, flipping and preparing anew can give the same boundary response without paying the linear dimension bound.
