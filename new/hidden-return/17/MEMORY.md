# B · Buying back a lost bit

## B1 · Turn calculation on the specified cube

Use the [elementary action](https://github.com/WILLxORxBILLY/obelisk-everything/blob/2e806f80c737fadbe5e996ffe7695914e4a476c0/new/elementary-action/Action.md) on eight binary coordinates. $B$ is cube adjacency, edges joining indices that differ in one bit. A decimal integer is a bit mask. A turn is $T_v y=y+B(v,y)v$. Alternation makes it involutive, direct expansion shows it preserves $B$, and therefore
$$
 T_vT_xT_v y=y+B(T_v x,y)T_v x.
$$
This identity uses the same $v$ twice on a continuing signal.

**Lemma 17.5.** Take the first face $E=(1,2,4,8)$ or $U=(14,13,11,7)$ and mask $s$. On each selected line launch $16p$ and use the three turns with $x=240$. XOR output differences and compare with $16q$. This returns exactly the [Integration aperture](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d8aaf704864c4ce84c0383cfea60c90ef7efc54f/new/integration/report-17/04-aperture.md)
$$
 f(p,q)=\sum_{i\in s} B(v_i,16p) B(v_i,16q).
$$
Indeed $B(v_i,240)=1$ since each first actor has odd weight. $B(240,16p)=0$ by even within-face degree, so each difference is $B(v_i,16p)(240+v_i)$. The final comparison removes the common pin term. [turns.py](turns.py) checks all 8192 cases including degenerate masks. Keeping the actual lane signals permits reversal by the same three turns. An XOR sum alone is insufficient to route the individual inverses.

<!-- page -->

## B2 · What is installed

For a full eight-lane binary module append actors $16,32,64,128$ to either first face. Use $y=32,x=16$ and compare the XOR of the eight differences against $64$. In lane order the differences are

$$
\begin{array}{c|rrrrrrrr|r}
 &1&2&3&4&5&6&7&8&\text{XOR}\\ \hline
 E&17&16&16&16&16&48&80&16&97\\
 U&16&29&0&0&16&48&80&16&109
\end{array}
$$

[All intermediate signals](data/signals.json) and the atlas expose both paths. The final scalar is zero on E and one on U. This produces independent bits **if** the corresponding banks can be prepared independently. It requires eight copies of the specified classical launch, 24 lane turns out, 24 back, a comparison and actual accumulation and delivery. On the masked version use three turns per selected line each way. For example a clean reversible evaluator can XOR differences into workspace, use a nondestructive controlled update on the receiver, undo the XOR and reverse the lanes. Count workspace, routing and command access separately. If such control is unavailable the evaluator is only a circuit specification.

These experiments charge information **persistent across calls** in the next theorem. They require honest calls with progress, unchanged residents and no cached answers in the issuer. A paid reread is another evaluation. Capturing a signal, copying a scalar into an external recipient, clearing a work wire and reversing the issued act require their own transfers. The proof supplies no independent physical right to do these.

[Integration 18](https://github.com/WILLxORxBILLY/obelisk-everything/blob/a6455541/new/integration/report-18/01-binding.md) uses a fixed last actor per line, a full first basis and the actual common signal for calibration and use. Its test of return profiles is stronger than just checking the one scalar above. A masked face need not be a full basis. An equal-profile copy also need not be the original actor.

<!-- page -->

## B3 · The actual one-cut witness

![The recovered tag and the lost operand](atlas/02.png)

[Integration 17.9](https://github.com/WILLxORxBILLY/obelisk-everything/blob/d8aaf704864c4ce84c0383cfea60c90ef7efc54f/new/integration/report-17/06-joint.md) prices a different whole experiment. There are two protected receipt names, 28 possible frame-mask pairs per name, five adaptive calls, flagged losses with arbitrary later junk, and an independent payload of size $b$. Its optimum is $112b$, rising to $113b$ if the receipt must remain sharp at the critical cut. We replayed both [gate tables](source/joint.json), widths $1,2,4,7,14,28,56$, hit coverage, successful paths and separation of all first-loss suffixes. The general lower bound belongs to Integration.

At the shared node after two replies, put $X=f(15,1)$ from W and $Y=f(15,4)$ from V. Each ordered pair occurs twice. The owed receipt satisfies
$$
                   Z=f(15,5)=X\oplus Y.
$$
Thus on this cohort one fused query recovers the tag. W alone and V alone both fail. W then V works, and the last bit of the peer suffix further identifies the row. The tag is a function of the exterior **conditional on reaching this node**. Globally the same table occurs with both tags.

<!-- page -->

## B4 · When reacquisition means the original event

In this local service require W and V individually in order, then the tag and chronological return of those two calls. Starting at the shared node, use points
$$
      o,\quad w_0,w_1,\quad z_0,z_1.
$$
Reply $a$ sends $o\mapsto w_a$, $w_j\mapsto z_{j\oplus a}$. These partial injections extend to permutations. At $z$ the original W is lost. Pay for V again, undo its gate to $w$, then undo W from that point. The return must be allowed to use the fresh bit directly in the inverse act. With no reread four terminal points are needed, giving seven in total. If W and V are no longer obligations, one Z call and three points suffice. This prices a new local contract, with no additive claim about the 112-point device.

**Failure test.** Launch E8, read W as zero and switch to U11 for V. The reply one yields a false tag one, identical to a faithful U11 trajectory. Even the V reread can agree and the receiver return to blank. If the switch is allowed only *after* the forward calls, the two honest histories 00 and 11 can reach the same $z_0$ with identical replacement tables, defeating all later recovery of the first bit.

For this five-point policy the weakest second-stage evidence is any available delivered bit separating the attained V alternatives inside **each** parity cell. Necessity follows because the last two inverse instructions differ. Sufficiency follows by decoding V using the cell and that bit. One need not identify the other six rows. For several partial questions use A2. For genuine provenance put true source and completion in the obligation monitor. A correct proxy value can meet recovery and still fail actual return.

<!-- page -->

## B5 · A sharp trade between receiver and return access

**Theorem 17.6.** Acquire $k\ge1$ specified binary answers in order. All words are possible. Demand their parity at autonomous first stop after $k$. Require exact reverse chronological instruction and application of each inverse, back to blank. During reverse allow at most $r$ fresh classical binary replies from a stable exterior with at most $2^s$ distinguishable return tables. No other backward side information is available. The menu may be designed, and may expose individual original coordinates. Let $m=\min(r,s,k-1)$. Then the least persistent internal size is
$$
        \boxed{D_C=D_Q=b(2^{k-m+1}+2m-1)} .
$$

Here $b$ counts independent classical payload values or a quantum payload dimension with arbitrary reference. The receiver is closed, using common reply permutations or unitaries. Forward control, stop and parity are sharp deterministic functions of current state, independent of payload. Reading them leaves the state intact. Each selected bit and inverse must be correct. A supplied reversal signal switches direction, with no count, command or branch label. No discarded forward history, timing oracle or persistent extra work register is allowed. Reverse calls are classical, with a clean controlled inverse available. Access to a superposed query is outside this result.

The forward source must still realize $2^k$ alternatives. The parameter $s$ counts the part exposed on return, including any answer-producing side state. Restricting access to some original cells is sufficient. They need never be copied. Exposing all $k$ in an immutable bank costs that whole bank if physical capacity is being charged. The theorem also applies if only a side register survives, provided its actual preparation and any disposal are accounted for separately. It confers no right to erase the other cells.

<!-- page -->

## B6 · Lower bound without a public clock

Let $d_t$ be the dimension spanned by all internal supports after $t$ replies. In a point model use the number of occupied addresses. Distinct ages are disjoint or orthogonal. Append the same replies until the older age first stops. Every extension used here is possible. The younger must still continue. Sharp decisions separate their supports, and the common gates preserve inner products. Thus dimensions add.

One needs $d_0\ge b$. For $t>0$, two prefixes of different parity followed by the same suffix force opposite answers. Each transports $b$ distinguishable payload basis states. Require payload recovery independently at the forward verdict, or use the same exterior and reverse service on each fixed word. Thus $d_t\ge2b$.

Now choose uniformly from the $2^t b$ prefix and payload basis pairs and append one fixed suffix. Use return to recover the whole prefix and payload basis value. This is a discrimination test, not a history supply to the controller. Simulate the side port by fair guesses at each fresh answer. The true branch is followed with probability at least $2^{-r}$. Alternatively guess the entire side table, succeeding with probability at least $2^{-s}$. Complete behavior arbitrarily on off-contract paths, cutting off at the true finite depth. For a fixed suffix the resulting randomized test has no information besides the internal state. On dimension $d_t$ the average probability of identifying $N$ equiprobable alternatives is at most $d_t/N$, since $\operatorname{Tr}(M_i\rho_i)\le\operatorname{Tr} M_i$ on that span and the effects sum to identity. Therefore
$$
 d_t\ge b\max(2,2^{t-m})\quad(t\ge1).
$$
For the cap $k-1$ use the first bound directly. Summing yields 17.6. If a controller uses unbounded but almost surely terminating internal measurement loops, truncate at increasing times and take limits in the same inequality.

<!-- page -->

## B7 · Matching circuit and joint prices

![Cost of exposing stable side answers](atlas/03.png)

Retain running parity through site $m+1$. Then append every further reply. At age $t>0$ exactly $2^{\max(1,t-m)}$ codes occur. For fixed input bit the map from each layer is injective. Images from different layers have different ages. Close chains separately for each bit. Tensor the resulting permutations with payload identity. The verdict is the parity of the code. On return pop trailing bits, reread sites $m+1$ down to 2 individually, and recover the first bit locally. This also works if interrupted at a prefix. [Explicit permutations](data/service.json) include all trajectories through six calls.

At the optimum exactly $2^m$ return classes and $m$ worst-case reads are necessary for that saving, by the last-layer discrimination bound and equality of the sum. For the binary slot model, choosing smaller $m$ traces the Pareto boundary. Multiply internal size by exposed classes to obtain $b[2^{k+1}+(2m-1)2^m]$, strictly increasing. With an immutable full source the physical product is instead $2^kD_C$, decreasing until saturation. For priced reads and storage minimize the declared cost over these $k$ options. These are capacities, distinct from the count of reachable pairs.

<!-- page -->

## B8 · Which sign disappears?

Use the actual uniform word population for this calculation only. For a full-support distribution let $P$ condition on the current point and $T$ multiply by a required sign. $T=T^*=T^{-1}$, so
$$
 L=(I-P)TP,\qquad D=L^*L=P-(PTP)^2 .
$$
On a normalized cell indicator $D$ has eigenvalue $4w(1-w)$ for conditional plus mass $w$. For two signs the corresponding cross term on that indicator is the conditional covariance, by polarization of $L^*L$. This is a squared prediction loss on a specified law. It says nothing about availability of a call.

**Proposition 17.7.** On the uniform prefix at age $t>0$ of B7, a Walsh sign has zero defect exactly when its mask belongs to the span of the all-ones mask on the first $\min(t,m+1)$ bits together with the trailing singletons. All other masks give $D=P$.

Indeed the code is a linear map. Its cells are translates of its kernel. A character in the row span is constant there. Every other character changes sign under a kernel translation, so has mean zero on every cell. Thus $2^t-d_t/b$ prefix masks are completely unresolved at this optimum. On full words there are $2^k-d_t/b$ such masks. In particular the requested full parity has unit loss until the last step, then zero. The first individual bit can have the reverse change when parity replaces it. The [matrix audit](service.py) constructs the projections explicitly through $k=4$.

At a lost cell issue question $q$ and refine by its delivered answer. For a target sign the decrease in mean defect is the variance within the old cell of the new conditional mean. This follows by expanding the conditional squared error. It can vanish on each first query separately while the second finishes recovery, as W and V show. A profile of individual losses therefore cannot replace the joint tree test.
