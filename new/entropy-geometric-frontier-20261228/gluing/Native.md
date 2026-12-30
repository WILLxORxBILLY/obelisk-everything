# Can one retained word supply the fourth-turn test?

[Main report](README.md) · [Native driver](native.py) · [Full checks](words.py) · [Data](native.json) · [Native log](native.log) · [Independent evaluation](independent.log)

**The answer depends on which sign comparisons are required.** On the old counted names a fixed reversible update can expose nine conditionally independent signs without a redraw. In a fixed word of F18 actors with clean public input the construction needs exactly one private comparison pair if auxiliary ports are allowed in the stated direct sum. On both literal repairs even two calibrated pivot bits cannot have the joint moment that would read the fourth-turn invariant on one retained word. We prove quantitative obstructions for that experiment. None applies to computation from a known table of weights.

## 1. Where sharing lives

In the [original public star](../enact/README.md#which-operation-is-physically-allowed), write $x=s+\sum_i w_i e_i$, $B(s,e_i)=1$, $B(e_i,e_j)=0$. The twelve $e_i$ correspond to the nine $z$ leaves and three $c$ leaves. Put $n(x)=\sum_i w_i$ over the binary field and $X(x)=(-1)^{n(x)}$. Thus
$$
 B(x,y)=n(x)+n(y),\qquad
 B(v,T_a x)+B(v,x)=B(v,a)B(a,x).
$$
The second equality follows by substituting the F18 turn. It is a necessary and sufficient test for the effect of that pulse at that probe on this present input. A positive hit and a crossing incidence are both needed. The formula says nothing about a permission to perform or inspect the pulse.

[Joined](Joined.obl) uses two arms $(b,s),(c,s)$ at $s$. [Apart](Apart.obl) uses two arms $(b,s),(c,t)$ at $s+t$ with the two planes orthogonal. Both have initial local answers $(1,0)$ on each arm in the given order. Every internal experiment restricted to either arm separately agrees by projection, since the other initial summand in the separated example commutes with that arm. The listener ports read its leaf coefficient. One left $b$ turn changes the right centre answer precisely in the joined case. With centre answers as the reported pair and the two leaf turns as actions, the four leaf patterns compile to two response classes when joined and four when apart. These are two joint configurations. No memory of a prior launch appears. The example does not collapse the two owners or give them access to the listener readings.

## 2. A finite supply of independent signs

Keep the [original 4,382 words](../intrinsic/packet/README.md), 286 inert flats of counted mass 512 each and 4,096 active words of unit mass. Keep the three visible parities $R_j=w_j+w_{j+3}+w_{j+6}$ for $j=0,1,2$. The eight active addresses have 512 words each. The coordinates
$$
 R,\quad (n,w_0,\ldots,w_5,w_{10},w_{11})
$$
are invertible. The parities recover $w_6,w_7,w_8$, then $n$ recovers $w_9$. Conditional on an active address the nine displayed bits are independent and fair under counted weights.

Keep $R$ and rotate these nine bits left by one, writing $U$ here for this permutation. It needs no date input. Reading the initial sign and the next eight yields the conditional iid sign law exactly. The tenth repeats the first and joint TV from ten fresh signs is $1/2$. No deterministic mechanism from this input alone can have ten independent fair signs, since there are only 512 possible inputs in the fibre. The pure flats have their constant sign at every read. At these **supplied** weights the four-sign experiment therefore exists. Repeating the same leaf instead alternates every active sign, and passive rereading fixes every sign. The algebra does not single out the rotation.

Allowing arbitrary endpoint control, each update on the public words costs at most two conditional odd-mask turns, and one cannot suffice for the repeating update with no other state. Indeed, to factor a permutation in one balanced fibre, send every sign-changing input to its target in the first step. The remaining inputs on the two sides have equal sizes, so biject them to the remaining opposite targets. Correct these in the second step and hold the others. Each nontrivial step uses actor $x+y$ on a requested opposite pair. On the other hand an effective single F18 pulse from one active vector to another always flips sign. A fixed deterministic bijection using at most one such pulse per invocation therefore has constant or alternating sign traces. Even three independent signs fail. [Move](Move.obl) checks the odd and even distinction locally.

## 3. A fixed F18 program and the exact private cost

A stronger restriction forbids endpoint selection. Use a **fixed word** of transvections, with the same actors on every input. Each transvection preserves $B$, by bilinearity and cancellation of the two cross terms. On returning all public outputs to the active bank, sign change must be constant across inputs, since all pair comparisons are preserved. This also holds for a direct-sum private register with a common initial value and input-independent final value.

More sharply, for a common private start and output pair $(y_x,k_x)$ with $y_x$ in the public bank, necessarily
$$
 B_{\rm private}(k_x,k_{x'})=\epsilon_x+\epsilon_{x'},
 \qquad \epsilon_x=n(x)+n(y_x).
$$
A nonconstant $\epsilon$ forces two distinct private outputs with nonzero mutual comparison. Their Gram matrix has binary rank two. Returning the private component clean at every requested date precludes even the first independent sign. This proof needs the stated direct-sum separation, including absence of other uncharged outputs.

**Attainment.** Grant the star's listener ports $p_j$ as actors with $B(p_j,e_i)=[i=j]$ and $B(p_j,s)=0$, a private pair $h,t$ with $B(h,t)=1$, and the use of F4 actors and intermediate profiles in the full binary space. Start the active private component at $t$. Work at block boundaries on $x+t+g h$. To add bit $w_j$ to $w_i$ with $i\ne j$, take
$$
 a=e_i+h,\quad b=p_j,\qquad T_{a+b}T_b T_a.
$$
Since $B(a,b)=0$, this adds $B(b,\cdot)a+B(a,\cdot)b$. On these inputs $B(a,\cdot)=0$ and $B(b,\cdot)=w_j$. Thus both $w_i$ and $g$ are toggled by $w_j$. [Shear](Shear.obl) verifies the three-turn word on every local case. The extra private bit stores exactly the cumulative sign change when initialized at zero. Flat states can lie in a disjoint inert summand with private zero.

The displayed nine-cycle in the original coordinates is an invertible binary linear map. Elementary row additions suffice by elimination. [The certificate](native.json) gives 57 additions, 171 fixed F18 turns, and the checker applies them to all 8,192 active input and private-bit combinations. The private bit clears after nine updates. This proves minimal **private comparison rank two** and two attained private values at the reading boundaries under these assumptions. The program length is an upper bound. The intermediate listener components, availability of the actors and chosen boundary readings are explicit. There is no assumption that these are legal if every substep must stay in the packet bank or if only positive products of currently held terms may be used.

**General criterion for a uniform affine bank.** Keep the same star on any number of leaves with a linear visible address of nullity $d$. Require a nonzero parity functional on its kernel. Then the maximum length of a conditionally independent fair sign prefix under a deterministic reversible update without outside draws is exactly $d$. Indeed, the fibres have $2^d$ words. Extend the visible independent address coordinates and the parity to a linear coordinate system, rotate the $d$ coordinates off the address, then invert. A private pair suffices uniformly for all $d$ under fixed-word control, and is necessary when $d>1$ by the Gram argument. If parity vanishes on the kernel, the sign is already determined by the address. This is a finite comparison statement for a supplied uniform fibre. Independence for an unbounded sequence would require support exceeding every finite bound.

## 4. An obstruction even for the scalar score

Now fix a mixed bin of a [literal repair](../carrier/Native.md). Write $M$ for its integer mass, $m$ for its mean sign and $t=(1-m^2)/2$. Here $t$ denotes a probability. With four signs write $Y$ for disagreement of the first pair and $Z$ for disagreement of the last pair. The ordinary fourth-order score is
$$
 S=(1-2Y)\,2Z=X_0X_1(1-X_2X_3).
$$
[Pair](Pair.obl) checks both indicator terms. The score is signed. Requiring both pivots calibrated means $E Y=E Z=t$, as for two signs conditionally independent given this bin. Put $K=M E[YZ]$. Then
$$
 E S=2t-4K/M,\qquad
 m^2(1-m^2)-E S=4(K/M-t^2).
$$
Thus calibration plus equality of this one scalar forces independence of the **pivots**. It need not force independence of the signs. TV from the independent pivot pair is exactly $2|K/M-t^2|$ by the four cells.

If mass $F$ has both pivots zero in every continuation, then
$$
 K\ge 2Mt-(M-F).
$$
This follows by bounding the union. In every mixed repaired bin even the inert flat mass alone exceeds $M(1-t)^2$. Consequently $K>Mt^2$ even with arbitrary private randomization, arbitrary separation between the two pairs and many unobserved turns, provided the frozen words cannot move and the two calibrations apply. Logging another sign in place of the actual frozen word changes the experiment. Pure bins have $t=0$, so calibration forces zero there. No averaging cancellation can save either repaired score.

## 5. Exact costs with and without a common middle sign

Use conditional reversible matching commands with raw tests as in [report 20](../carrier/Native.md). In each mixed bin set $p,n$ equal to the mobile positive and negative counts and $F=M-p-n$. At $H=13$ keep the copy label fixed. Labels 7 through 12 contribute $6\cdot2048$ additional frozen positives because their A slice has no negatives. Require calibrated pairs, each with $r=Mt/2$ swaps. These are the exact inputs.

* $H=1$, A. $M=9826$, $(p,n)=(1056,578)$, $F=8192$, $r=544$.
* $H=1$, B. $M=6125$, $(p,n)=(992,525)$, $F=4608$, $r=480$.
* $H=13$, A. $M=200704$, $(p,n)=(14336,14336)$, $F=172032$, $r=13312$.

First take two adjacent comparisons, so $X_2=X_1$. With the shared middle word stationary in this bin, on **each** sign exactly $r$ units must change along each comparison, by balancing opposite flows. Thus
$$
 K_{\min}=(2r-p)_++(2r-n)_+ .
$$
Equality holds on a completely connected opposite-sign menu by taking initial and final segments of length $r$ on each sign and matching across signs. In general every integer up to $2r$ is possible by choosing the two overlaps on each sign separately. Thus a calibrated exact score is attainable on that menu precisely if $r$ is integral and feasible and $Mt^2$ is an integer in that interval. Arbitrary splitting removes the integrality tests. Even releasing all frozen positives would leave $2r-n>Mt^2$ for these three bins. This second obstruction comes from the shared middle sign.

If an unobserved arbitrary mobile permutation separates the pairs, the interval instead starts at $(4r-p-n)_+$. One can transport a set of $2r$ mobile endpoints to any such set. This gives the corresponding exact sufficiency test. For the label-preserving $H=13$ example the two lower bounds coincide and can be saturated separately inside the labels. Take all $c_0$ pairs on the first six labels and disjoint halves on label six. All these counts use actual active atoms. The heavy flats have not been split.

In the order A, B, A above the target masses $Mt^2$ are $2048/17,36864/245,173056/49$. The adjacent minima are $542,435,24576$. With transport they are $542,403,24576$. For B the gain is exactly 32 by swapping previously untouched positive endpoints with 32 doubly touched negatives between the tests. This transport is available with conditional odd-mask actors. Each such swap removes one overlap. Repeating the very same matching instead gives $K=2r$.

## 6. Pricing the original leaf panel

In each adjacent comparison now allow hold or one of the twelve individual leaves, with raw endpoint tests and no other public pulses. The sharp minima become $542,789,24576$. On the complete packet the greatest possible mean score is consequently $-307/37632$ for $H=1$ and $-44/1911$ for $H=13$. The actual invariants are positive, respectively $4084/204085$ and $48/2401$. The negative scores falsify the proposed reading under this operation set.

Here is the extra obstruction in B. The pair index is $j=256R+(x\bmod64)+64\lfloor x/1024\rfloor$ for the active binary word $x$ with leaf zero least significant. Exactly 79 of the 525 B negatives have $j\ge1024$. Among the 992 B positives, 544 have no B leaf neighbour outside those 79. The checker tests all twelve XOR neighbours to obtain this cut. In two commands at most $158$ of those 544 can move, giving at least 386 untouched positives. Hence $K\ge1920-(992-386+525)=789$. This lower bound still applies to arbitrary one-step permutations since every nontrivial leaf movement reverses sign and the opposite capacities at the middle word are fixed.

**Exact certificates.** In A the checker finds a degree-one-or-two edge multiset on all mobile vertices with 1,088 edges. For B use $z_0$ and $c_2$ on the 79 special negatives to get 158 different positive mates inside the cut. On the 448 outside positives and 446 remaining negatives find a degree-one-or-two multiset with 802 edges. The search uses an integral circulation with the indicated degree bounds. Alternating colours on each path and even cycle, balancing odd paths, yields equal-size matchings. The checker verifies every incidence and count directly. Replacing 354 duplicated positive targets by untouched ones realizes the adjacent all-mask optimum in B. This is the least number of non-leaf swaps among two matching commands attaining it, as each can improve cut coverage by at most one.

**Unrestricted length within the same leaf graph.** Suppose intermediate endpoint-selected swaps must all stay in the bin. They generate every permutation inside each connected component, since a path transposition uses the edges forward and back, omitting the last on return. In B the component counts by positive and negative size are
$$
 225(1,0),\quad 96(4,4),\quad 2(80,16),\quad 1(223,109).
$$
In a component with $a\ge b$ positives and negatives respectively, two adjacent tests cover at most $\min(a,2b)+b$ vertices, or $\min(a+b,4b)$ with an unobserved bridge. Summing gives at most 1,191 or 1,228. Consequently $K\ge729$ or $692$.

For adjacency use respectively 16 and 109 pairs per test in the two larger component types. Among the 96 small nontrivial components use four pairs in 51 components and three in the rest. For the bridge variant use 16 and 83 in the larger types and four pairs in 77 small components, three in the rest. These give 480 per test. Use initial and final sign segments within each component, then if allowed exchange doubly used and untouched vertices until one set runs out. The checker expands each requested permutation into permitted raw edge swaps and verifies the two bounds. This proves a strict hierarchy even with unlimited endpoint processing inside each component. A and the label-preserving $H=13$ bin already reach their respective minima with one leaf per comparison.

## 7. What happens when calibration is sacrificed?

On the full opposite-pair menu require only the second calibration. If the first matching has $y$ pairs in the same mass units, the exact score still forces $K=Mt^2$, since $E S$ uses the second marginal. The new lower bound is $(y+r-p)_++(y+r-n)_+$. Therefore the largest $y\le r$ compatible with equality after arbitrary splitting is
$$
 y_*=\min\left\{r,n-r+Mt^2,\frac{p+n+Mt^2}{2}-r\right\}
$$
for these $p\ge n$ examples. This follows by requiring each of the two affine terms and their sum to be at most $Mt^2$. The minimum overlap is attained at $y_*$ by opposite segments and equals the target. A value $y>r$ would only increase the obstruction. The nearest first pivot rates $2y_*/M$ are $2626/83521,95778/1500625,267/9604$.

On the unsplit packet every score under the matching contract is an integer multiple of $4/M$, since each second comparison moves an even number of units. Matching the scalar alone requires an extra uniform copy factor divisible by the denominator of $M m^2(1-m^2)/4=r-Mt^2$. The least factors per bin are $17,245,49$. These suffice even for the nearest first rates. Distribute $y_*$ across copies using floor and ceiling in the required proportions. For the first two bins the minimum overlap is affine across those two integers. In the third bin keep 1,024 first pairs on label six opposite the 1,024 second pairs, and put the remaining first pairs on label zero where all second pairs are enabled. The resulting overlap is $2(y-1024)$. For a common uniform factor on both $H=1$ bins take the least common multiple. These constructions supply extra copies and choose the rates using the desired score. They do not sample independent pairs or infer a law.

## 8. Scope and replay

Run `python3 -I words.py` for the independent finite enumeration and `python3 -I native.py "$WORKDIR/verified"` in the prepared environment for native composition. [The driver](native.py) runs 61 local judgments across six programs, reverses each in isolation and verifies the failing index. The independent evaluator checks all 61, including four derived formulas. The archival `certify` import of `StandardComplexity` is still unavailable. The driver checks exit 2, then Lean checks scratch copies with only that unused import removed. The logs record hashes and axioms. The finite checker reproduces both signed partition CSVs and composes local tables on all words. Flow optimization, controller synthesis, probability assignments and general lower bounds are external to the local language judgments. No new gate or source law is postulated as part of the register.

## 9. One cycle and the cost of an actual time reading

There is a large gap between the stationary ensemble in section 2 and what one orbit sees. On each of the eight active addresses the rotation has period dividing nine. Even the fraction of negatives over one cycle cannot be $1/2$. Here are two sharp resource tests with **declared** path requirements. [Trajectory replay](trajectory.py) · [data](trajectory.json) · [log](trajectory.log).

### 9.1 How much frozen mass must be released?

Consider a bin of integer mass $M$ with sign probability $p=a/b$ of plus in lowest terms, $0<a<b$. In an explicitly **relaxed comparison experiment**, allow all integer mass units to be distinguished and each to have $R$ equiprobable copies. Allow an arbitrary permutation preserving the bin. Begin uniformly on the copies. There are $F$ units with forced constant plus signs, no forced negatives. Ask for the iid sign law through window length $k\ge2$.

The necessary and sufficient conditions are
$$
 b^k\mid MR,\qquad F\le M p^k .
$$
If some frozen copies can be freed, the exact minimum freed mass is $(F-Mp^k)_+$ in original units whenever the divisibility holds. The least multiplier is $b^k/\gcd(M,b^k)$.

Indeed, the all-plus probability alone gives both constraints, including divisibility by coprimality. To attain them use vertices indexed by strings of length $k-1$. Every $k$-string of weight $j$ in negatives gives an edge from its prefix to its suffix with multiplicity
$$
 \frac{MR}{b^k}\,a^{k-j}(b-a)^j.
$$
The incoming and outgoing sums agree by marginalization. Reserve as many all-plus loops as needed and available, each on its own fixed input. Every remaining non-loop edge has positive multiplicity. The graph stays strongly connected by appending any target string and skipping harmless self-loops. Run an Euler circuit through all residual edges. The first letters on these edges produce exactly the required windows together with the fixed inputs. Assign the existing movable copies by sign. This works in both time directions as a permutation. If an individual orbit itself must give the law, reserved inputs are forbidden on that orbit. With all inputs mobile the single circuit gives the exact frequencies on every starting phase. In this full-permutation model the shortest such period is $b^k$ if no other coverage is asked for.

At four reads the checks give the following thresholds. Frozen counts include the immobile slice of H=13. The relaxation permits motion across copy labels and access to subdivisions of massive flat atoms. These permissions are absent in sections 4–6.

| Bin | Positive rate | Least copies | Minimum mass to release |
| --- | --- | --- | --- |
| H=1 A | $16/17$ | 17 | $8192/17$ |
| H=1 B | $32/35$ | 245 | $80384/245$ |
| H=13 A | $13/14$ | 49 | $1117952/49$ |

Even the all-plus event already fails on the retained support. The multipliers agree with those of the less demanding score in section 7 because the same denominators survive reduction in these three examples. This does not equate the score with the joint law. If the frozen constraint is kept, unlimited copies still fail here.

### 9.2 Why time costs exponentially more for a fixed F18 word

Now return to the original fair active fibres. Require exact frequencies of all $2^k$ sign windows on **one cycle**. Under a repeated fixed word of F18 actors let $s$ denote the binary dimension of the span of the full states on this orbit. Then
$$
 s\ge 2^{k-1}+1.
$$
This lower bound even allows a nonlinear readout on that state with no external clock. The state period $m$ is divisible by $2^k$, from the frequency of the constant window. The word is invertible linear. Write $m=2^h u$ with $u$ odd. On the orbit span its $u$th power is $I+N$ where $N^{2^h}=0$ by repeated squaring. If $s\le 2^{h-1}$, nilpotence gives $N^{2^{h-1}}=0$, contradicting minimality of the period. This proves the claim. It need not hold with endpoint choice depending on the current input.

An exact converse for a **prescribed** cyclic binary trace of period $2^k$ uses its shift rank $r$ over the binary field. Require that each length-$k$ window occurs once. Read the binary sign by its original linear comparison. The matrix of all shifted sign lists factors through the state span by applying the linear readout at all future offsets. Thus $s\ge r$. This bound is attainable with the following extra private storage and access. For the nine-bit fibre use $k=9$.

Take the first nine shifts as coordinates. They are independent since the windows exhaust the nine-bit cube. Complete them to a basis of the shift span. A phase now gives a column of $r$ coordinates on which the next phase acts by an invertible linear map. Read the first nine as `(n,w0,…,w5,w10,w11)`, invert the address chart and retain the remaining $r-9$ coordinates in private commuting leaves with listeners. The latter leaves have zero incidence with the public centre. Extend the map by the identity on the three address coordinates. After the linear chart change this is an invertible binary transformation on the twelve public bits and the added bits. Compile it by additions as in section 3. For a private target leaf use $a=e_i$ without $h$ since its comparison with the state is already zero. Keep the private pair for the public targets. Its varying coefficient is the difference of current and starting parity when initialized clean at one phase.

The constant list belongs to the shift span. Indeed the shift minus identity is nilpotent on it, so its kernel contains a nonzero constant list. Thus on a fixed address every coordinate of the complete boundary trajectory, including the centre, address and pair, lies in that same shift span. This proves $s=r$ exactly. The additional leaves are initialized to the required phase and persist. This assertion concerns orbit span, not minimum ambient symplectic dimension or a clean lift on arbitrary inputs. The argument works for any affine fibre of nullity $k$ with visible parity variation.

The checked 512-step circuit has **rank 507**. Each original active word occurs once per address. The proof gives a fixed linear implementation if the stated extra storage is granted. Alternatively with arbitrary endpoint selection the cycle alone uses no added leaves by section 2. Even the general lower bound 257 rules out single-cycle uniformity on the small fixed program's original ambient space. This yields matching exponential order in binary span versus linear storage for ensemble readings. None of the constructions supplies a choice of observation dates, or requires a device to execute a cycle.

## 10. A shortest native test for each missing probability

The [new observer classification](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c5c26865f4dfee2ea725520668237290b7dbd9a2/new/observer-composition/REPORT-09.md) suggests asking about total production. Use its actual hit rule
$$
 F_a(x)=B(a,x)(x+a).
$$
A miss here sends the input to zero. F18 on a miss would leave it alone. Price a **fixed word of productions**, with F4 actors from the extended star of section 3, accepting precisely on nonzero output. There is no extra final distinguishing test. This differs from charging individual passive reads. The [native example](Guard.obl) checks two coordinates and a restoring product. The [full expansion](words.py) tests every original active input against every one of the sixteen old address and sign cells.

**For any one such cell four productions are necessary and sufficient to accept it. Five are necessary and sufficient to restore every accepted input as well.** Each of the sixteen probabilities needed in section 1.4 of the report therefore has an explicit realization as the probability of success, provided the listener actors, nonzero reading and initial law are given. Use the separate active branch, treating inert flats as rejections. If conditioning on active inputs, its total mass must also be supplied.

Indeed after $j$ hits the state is $x+A_j$ where $A_j=\sum_{i\le j}a_i$. The next hit is one affine condition on the original twelve bits,
$$
 B(a_{j+1},x)=1+B(a_{j+1},A_j).
$$
A hit cannot produce zero by alternation. To select a codimension-four cell requires four independent linear parts. To restore even one success the sum of the actors must vanish, so their linear parts are dependent. This proves both lower bounds.

For the first three actors take the listener sums for the three triple parities, adding $e_9$ as needed to test either required bit. Use mutually silent listeners, with the specified unit incidences and zero hub incidence. The addition changes the constant by one and leaves all three prefix pairings unchanged. For the fourth start with the sum of all twelve listeners. Add $e_0+e_9$ if necessary to make its comparison with $A_3$ one. This preserves its comparison on all active inputs and toggles the required prefix pairing exactly once. Then use $e_9$ again to choose the required parity. Consequently $B(A_4,x)=1$ on every survivor, since the first three actors each compare as one to the input and the last as zero. A final production by $A_4$ restores the input. The old active case counts after the successive products are $2048,1024,512,256,256$. With no listeners and only star actors all tests factor through the sole total parity, since even leaf differences are radical there. The address test then fails.

This gives a sharp operational distinction. Under the extended menu the product probabilities can compute $W$ at arbitrary positive raw weights. The restoring test itself is idempotent. Repeating it on a survivor cannot give another independent draw. Recovering the **entire** initial active word after a possible rejection with no other outputs requires at least 3,840 receipt values since all rejected cases map to zero. This is exact at the level of an injective encoding by numbering those cases and reusing any one value on survivors. No implementation of those receipts by the bare product is implied. Thus even the menu forcing full predictive memory under the hypotheses of Observer 09 does not compel the occurrence or reuse law.

### 10.1 The exact price of hiding rejection for repeated calls

The new [Integration 07, junction theorem](https://github.com/WILLxORxBILLY/obelisk-everything/blob/8d6fe1baff564149b2e47f3ad1e26caf75241454/new/integration/report-07/05-junction.md) permits a stronger conclusion. Take this one fixed five-production test as a whole call. Require the indicated public result after every call through horizon $h\ge1$ with no new inputs, no escaped outputs and the **same** unitary or permutation each time. All 4,096 starting words are distinct orthogonal labels and the initial auxiliary state is common. The zero output is a separate public label. For quantum outputs require this exact pure label on the rejected branch at every such boundary. Intermediate outputs inside the five productions are unconstrained here.

The **least hidden dimension is exactly $3840h$** in either model. Let $V$ be the initial subspace of rejected inputs, of dimension 3,840, and $S$ the repeated operation. Each $S^j V$, $1\le j\le h$, lies in the public zero sector tensored with the hidden carrier. For $0\le i<j\le h$,
$$
 \langle S^i v,S^j w\rangle=\langle v,S^{j-i}w\rangle=0
 \qquad(v,w\in V)
$$
by the distinct initial and zero public labels. The $h$ transported spaces therefore require that many dimensions. To attain the bound, for each rejected word $x$ cycle its initial state through the $h$ zero states with hidden labels $(x,1),\ldots,(x,h)$ and back. The common starting hidden value can be any one of these labels since the public input is different. Fix every accepted initial state and complete by identity elsewhere. The [checker](trajectory.py) verifies these disjoint cycles on actual labels. Infinite exact closed repetition is impossible. The construction can return the lost input on the next call after the paid horizon, when the specification expires.

This prices a reversible implementation of the total map under an explicit demand for repeated public outputs. It licenses neither a repeated command nor an irreversible zeroing operation on the actual controller. In particular the public result is idempotent, even though retaining that result indefinitely in this closed model is impossible.
