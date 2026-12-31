# Three meanings of reuse, three sharp tests

[Exact enumeration](process.log) · [Fusion countercheck](congruence.py) · [Projected calibration](../marked/Descent.md) · [Formal criteria](lean/Lean.md)

## C.1 Arbitrary rank and nonlinear labels

Let $i$ index actual alternatives with weight $w_i$ derived at a declared observation cut, $s_i=\pm1$ and parent record $R$. Reuse of a deterministic label $f$ under a bank requires every action to carry equal labels to equal labels. Include public refusal, delay, command and output in that condition if observable. For a fixed target with parent mean $m_R$, put $c_i=w_i(s_i-m_R)$. The exact condition to preserve all the original conditional entropy and unresolved area is
$$
   \sum_{i:R(i)=r,\ f(i)=b}c_i=0\quad\text{for all }r,b .
$$
Use $m_R=0$ for a whole conditional bit. The variance identity in Appendix D proves necessity as well as sufficiency. With a conserved target and a public deterministic update, every adaptive public history is already determined by the initial label and public inputs. With a moving target impose the test on each pulled-back sign with its corresponding parent mean. A privately selected command can refine this partition. In a finite system refine by successors and public outputs until stable to obtain the coarsest reusable refinement of any requested readings. Test the resulting partition once for a conserved target. A failure cannot be repaired by further refinement.

For a single permutation on an attained invariant set with one parent, this classifies **all** possible records. Group whole input cycles into bundles. Choose a period $p$ dividing every cycle length in a bundle. Assign each cycle $O$ an offset $b_O$ and label position $j$ there by $j+b_O\bmod p$ on that bundle. Precisely the admissible bundles have
$$
 \sum_O\sum_{j:\ j+b_O=k\bmod p} c_{O,j}=0\qquad(0\le k<p).
$$
Equivalently every discrete Fourier coefficient of those residue sums vanishes. The output permutation forces this form by following each orbit to its return. Conversely offsets satisfying the equations construct the record. For non-invariant observer support impose descent on the full declared domain and zero weight off support. This avoids silently turning a conditioned hit into a new self-map.

## C.2 What the installed readings actually do

Write the six-bit column as $X_i$ with taps $0,4,2,8,6,10$ on the actual periodic bit string $t$. The original minus bit is mask 1. The four-slide bit
$$
 h_i=t_i+t_{i+4}+t_{i+6}+t_{i+10}=51\cdot X_i
$$
uses binary addition. The alternating form has columns $(36,20,11,4,2,1)$, projected calibration $D$ has $(32,16,8,52,10,9)$ and minimal tag $F$ has $(1,1,2,4,8,8)$. $D$ is symmetric with one unipotent block, $(D+I)^5 x=51(51\cdot x)$. On observed matched input-output pairs $(x,y)$, the conserved comparison masks are exactly $\operatorname{span}\{x+y\}^\perp$. The process identifies precisely mask 51 among nonzero linear masks iff every observed difference is silent to it and these differences have rank five. Full coverage of the graph of $D$ suffices. This follows from annihilation and rank-nullity. Counts of single states alone in the limiting census give the same reading to every nonzero probe. They cannot select a mask. The installed wiring is still an input. The lift conserves this sign on reuse but its base need not follow $D^2$ on a second application.

For the actual 512 starts, 288 of 2,825 linear records preserve four-slide fairness and only ten have uniform conditional **attained tag** laws. For the derived 63-state law on all nonzero meanings, the kernel $K$ of a linear record loses zero. Each other cell stays affine. The zero cell had $2^j$ tags with multiplicity $|K\cap\ker F|$, where $j=\dim F(K)$. Removing one copy of tag zero leaves uniformity on attained tags exactly if $j=0$ or the multiplicity was one. This includes the empty cell convention. Thus **1,841** pass, only five of which have tag fixed across each fibre. If uniformity on the entire old affine image is required on occupied cells, only those five pass. Under the single hit $B(63,x)=1$ all occupied cells are affine again, so all 2,825 pass attained uniformity and 2,144 preserve sign fairness. On each cell the latter asks whether 51 lies outside the span of public masks and mask 60.

In the ungated limit, 31 positive and 32 negative states are coprime. A refinement preserving the parent mean would have to reproduce this ratio in every cell. Only one cell can do so. This applies to arbitrary deterministic observations of the 63 states, including the 17 nonconstant partitions from the original calibration. Among those 17, seven preserve the hit maximum, none preserve the refused parent mean. In particular record 10 goes from $(63,63),(96,96),(97,97)$ to $(5,8),(13,12),(13,12)$ up to ordering, then on hits alone to $(4,4),(6,6),(6,6)$. Reusing a hit on the same input can expose more, as the native checks show.

## C.3 Fusion rigidity beyond linear records

Here is a second use of the alternating defect $\Delta=B+D^tBD$. Take the **full nonzero** binary symplectic space, dimension at least four. Let $D$ be any invertible calibration with $\Delta\ne0$. Suppose equal labels propagate under $D$ and a single binary label rule predicts $f(x+y)$ from $f(x),f(y)$ whenever the pair is positive. Legality itself may be promised. If the label merges two states whose difference $a$ is cyclic for $D$ (its iterates span), it is constant.

To prove this, write $x\equiv x+a$ for the collision and $c=B(a,x)$. For any $y$ on the same level $B(a,y)=c$ with $B(x,y)=1$, add the identical partner $x+y$ on both sides. Both calls are legal and give $y\equiv y+a$. This propagates through the entire level, excluding $0,a$. At level one each state is joined to its mate and any other state touches one of these two. At level zero take the nondegenerate quotient $a^\perp/\langle a\rangle$. Distinct nonzero silent vectors there have a common neighbour by independence of their forms. Mates are already equivalent. This proves level propagation.

For some iterate $b=D^i a$, $\Delta(b,\cdot)\ne0$ since the orbit spans. At that direction a collision exists by descent. On its propagated level the two nonzero forms $B(b,x)$ and $B(Db,Dx)$ are distinct, hence independent. Both new levels occur even after deleting $0,b$ since each joint cell has at least four points. Applying $D$ and propagating again gives every valid translation by $Db$. All its iterates are then invisible directions. Choose a basis among them. The corresponding cube with zero removed is connected (move to the all-ones basis vector by adding missing coordinates). Thus all labels agree.

For this $D$, exactly the differences with $51\cdot a=1$ are cyclic by the length-six chain. The alternating defect has rank four. **Every nonconstant joint record on the nonzero family therefore determines the sign**, for any law. All 992 opposite-sign collisions independently close to one class. Dropping calibration gives 47 or 48 classes in the corresponding least closures. Refusal-complete fusion already requires injectivity since comparison rows separate. Zero is silent. On the original 64 inputs it can be labelled separately, but isolating it gives a pure positive cell. A record preserving the original maximum must be constant even there. This proof links two defects via forced disclosure, without identifying binary rank and real variance. It requires both operations on the same record. A product without calibration reuse, or a lift whose base output follows a different action, is outside the claim.

## C.4 Physical phase advance

A deterministic label that updates on every actual step of one 512-cycle is exactly phase modulo $p\mid512$ up to renaming. This follows by tracing its output cycle. Every nonconstant such label refines parity. On even and odd phases the four-slide counts are $(118,138)$ and $(138,118)$. Consequently on each active address
$$
 U\le4071/4096,\qquad C\le g(5/64)
$$
for every nonconstant reusable phase quotient under complete laps. Both bounds are sharp at parity. The full packet pays at least $25/150528$ in $U$ if all eight addresses carry this nonconstant request. If only one does, divide the price by eight. The original mask 1 instead remains fair up through phase modulo 32, then fails at 64. The thresholds follow by enumerating each divisor on the supplied chronological string. None of the 17 calibration exceptions descends through this actual clock. In fact every ordered label pair occurs in one step for each. This identifies the operation for which an allegedly reusable record works.

## C.5 The cost of learning the invariant on the same observations

There is an information obstruction even before fusion. Let $N=D+I$ and let the acquired evidence on a marked row be the increment $e=x+Dx$. A conserved mask $a$ can be read from the increment alone on a full linear source iff $a$ annihilates $\ker N$, equivalently $a\in\operatorname{im}N^t$. Indeed every fibre is a coset of that kernel. In particular the conserved masks disclosed by increments are exactly $\ker N^t\cap\operatorname{im}N^t$. For a single unipotent block of length at least two this includes the unique conserved sign.

Here $N^t3=51$, so $h=3\cdot e$ **on each acquired row**. Learning the conserved line by testing the differences and retaining those differences against the same marked trials drives their unresolved area and conditional entropy to zero. One parity of each increment suffices to disclose the bit. Four independent increments cannot single out the line from the annihilator test alone. Five suffice, and at least one must come from a negative answer since positive increments lie in the additional hyperplane $3^\perp$. Four positives and one negative suffice on the actual phase list. Take phases $(5,9,16,18,0)$ with increments $(55,48,12,8,37)$. This is a price for this specified test with no advance knowledge of the map. It is not a lower bound on learning given the installed matrix.

By contrast, in the complete packet every cyclic shift of a whole 512-entry scan yields the same final span. Retaining **only** that span as a statistic adds zero sign information at a marked starting phase. This uses no redrawing. If public order, timing, commands, intermediate bases or reversal evidence survive, the actual receipt must be retested. The statistic does not by itself implement erasure.
