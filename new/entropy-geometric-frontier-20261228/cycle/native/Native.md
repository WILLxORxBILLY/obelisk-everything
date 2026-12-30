# Two fixed F18 words for the actual packet

[Report 23](../README.md) · [Winning trace](../winner.txt) · [Compiler and checker](physical.py) · [Complete words](words.json) · [Finite log](physical.log)

## Formulation

Use [Report 22, sections 2, 3 and 9](../../gluing/Native.md). One fixed word of F18 turns acts each time, with F4 actors and intermediate access to the enlarged comparison space. At call boundaries the public state is the old active star at one fixed address. Its sign is read by the original centre. Private storage uses commuting leaves with listeners and one pair $h,t$ with $B(h,t)=1$ in an orthogonal summand. Listeners may be actors and have zero coefficients at reading boundaries. Initial private bits are supplied for the chosen phase and persist. No date, redraw or input-dependent command is used. The [algorithm, item 21](../../../../algorithm-20261223/ALGORITHM.md) distinguishes permission to use that word from any demand to run it.

The binary orbit dimension and private span count dimensions of the spans of the corresponding boundary profiles on each address. They exclude the cost of unused directions in the ambient comparison space. The Gram rank $q$ in this section refers to pairings between **full** boundary states.

## A shift in two turns per addition

Let $S$ advance the sign bit list $z$ of binary shift rank $r$. Set $J_i=(I+S)^i z$. The period is a power of two so $I+S$ is nilpotent on the cyclic span. Its first zero iterate is $J_r$ by cyclicity, $J_{r-1}=1$ and $J_{r-2}$ alternates. Shifting the phase adds $J_{i+1}$ into $J_i$ in increasing order of $i$.

On the 512-cycle $r=265$. Place $z,Sz,\ldots,S^8 z$ on $(n,w_0,\ldots,w_5,w_{10},w_{11})$ where $n$ is total parity. The supplied address fixes the three triple parities and thus determines $w_6,w_7,w_8$. Total parity determines $w_9$. The first nine differences and these nine shift bits are related both ways by the same binary Pascal transform, since $S=I+(I+S)$.

For orthogonal actors $a,b$,
$$
 T_{a+b}T_b x=x+B(b,x)a+B(a,x)(a+b).
$$
Thus whenever $B(a,x)=0$ the word adds $a$ exactly on $B(b,x)=1$. [Boost.obl](Boost.obl) tests both input bits, the silent and nonsilent cases, and the accompanying changes on dual probes. Choose $b$ to read the source by listener combinations. Take $a$ as the change in the raw leaves when the target difference is toggled, keeping the address and other differences fixed. Include $h$ in $a$ exactly for a change of $n$. At states with private pair $t+gh$, the pairing against $a$ vanishes, since the public parity change cancels the $h$ contribution. The source ignores the target change, giving $B(a,b)=0$.

* **Rank two.** Store $J_9,\ldots,J_{262}$ on 254 private leaves and set $g=n+J_{263}$. Update $J_0$ through $J_{262}$ by the two-turn rule. The $h$ correction preserves $n+g$. For the last source use $b=s+t$, reading precisely $n+g$, where $s$ is the public centre. Then $T_h$ flips $g$, implementing $J_{263}\gets J_{263}+1$. [Tail.obl](Tail.obl) checks these last three turns. The total Gram entries are $J_{263}(i)+J_{263}(j)$ and have rank two. Private span is 256 and the fixed word has **527 turns**.
* **Rank zero.** Store $J_9,\ldots,J_{263}$ on 255 leaves and set $g=n$. Update through $J_{263}$ using $b=h$ for the final constant source. The Gram entries are zero. Private span is 257 and the word has **528 turns**.

All boundary coordinates are in the signed shift span over the binary field, including the constant. Conversely the future signs recover the span through linear probes, so both orbits have dimension exactly 265. For general $k$ the same formulas work with $k$ public coordinates and $r$ in place of 265 whenever $r\ge k+2$. If the last alternating source feeds a public target with index $r-3>0$, that target leaves parity unchanged. The isotropic construction also works at $r=k+1$.

## Sharpness under this menu

Write $A$ for the orbit span of dimension $r$, $U$ for the step and $D=(U-I)A$. The step is cyclic unipotent on $A$, so $\dim D=r-1$. Let $V$ be the actor span of any realization of the step. Then $D\subset V$, and $A\cap V^\perp$ consists of fixed inputs, of dimension at most one. Thus the map $V\to A^*$ by pairing has rank at least $r-1$. Its kernel contains $D\cap A^\perp$. On the quotient of $A$ by its pairing radical the induced step is cyclic unipotent in dimension $q$. Therefore $D$ has pairing rank $\max(q-1,0)$ against $A$. The word needs at least
$$
 2(r-1)-\max(q-1,0)
$$
actors. Both constructions attain this bound. Allowing a larger orbit of the same power-of-two period replaces $r$ by that larger dimension.

To see the role of the private menu, use rows indexed by phase. The public rows span $P$ of dimension at most $k+1$ with pairing matrix $\beta={\bf1}z^t+z{\bf1}^t$. Let $H$ be the span of private rows and $G$ their pairing matrix in phase coordinates. Its columns lie in $H$. For one live private pair, $\operatorname{rank}G\le2$. If $M=\beta+G$ had rank four, its range would contain the entire range of $\beta$ including $z$. Since $M$ is invariant under simultaneous shifts, that would force rank at least $r>4$. Thus for this menu $q\le2$ by alternation. Other menus can admit higher rank.

Even for unrestricted direct-sum private storage, isotropy requires $\mathbf 1,z\in H$, giving $\dim H\ge r-k+1$. More generally if $P\cap H\ne0$, then $\dim(P+H)\ge r$ implies $\dim H\ge r-k$. If $P\cap H=0$ then the symmetric matrices $\beta,G$ have disjoint ranges and their sum has range the direct sum. Indeed the kernel of their sum is the intersection of their kernels. Shift invariance again gives $\operatorname{rank}M\ge r$, so $\dim H\ge r-2\ge r-k$ for $k\ge2$. These private lower bounds use the packet's public affine fibre and the direct-sum pairing assumption.

## Replay and limits

Run `bash native/verify.sh` from the report directory with Python assertions enabled. Integer bit positions in [words.json](words.json) start at zero. First come $d$ leaf bits (twelve public, then private), then $d$ listeners in matching order, then $s,h,t$. The lists give the actual chronological actor masks and one initial state per address. The checker independently computes shift rank, reconstructs the [4,382 word identities](../../signed/atlas/partition1.csv) and counted masses, and applies both words and their inverses on all 4,096 active profiles. The 286 flats are explicitly inert in a separate summand. Each single turn omission fails on some phase, because the actor fires there and the suffix is invertible. Omitting only the last turn once leaves the public bits unchanged immediately. The first wrong sign appears after **263 further full calls**, checked by transporting that error.

For `bash native/verify.sh --full` set `WORKDIR` to the prepared [native scratch](../../native/README.md#reproducing-the-checks) and use Lean 4.36.0. The [driver](native.py) runs the prepared stand-in evaluator, reverses each of the 21 judgments in isolation and checks the expected failure. [Recorded results](native.log) include Python 3.12.14, tool and certificate hashes and the Lean axiom lists. The archival `certify` exits 2 on missing `StandardComplexity`. Lean exits 0 on scratch copies dropping only that unused import with warnings fatal, no `sorry` and dependencies limited to `propext`, `Classical.choice` and `Quot.sound`. The [independent evaluator](independent.log) agrees on all 21 with no skipped judgments. The driver checks the local columns against independent formulas and uses them in replay. The large words and general dimension arguments are external to these local .obl certificates.
