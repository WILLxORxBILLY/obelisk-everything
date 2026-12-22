# What an indispensable handoff forces

**The exchange law can force perfect transmission through a chosen sequence of anchors. It leaves the order of the two programs free.** Even with every handoff indispensable, the two programs can have a zero mixed coefficient. In a second example they can return exactly to their starting state forever.

A positive result survives. In the calibrated harmonic model, strict alternation of two balanced unit programs forces a minimum amount of change in the mixed coefficient *during* the cycle. The largest final response achievable by rearranging the vertical signs equals the least interior variation over common reference shifts. Copying each incoming horizontal sign already guarantees a nonzero result. The live register alone need not reveal that sign.

[Interactive experiment](Live.html) · [Kernel proofs](Live.lean) · [Native Obelisk run](live.py) · [Independent audit](audit.py) · [Verification](verify.log)

![The 17th gate uses the previous answer 275 as an anchor. Skipping it changes the endpoint. The signed response still cancels.](Relay.png)

## The Moving Anchor Theorem

Use the proposed [guarded port axiom](../../../obelisk-v7/core/Obelisk/Readings/PortAxiom.lean#L243), with three distinct ports available. Denote the guarded exchange by $S_{b,x}a$. For fixed, distinct $b,a$, make **the varying input an anchor** by the equality program

$$ R_{b,a}(x)=\begin{cases} b & x=b,\\ S_{b,x}a & x\ne b.\end{cases} $$

The first case belongs to the program. It does not change the raw exchange table. None of the 1,808 live gates in the intact runs takes that branch. They all have three distinct inputs.

For every allowed table,

$$\boxed{R_{a,b}R_{b,a}=I.}$$

At $a,b$ this is the fixed-point law. For three distinct inputs put $y=S_{b,x}a$. The fourth-port theorem gives $y\ne a$ and $S_{a,y}b=x$. Interchanging $a,b$ gives the other inverse. [Lean proof from the guarded axiom](Live.lean#L19)

Consequently every remaining sequence of these gates is injective. Replace a live value with **any different port**, keeping the rest of the program fixed, and the very next output and every later output change. At an active triple the output differs from the input, so bypassing that gate changes the endpoint. If all stage values are distinct, bypassing any nonempty contiguous interval also changes the endpoint. [Lean intervention and bypass proofs](Live.lean#L37)

This establishes sensitivity to an intervention on the single register. The stronger question of whether a different algorithm can obtain the same endpoint with fewer instructions depends on the instruction set. One exact length bound appears below.

## The Cut Theorem

**Directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** Fix the program, current position, references and control settings. Allow the initial register to vary, with no copy retained. Let $u(i)$ be its present value, $F$ the remaining program and $r(i)$ the surviving state after cutting the register. Both $u$ and $F$ are injective. The target is the correct final port $F(u(i))$. When $r$ is constant, two different seeds have the same remaining record and different targets. A tag $t$ repairs the cut precisely when

$$ (r(i),t(i))=(r(j),t(j))\ \Longrightarrow\ F(u(i))=F(u(j))
\quad\Longleftrightarrow\quad t\text{ is injective} $$

where the implication is required for all $i,j$. A catalogue of $N$ seeds therefore needs $N$ tag values. The rank of the live register attains the bound. Decode the rank to a port and run the suffix. The complete register also determines the input by reversing the prefix. [Lean](Live.lean#L58)

At $p=h=1$, the native experiment varied the initial port from 17 through 32. At each of the 33 boundaries of the first circuit, the native finite compiler and independent local compiler recovered the 16 distinct target ports with exactly four binary probes. Both decoders were executed. [First 17 cuts](cuts0.json) · [Remaining 16](cuts17.json)

This cut model states what information is lost. If another copy of the seed or a sufficient record of it survives, it can supply the missing information. The experiment charges no energy or gravitational cost to the tag.

## The Five Switches Theorem

The [earlier three-dependency result](../orientation/Results.md#the-three-dependencies-theorem) concerned the minimum number of well-placed pairwise precedences sufficient to force nonzero area among **all** legal interleavings. A particular sufficient rule for $TTtt$ and $DDdd$ was

$$T_1\prec D_2\prec T_4\prec D_3.$$

A subscript counts occurrences within a program irrespective of sign. Hold both programs fixed. In the word **TDDTdttd**, the last two events in this rule occur in the opposite order. At each switch the other program receives the only live register. Its five adjacent cross-program precedences are

$$T_1<D_1,\quad D_2<T_2,\quad T_2<D_3,\quad D_3<T_3,\quad T_4<D_4.$$

Together with the two chain orders these fix the whole word. Each is a cover of the total order. This wiring forces zero area. Even a completely determined order can be the wrong order for a nonzero response.

There is a sharp minimum in a different class. Take a balanced two-axis word using both axes with no adjacent inverse moves, including across its closing seam. Merge same-axis runs cyclically. Their signs are constant. There must be an even number of runs, at least four. Four runs describe a rectangle of nonzero area. A zero-area word therefore has at least six cyclic switches, hence at least five internal switches in a linear presentation. The example attains both bounds. This count assumes cyclic reduction and full serialization. It does not revise the earlier three-precedence minimum.

### Implementing the register with exchanges alone

For a countermodel take the harmonic projective line over the reals, using rationals in the native runs. The [model verification](../orientation/Results.md#exactly-how-much-positivity-follows-from-the-guarded-test) reduces the nontrivial guarded comparison to the impossibility of two real squares summing to $-1$. This is one allowed realization. The guarded axiom does not select it. Choose a frame $\infty,0,1$, independent inputs $p,h$ with $h\ne -1$, and abbreviate

$$c=p^2/4,\qquad r=(1+h)^2,\qquad z=1/r.$$

The controls are $T(q)=q+c$, $D(q)=rq$ and their inverses $t,d$. The frame, choice of programs and input settings are supplied. All numerical settings needed by a live gate are constructible in the frame. Negation uses $S_{\infty,0}$, doubling uses $S_{\infty,x}0$, halving uses $S_{0,x}\infty$, and $S_{p,-p}1=p^2$ for nonzero $p$. A midpoint followed by doubling adds two numbers. Use the known value at equality whenever the midpoint anchors coincide, and use zero directly for the square of zero. [Native setup and reference graph](live.py)

In this chart $S_{\infty,x}a=2x-a$ and $S_{0,u}a=ua/(2a-u)$ for distinct anchors. Reading compositions from right to left,

$$
\begin{aligned}
T&=R_{0,\infty}R_{\infty,-2c},\\
J_a&=R_{a,\infty}R_{0,a}R_{\infty,-2a},\qquad J_a(q)=-a^2/(2q),\\
D&=J_{1+h}J_1,\qquad d=J_1J_{1+h}.
\end{aligned}
$$

Replace $c$ by $-c$ to implement $t$. For $J_a$ the first two values are $2q+2a$ and $-a-a^2/q$. The last takes the midpoint with $a$. The equalities extend projectively, with $0$ and $\infty$ interchanged by $J_a$ for $a\ne0$. The equality guard fills the fixed points of the corresponding fractional linear maps. [Lean checks the finite formulas](Live.lean#L82)

Thus each of the four eight-move schedules below consumes two raw exchanges per translation and six per dilation. Each live output is used as the next anchor, with the endpoint available to start the next lap. Setup gates are accounted for separately. $T$ and $D$ do not commute for generic settings.

| Word | Signed area $A$ | $\chi_{\rm ex}$ | Displacement at $q=17,p=3,h=1/3$ |
|---|---:|---:|---:|
| TDDTdttd | 0 | 0 | 441/1024 |
| TDTDtdtd | 2 | −1 | 1575/1024 |
| DTDTdtdt | −2 | 1 | −1575/1024 |
| TTDDttdd | 4 | −2 | 1575/512 |

Each row has 33 distinct stage values. Only the interleaving changes. [Native example](match0_1.json) · [All registers](study.json)


## The Alternating Return Theorem

Now demand a handoff to the other program after **every** control move. Let both programs be balanced. Write $X,Y$ for the signed horizontal and vertical counts. For a horizontal move of sign $s_i$ at height $y_i$, the subsequent vertical moves rescale its translation by $r^{-y_i}$. Hence the displacement $W$ of any balanced word is

$$W(p,h)=cP(z),\qquad P(z)=\sum_i s_i z^{y_i}.$$

The signed area satisfies $A=\sum X\,\Delta Y=-\sum Y\,\Delta X=-P'(1)$ by telescoping $XY$. With the [previous calibration](../mixed-response/Response.lean#L69),

$$\chi_{\rm ex}=-\tfrac12\partial_p^2\partial_h W(0,0)=P'(1)/2=-A/2.$$

For the original pair $TTtt,DDdd$ strict alternation **does** force $|A|=2$ at every cyclic phase. The law permits other programs with the same inventory of signed moves.

| Programs | One strict order | Horizontal heights | $P(z)$ | All initial phases |
|---|---|---|---|---|
| $TTtt,DDdd$ | TDTDtdtd | 0,1,2,1 | $1-z^2$ | magnitude 1 |
| $TtTt,DDdd$ | TDtDTdtd | 0,1,2,1 | $(1-z)^2$ | zero first order, nonzero second |
| $TTtt,DdDd$ | TDTdtDtd | 0,1,0,1 | $0$ | identity |

In the second row, starting with the other program gives **DTDtdTdt** and $-(1-z)^2$. In the third, the two positive horizontal moves occur once at each height, as do the two negative moves. All contributions cancel exactly. In the first row the upper and lower horizontal directions are opposite and the middle contributions cancel. Rotating either sign list and choosing either owner to start gives the indicated classifications. [Exact check of 32 indexed starts per pair](phase.log)

**Second order.** The second row and the five-switch word both give

$$W=\frac{p^2}{4}\bigl(1-(1+h)^{-2}\bigr)^2=p^2h^2+O(p^2h^3).$$

At $q=17,p=h=1$ this is $9/64$. The intact endpoint is $1097/64$. Bypassing gate 17 alone changes it to $273/32$. All 528 possible nonempty contiguous interval bypasses change it. [Native graph with direct references](live0_1.json) · [Lean exact return and derivative](Live.lean#L99)

This particular map cannot be realized with fewer than eight letters from $T,t,D,d$, even if alternation is dropped. Equality for all $q,p,h$ forces zero net dilation by the coefficient of $q$, then zero net translation count by setting $h=0$. The Laurent coefficients of the target are $1,-2,1$. Their absolute sum requires at least four horizontal moves. Visiting height 2 and returning requires at least four vertical moves. This argument does not claim global optimality over arbitrary exchange circuits.

**Exact closure.** In the third row every one of the 32 single deletions changes the endpoint, and so does every proper nonempty interval bypass at $q=17,p=3,h=1/3$. The 32 stage values before closure are distinct. Only skipping the entire loop preserves the endpoint. A task asking solely for its final port can therefore skip the loop. A task requiring the intermediate exchanges cannot. [Orbit](orbit.json) · [Lean identity](Live.lean#L168)

Both examples can execute indefinitely. For strict alternation, pass a single register back and forth. Each side advances its local sign list upon receipt. A two-phase toggle implements $+,-$ and a four-phase register implements $+,+,-,-$. In a fixed frame the bit flip is $S_{\infty,1/2}$ on $0,1$. A two-bit register increments modulo four by flipping the low bit and conditionally flipping the high bit if the old low bit was one. The owner bit switches each time. This finite control is reversible, because the old phase can be reconstructed and the corresponding gate inverted. These small controllers are a possible implementation, supplied with the wiring. The native traces unroll one period. A single live output fixes an anchor, while local phase and wiring determine which other two ports are used.

In the exact-closure case the complete register and phases recur, so the same 32 active gates repeat. In the second-order case the initial register advances by $9/64$ per lap at the displayed settings. For $q\ge17$ the translations have positive inputs greater than 1. Each first inversion of a dilation pair has input above 1 and produces $-a^2/(2q')$ with $q'$ the input to that inversion. Here $q'\ge17$ and $a\in\{1,2\}$. The second inversion therefore has input in $[-2/17,0)$. Neither inversion encounters the exceptional inputs $0,-2a,-a,-a/2,\infty$ for its own gain. All live gates remain active. Distinctness of every stage across different laps is unnecessary.

## The Interior Variation Theorem

For strictly alternating, balanced unit programs with $n$ moves **per side**, let $\chi_j$ be the same mixed derivative of the register displacement at the end of control move $j$, with the starting register held fixed. It is a prefix reading in one common calibration. Count variation at control boundaries, excluding setup and the internal implementation of a control.

$$\boxed{\sum_{j=1}^{2n}|\chi_j-\chi_{j-1}|\ \ge\ n/4,\qquad A\equiv n/2\pmod2.}$$

At $h=0$ a prefix sends $q$ to $q+X p^2/4$. A horizontal step adds a term independent of $h$, so it leaves $\chi$ unchanged. A vertical step of sign $t$ multiplies by $(1+h)^{2t}$, so its change is $-Xt/2$. This also proves the area formula for prefixes, without requiring closure.

For a horizontal start, $X$ just before successive vertical moves has alternating parity odd, even, odd, even. A vertical start reverses those parities. Exactly $n/2$ vertical moves therefore contribute an odd integer to $A$, each changing $\chi$ by at least $1/2$ in magnitude. Alternating $T,t$ attains equality in the variation bound. [Lean parity and variation proofs](Live.lean#L183) group consecutive pairs for the horizontal start. A vertical start also follows by the direct parity count above.

* If $n\equiv2\bmod4$, every such balanced pair has $|\chi_{\rm ex}|\ge1/2$. The unit square realizes the lower bound. For any such $n$, choose alternating horizontal signs, and assign the $n/2$ odd-indexed vertical signs to sum to 1 and the even ones to sum to $-1$.
* If $4\mid n$, repeat the four-turn cancelling examples. Thus strict alternation alone forces a nonzero **final** coefficient exactly in the first case for positive even $n$.
* For the second-order witness the successive vertical changes in $\chi$ are $-1/2,0,+1/2,0$. The total variation is 1. In the exact-closure witness they are $-1/2,+1,-1/2,0$. The total variation is 2.

The normalization and the set of sampled boundaries matter. This quantity measures the movement of a derivative. There is no deduction here that the network stores its absolute variations or that these variations represent gravitational curvature.


### Shifting the initial reference

Allow an arbitrary smooth initial register $q_0(p,h)$ in this same affine chart. Put $\alpha=2\partial_p^2 q_0(0,0)$. The change at a vertical move becomes $-t(X+\alpha)/2$. Indeed $q(p,0)=q_0(p,0)+Xp^2/4$ before that move, and the derivative of its multiplier at zero is $2t$. A subtraction of the same initial reading at every boundary cancels out of the differences.

The two counts before any consecutive vertical moves differ by one horizontal step $s=\pm 1$. Thus

$$|X+\alpha|+|X+s+\alpha|\ge |s|=1.$$

Pair the $n$ vertical moves. The bound $n/4$ follows for **every common offset**, even if chosen after the schedule is known. The final change is unchanged because the vertical program is balanced. [Lean triangle inequality](Live.lean#L229) This calculation does not cover independent recalibration at each step.

## The Response Duality Theorem

There is an operational way to measure the least possible interior variation. Keep the horizontal program fixed and let it move first. Allow the vertical program to reassign its $n/2$ positive and $n/2$ negative moves to the same $n$ turns. No change of gate strength or number of exchanges is needed.

$$\boxed{\min_{\alpha\in\mathbb R}\ \tfrac12\sum_j |X_j+\alpha|
=\max_{\substack{t_j=\pm1\\\sum_jt_j=0}} |\chi_{\rm ex}(s,t)|.}$$

On the left a common change in the initial reference is allowed. On the right the endpoint is read in the original calibration.

**Proof.** Since the signs balance, $\sum X_j t_j=\sum (X_j+\alpha)t_j$. Its absolute value is bounded by $\sum |X_j+\alpha|$ for every $\alpha$. Sort the counts, assign the upper half positive signs and the lower half negative signs. Choose $-\alpha$ between the middle two counts. Every summand is now its own absolute value. Ties can be split arbitrarily at the midpoint. This exhibits both optima at once. [Lean offset, upper bound and equality lemmas](Live.lean#L243) · [Exhaustive check through ten turns per side](duality.log)

The optimum can be found by sorting in $O(n\log n)$ comparisons. Here the $X_j$ are integers between $-n$ and $n$, so counting occurrences in that range and assigning ties in input order takes $O(n)$ integer operations. These choices assume access to the horizontal history or its equivalent.

## The Sign Transfer Theorem

There is also an online rule requiring no sorting or forecast. If the vertical program receives the direction of each horizontal move and **copies** it, then $t_j=s_j$. This automatically balances the vertical list. Since $X_j=X_{j-1}+s_j$,

$$2X_j s_j=X_j^2-X_{j-1}^2+1,\qquad
A=n/2,\qquad \boxed{\chi_{\rm ex}=-n/4}.$$

Reversing the received sign gives $+n/4$. These rules guarantee the lower bound in magnitude for every balanced horizontal list. They attain the optimum of the Response Duality Theorem for a toggling list. The sign relation is an extra wiring rule. Inferring the sign from the delivered port is a separate question.

For $TtTt$ at $q=17,p=3,h=1/3$, all three native programs use the same signed move counts, six internal exchanges per vertical move and two per horizontal move. Each has 33 distinct stage values. The words are unrolled realizations of the indicated rules.

| Vertical choice | Native word | $W$ | $\chi_{\rm ex}$ |
|---|---|---:|---:|
| Fixed $DDdd$ | [TDtDTdtd](unmarked_1.json) | 441/1024 | 0 |
| Copy the sign | [TDtdTDtd](same_1.json) | 63/32 | −1 |
| Reverse the sign | [TdtDTdtD](opposite_1.json) | −7/2 | +1 |

**Minimum repair directly by [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L7).** Fix the frame and $c\ne0$. The receiver sees only the delivered finite register $y$ and settings. Allow an unknown starting value and either direction. Both $T(y-c)$ and $t(y+c)$ deliver $y$. For example, at $p=3$ the two inputs $59/4$ and $77/4$ both deliver 17. The targets for copying the sign differ. For the two possible histories at each $y$, the reading with a tag is sufficient exactly when the tag distinguishes the two signs. Two tag values are necessary and sufficient. The sign itself attains the bound. [Lean criterion](Live.lean#L274) · [Native collision and decoder](sign.json)

A known schedule and phase can already encode that bit. With the preceding register retained, one can compare the actual output against a reconstruction of the positive move. The lower bound concerns a receiver missing both forms of information and required to copy the unknown sign. It is not a minimum communication cost for *all* ways of producing a nonzero response. The exchange axiom does not designate copying, reversing or ignoring the sign.


## The Phase Correlation Theorem

Here is an exact test for the strongest cancellation of the leading coefficient, across *every* relative starting phase. Write $s_j,t_j$ for the two cyclic balanced sign lists of length $n$ and $X_j$ for the prefix sum including $s_j$. Index modulo $n$ and let the horizontal program start. Define

$$ A_\ell=\sum_j X_j t_{j+\ell},\qquad C_\ell=\sum_j s_j t_{j+\ell}. $$

Shifting the index by one gives $A_\ell-A_{\ell+1}=C_\ell$ because $X_j-X_{j-1}=s_j$ even at the seam. Also $\sum_\ell A_\ell=0$ by balance. Hence

$$\boxed{\text{All relative phases have zero area}\quad\Longleftrightarrow\quad
\text{every cyclic correlation }C_\ell\text{ vanishes}.}$$

Changing which side starts is a cyclic rotation and a relative phase change. On a closed walk changing the horizontal origin adds a constant times the zero sum of the vertical signs. The criterion therefore covers both owners and all local phases. With a nonzero correlation, some phase gives positive area and some phase gives negative area. With a common sign list in the same phase, $A_0=n/2$ by summing $2X_j s_j=X_j^2-X_{j-1}^2+1$. The same arithmetic explains why synchronization of the order alone does not force synchronization of the signs.

A single prescribed order takes $O(n)$ integer updates. Checking every cyclic correlation directly takes $O(n^2)$ updates on integers of $O(\log(2+n))$ bits. This is an explicit-input result. It has no implication for P versus NP.

[Exact enumeration](phase.py) · [Counts](phase.log)

| Moves per side | Ordered sign-list pairs | First order | Higher order | Exact identity | Zero first order at every phase |
|---:|---:|---:|---:|---:|---:|
| 2 | 4 | 4 | 0 | 0 | 0 |
| 4 | 36 | 20 | 8 | 8 | 16 |
| 6 | 400 | 400 | 0 | 0 | 0 |
| 8 | 4,900 | 3,444 | 1,096 | 360 | 272 |

The first three outcome columns partition the pairs at a horizontal start. The last column applies an additional test over all phases.

## The Cube Theorem

![The three-bit reflected Gray cycle visits eight corners. The signed counts at heights zero through three are one, minus three, three, minus one.](Cube.png)

Can the response be postponed indefinitely without losing the register? Yes, across a family of finite programs. There is an exact size law when the horizontal program toggles $T,t,T,t,\ldots$ and the two programs take strict turns.

Let $n$ be the positive even number of moves on each side. Let $k$ be the first nonzero order of $P((1+h)^{-2})$ at $h=0$. Then

$$\boxed{1\le k\le \nu_2(n),\qquad n_{\min}(k)=2^k.}$$

Here $\nu_2(n)$ counts the factors of two in $n$. The order is always finite in this class. The exact identity example uses a different horizontal sign pattern.

**Necessity.** Every vertical move changes height parity. The horizontal signs also alternate. Multiply the Laurent polynomial by a monomial to make its exponents nonnegative, and choose the common sign so that the result is $Q(z)=\sum_i(-z)^{d_i}$, where $d_i=y_i-\min y$. This preserves the order of the zero at 1. Then $Q(1)=0$ by balance, while $Q(-1)=n$. The latter is a formal substitution, with no negative physical dilation required. If the order is $k$, repeated division by $1-z$ gives an integer polynomial $U$ with $Q=(1-z)^k U$. Therefore $n=2^k U(-1)$. Finally $1-(1+h)^{-2}=h(2+h)/(1+h)^2$ has a simple zero. [Lean count and divisibility given the factorization](Live.lean#L129)

**Attainment.** Traverse all binary strings of length $k$ in cyclic reflected Gray order, starting at zero. Construct the next dimension by listing the old order with a leading 0 and its reverse with a leading 1. Exactly one bit changes at each step, including the return to zero. Use the number of ones as height. Execute a horizontal move at each vertex, alternating signs from positive. Then execute $D$ for an upward edge and $d$ for a downward edge. Every height $j$ occurs $\binom{k}{j}$ times and has sign $(-1)^j$. Consequently

$$P(z)=\sum_{j=0}^k\binom{k}{j}(-z)^j=(1-z)^k,\qquad
W(p,h)=\frac{p^2}{4}\left(\frac{h(2+h)}{(1+h)^2}\right)^k.$$

[Lean size and signed sum for the recursive height list](Live.lean#L143) · [Native runs through dimension six](native.log) · [Interactive cube](Live.html)

Repeat a $2^k$-turn cycle $n/2^k$ times to attain any $k$ with $2^k\mid n$. Thus the divisibility test characterizes every attainable order in this class. The native runs realize orders one through six using 16 to 512 live gates with all stage values distinct in each run. The independent enumeration checked 66,196 balanced vertical lists up through 18 turns per side. The formula for all dimensions is a mathematical argument, independent of that enumeration.

For any fixed finite schedule a generic seed avoids inactive gates. Each prefix is bijective, and the next gate has at most two forbidden inputs, $a$ and $b$. Excluding their finitely many preimages suffices over the real or rational projective line. That proves single-gate indispensability for arbitrary $k$. The stronger absence of all interval shortcuts was checked on particular traces.

## What the results license

* **From the guarded axiom with a frame** one can construct the bijective relay and prove sensitivity to any different live port. A rule specifying which exchanges to run is still needed.
* **In a permitted harmonic realization** a single indispensable channel permits both signs, postponed response and exact closure. This falsifies a universal inference from that axiom and the single-register requirement to the three particular precedences or to nonzero final $\chi_{\rm ex}$.
* **With calibrated unit controls and strict alternation** the absolute changes have a positive lower bound. Turning this into a persistent source would require an observable of the network that retains the changes through recombination. Identifying such an observable with metric dynamics would be another step. No stress tensor, spacetime connection, energy cost or gravitational field equation is supplied by these calculations.

## Verification and scope

Run **bash verify.sh** from this folder. [Verification report](verify.log) · [Lean axiom reports](kernel.log) · [Exact receipts](receipts.json) · [Orbit receipt](orbit_receipts.json) · [Sign tests](extra_receipts.json) · [Independent intervention results](audit.log)

* Lean 4.36.0 with one job and warnings as errors checks 27 new results and the imported recovery theorem's axiom report. The general model reduction, circuit constructions, switch count, phase argument, extension to smooth starting references and the link from binary strings to the height recurrence are written proofs. The checked lemmas are the statements in [Live.lean](Live.lean).
* The native executable is pinned by byte length and SHA-256 in [core_io.py](core_io.py). Every packet runs with its expected digest. The 50 packets include 43 distinct hashes because some Gray programs share identical initial packets. The audit compares duplicates in full.
* Within each packet the prior native output is directly referenced in the next gate's anchor. Large runs carry the exact port between packets at the 64-step limit. The independent local suite reconstructed 2,265 projective evaluations including setup, verified all 1,808 live gates in both directions, and checked 34 decoder pairs. All 1,808 single bypasses changed the final reading. Of 5,280 interval bypasses over ten main runs, the sole unchanged endpoint came from skipping the entire identity orbit.
* [The viewer test](view.cjs) runs the offline JavaScript with simulated control elements over 1,338 settings, compares the generated HTML and both vector figures, and checks gate readouts. The default SVGs were also rendered and inspected at preview size.

