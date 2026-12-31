# The joint law and reader as an actual reversible register

[Codec](pair.py) · [Live compiler](compile.py) · [Ledger](ledger.json) · [Independent stream proof](audit.py) · [All-rank arithmetic](Width.lean) · [Moving chart](Chart.lean) · [Native cases](native.json) · [Optional physical reader](loop.json)

**The 19-bit bound at rank six is attainable with one common scheduled turn program.** The five- or fourteen-bit law address from earlier work need not be used as a separate component. Sharing one rare case between a mandatory nonzero law row and the chart saves the bit that independent fixed-length coding loses. No table indexed by law or chart occurs in the service.

## 1 · The contract

Let $n=2t\ge4$, $N=\binom n2$. The admitted pairs are all nondegenerate binary alternating $B$ on the disclosed coordinates and all positive-sign quadratic refinements $Q$ of $B$ with $Q(0)=0$. A role bit means $Q(x)$, with zero fresh on nonzero points. It does not assert that any particular encounter took place. Each input coordinate is a separately represented rail bit. The stored address must support every actor $a$ and target $x$, with two independent answer destinations $b,r$. One call sends

$$
(c(B,Q),a,x,b,r,0)
\longmapsto
(c(B,Q\circ T_a),a,T_a x,b+B(a,x),r+Q(x),0).
$$

Here $T_a x=x+B(a,x)a$. This is a total turn, including $a=0$. The answer destinations are XOR targets. A caller asking for fresh replies supplies two zeroes and takes away both bits. Actor and target are real input slots. Only the joint code survives from call to call on the device's side. The caller can instead supply the returned values to the same schedule for a literal undo. No paid copies are assumed in place.

This service is conditional on access to a prepared code. A separate installation transforms $(0,\operatorname{raw}(B,Q),0)$ into $(c(B,Q),0,0)$, reversibly, by computing the code and clearing the initial packet with the decoder. The raw input has $N$ comparison coefficients ordered by lexicographic pairs $i<j$, low bit first, followed by the $n$ individual values $Q(e_i)$. The installer presumes these values have actually been obtained. Generating a law from uninspected model entries or asserting free delivery of a chart would change the experiment.

A fixed ordered contact net, actual slots, prepared work and execution of the net are premises. In this section there is no data-dependent routing command. The next actor position is always a predetermined wire, with potentially varying physical value. The installer and service can be unrolled as two fixed paths of calls. Invoking them at the right occasion is an extra physical obligation.

## 2 · A compositional code

**Factor the law.** Split off a pair from a remaining dimension $d$. Take the first axis $p$ and store the nonzero row $s=B(p,-)$ on the other $d-1$ axes in their current order. Choose its first set bit as partner $c$. Swap that axis with position two. Write $s_i=B(p,w_i)$ and $t_i=B(c,w_i)$ for the remaining axes in their swapped order. Store the $d-2$ unrestricted bits $t_i$. Use

$$
w'_i=w_i+s_i c+t_i p.
$$

This basis change is a shear after a permutation. It makes $p,c$ orthogonal to the new tail, since $B(p,c)=1$. Nonsingularity descends to that tail, and the new comparison and role coefficients are
$$
 B(w'_i,w'_j)=B(w_i,w_j)+s_i t_j+t_i s_j,\qquad
 Q(w'_i)=Q(w_i)+s_i Q(c)+t_i Q(p)+s_i t_i .
$$
The same corrections recover the original tail. Undo the permutation from $s$. For $d=2$ the remaining comparison is already forced. Store no law bits there. Thus every choice of nonzero rows and twist bits corresponds to one law, and all choices occur. The number of law bits used is $N-1$. The last five of these are the three-bit nonzero row $S$ at $d=4$ followed by its two twist bits.

The changes of basis above are arithmetic on bits in [the program](pair.py). The service never changes the physical names of the specimen. Given an input vector whose reordered coefficients are $(a,b,z)$, its coefficients in the split frame are $(a+t\cdot z,b+s_{\rm tail}\cdot z,z)$. Recursing on $z$ makes every transformed vector available in paired coordinates, with all swaps and products lowered to actual turns.

**Factor the reader.** In normalized pairs write $u_i=Q(p_i)$, $v_i=Q(c_i)$. The signed Gauss sum over one pair is
$$
 \sum_{j,k=0,1}(-1)^{jk+u_i j+v_i k}=2(-1)^{u_i v_i}.
$$
Taking the product shows that plus sign means exactly $u\cdot v=0$. There are $4^t$ choices before the sign check. For $u\ne0$ one bit of $v$ is determined, while $u=0$ permits all $v$. Thus the number of readers per law is $K_t=(4^t+2^t)/2$.

For $t=2$ retain all four role bits after the law field, in paired order. For **every $t\ge3$** use this rule.

1. If $u\ne0$, exchange the first bit of $v$ with the position of the first set bit of $u$. Use the same permutation on a temporary view of $u$. The first bit of the exchanged $v$ is determined by the dot product of the tails. Store the original $u$ and the exchanged $v$ tail.
2. If $u=0$ and $v_0=0$, store $u$ and the unaltered tail of $v$.
3. If $u=0$ and $v_0=1$, put the original $S$ into the first three places of the $u$ field, with further places zero. Store the same tail. Clear the $S$ field in the law. This zero is otherwise impossible.

The decoder first detects the zero $S$ field, which restores both the original law row and the omitted bit without any extra selector. In the other cases it computes the omitted bit as the tail dot product, zero when $u=0$. Then it reverses the exchange. These rules implement the retraction in [Chart.spill](Chart.lean). The concrete six-dimensional exchange and full reserved-field round trip are verified in [Concrete.codec](Concrete.lean). The encoded width is $N-1+t+(t-1)=N+n-2$. At rank six exactly 55,552 of the 499,968 admitted codes use the exceptional case. A decoder treating that field as an ordinary law row would fail on all of them.

**Sharpness.** Two possible pairs disagree on some role value or some comparison. A single call on a separating input with the same prepared flags would then require different answers. The decoder must distinguish all pairs. This applies also to a history-dependent encoding with several representatives for a pair, since no permissible representative can be shared by distinct pairs. With $L_0=1$ the law count above gives
$$
 L_{t+1}=L_t(2\cdot4^t-1)4^t.
$$
In particular $L_t/2^N=\prod_{i=1}^t(1-2^{1-2i})>1/4$, since the first factor is $1/2$ and the sum of subsequent deficits is at most $1/6$. Also $K_t>2^{n-1}$. Thus $L_tK_t>2^{N+n-3}$. The injection proves the matching upper bound. At rank four $28\cdot10=280$ needs nine bits. At rank six $13,888\cdot36=499,968$ needs nineteen. [Width.sharp](Width.lean) independently proves both arithmetic inequalities from the recurrence for arbitrary $t\ge3$, including a stronger upper factor of $63/64$ relative to the claimed capacity. The count of actual forms and sign choices follows from the written bijections.

## 3 · Updating without a law table

Let $A,X$ be the paired-frame coordinates of $a,x$, let $J$ exchange adjacent bits, and let $q=(u_0,v_0,u_1,v_1,\ldots)$. In these coordinates
$$
 b_*= (JA)\cdot X,\quad
 Q(Z)=q\cdot Z+\sum_i Z_{2i} Z_{2i+1},\quad
 q'=q+(1+Q(A))\,JA .
$$
For each possible payload, $Q(T_a x)=Q(x)+(1+Q(a))B(a,x)$ by polarization. Since $T_a$ is bijective, the unique chart that preserves every transported value is $Q\circ T_a$. This proves the update above. Precomposition preserves its sign by a change of variables. The law stays fixed, although the exceptional field of its encoding can change. Both $B(a,x)$ and $Q(x)$ are invariant under the simultaneous update. [Chart.covariance, onlyReader and undoReader](Chart.lean) prove these claims for abstract operations under the displayed laws.

The service computes a bitwise difference vector on the changeable code positions, target and two answer slots. Compute that vector into clean work by a reversible Boolean circuit, XOR it into the actual slots, then recompute at the new values to clear the work. The second difference is identical since this service is involutive. At no point is a previously prepared copy of the input required. The arithmetic uses a common straight-line circuit independent of chart, law, actor, payload or answer bits.

The [compiler](compile.py) realizes XOR, product and negation on blanks with [Report 29](../../REPORT-29.md)'s initialized schedules. All local words use only live actor rails and fixed actors $3,5,8$. A bit is profile 1 or 2, where 2 is obtained by applying 3 to 1. The formal Boolean operations are compile-time descriptions. Each elementary runtime operation is one turn with a named or live actor. The peak of three simultaneous values at one fixed recipient is sharp for the service. Holding the law, reader and initialized work fixed, take the rectangle $(0,a)\times(0,x)$ with $B(a,x)=1$. The four initial binary rows sum to zero and their four comparison statuses sum to one. A two-value execution would preserve the zero sum by the partial-injection argument of Report 29. All assignment macros and their literal reverses meet three on their specified supports. This statement concerns binary initialized service slots and a fixed wiring order. It does not bound the acquisition buses.

| Operation | Rank | Exposed slots | Work slots | Issued turns | Flat address bits | Adjacent routing turns |
|---|---:|---:|---:|---:|---:|---:|
| Install and clear raw packet | 4 | 19 | 63 | 3,168 | 44,352 | 465,588 |
| Serve and move chart | 4 | 19 | 90 | 4,676 | 65,464 | 1,131,116 |
| Install and clear raw packet | 6 | 40 | 290 | 14,892 | 268,056 | 7,007,892 |
| Serve and move chart | 6 | 33 | 259 | 13,652 | 245,736 | 6,640,244 |

The exposed interface for installation includes both the incoming packet and blank code. For a service it includes the actor, payload and two answer slots. All work is zero again after either schedule. Fixed controller profiles are extra. A unit controller bank needs the four names $1,3,5,8$, with one setup turn for 2. Each separately supplied prepared rail is counted as one slot. Where initially copying input bits into blanks is required, charge seven turns per bit or fourteen per bit for a move. The flat stream charges two $\lceil\log_2(S+3)\rceil$-bit addresses on each of its letters at $S$ slots. If indexed, its position including halt takes 12 and 13 bits for the two rank-four rows and 14 bits for each rank-six row. A statically wired version has fixed connections in place of address lookups and requires the contacts to occur in order. Neither version derives its own event of execution.

The last column is a separate routing construction. Keep local copies of the three fixed actors per site. For each macro move its live controlling slots next to the recipient by adjacent swaps. When the two controls start on the same side, shift the recipient between them as part of this permutation. For controls at $i<j$ and target $k$ the required swap count before reversal is $\max(i,j,k)-\min(i,j,k)-2+\mathbf1_{k<i\ {\rm or}\ k>j}$. Restore the permutation on exit. A swap costs three 14-turn controlled additions on binary rails. Each local copy of the constants is an installed resource. Detailed costs, including fixed and live turn counts and numbers of swaps, are in the [ledger](ledger.json). These are construction costs. Optimality is proved for the persistent binary width and peak alphabet in the stated model.

## 4 · Exact physical reference versus its operational chart

The optional [lifted service](lift.py) covers a stronger output contract. Use the split frame already computed from the actual acquired law. It determines a **convention** $Q_0$ with zero paired-axis labels. In that frame the roles are $Q_d(X)=Q_0(X)+B(d,X)$ where $d=Jq$. A concrete reader as in [Origin 31](../peer/Origin31.md) is $\rho=f+d+\tau e$, with $B(e,f)=1$ on a new plane. On a turn with the lifted actor $\hat A=A+(1+Q_0(A))e$, its update includes
$$
 \tau'=\tau+(1+Q_d(A))(1+Q_0(A)).
$$
Thus the original answer contract can forget $\tau$. If the user may compare the concrete reader with $f$, that extra bit must survive. Under independent possible initial $\tau$, or whenever both values are reachable at the same chart, all $2L_tK_t$ answers are distinguishable. This sharpens the minimum from 9 to 10, or from 19 to 20. The accounting grants the calibrated plane and coordinate convention only for the specified representation. It supplies no arbitrary second physical reader or free initial role state.

Both values are reachable even starting from a known physical representative. For $t\ge2$, select independent mutually silent zero-class vectors $a,b$ in a common totally singular plane for $Q$. Such a plane exists in a plus space. Explicitly, from the normalized $Q_0$ one has $Q=Q_0\circ T_d$ because $Q_0(d)=0$. Transport the first axes from different pairs by $T_d$. Now use $a,b,a+b$ in that order. They remain fresh to the moving reader whenever selected, since every comparison among them vanishes. Their shifts of $d$ sum to zero. The net change of $\tau$ is $1+B(a,b)=1$. The all-zero payload can be held fixed. The concrete-reference result also applies if the zero payload is excluded, provided the same final payload can occur in both runs. Inputs can be chosen by undoing the known payload word.

[Loop.obl](Loop.obl) tests this loss at rank four on the standard law, zero initial chart labels, code 1 and actors $1,4,5$. Its only changed bit at exit is the concrete reader bit. It takes 14,382 service turns on 121 slots plus one setup turn and preserves the three four-bit command banks. [Lifted schedules](lift.json) take 4,794 and 13,770 turns per service at ranks four and six, with 113 and 296 slots. The extra phase is a true input and output, supplied in the last exposed slot after the answer destinations. This simulates the observable physical representative. It makes no attempt to interface with a separately existing unknown reader without acquiring its state.

## 5 · Replay and proof boundary

From this directory run `bash verify.sh` with `B` pointing to the historical Rust evaluator and Lean 4.36 on the path. To expand a moving chart example, run

```bash
python3 -B machine.py 3 serve /tmp/Enter.obl
"$B" run /tmp/Enter.obl
python3 -B machine.py 5 install /tmp/Install.obl
"$B" run /tmp/Install.obl
```

[Dense-law trials](machine.py) cover every nonzero off-diagonal comparison being one, which exercises the shear terms. In the first export $q_{\rm raw}=3$, actor 9 and target 1 change code 196607 to 258559, entering the reserved field with $q'_{\rm raw}=10$. The same actor on target 2 is silent on the payload and still changes the chart. The second export installs the exceptional chart and clears its entire raw input. [Records](native.json) give values, source digests and the full hit and silence split for live and fixed actors in twelve native tests. Four programs and the independent loop receive all 25 single-judgment reversals. The experimental harness additionally reads complete output signatures and compares with expected values. Its checks are separate from the computed XOR flags.

[The independent checker](audit.py) imports no encoder, compiler or law model. It reconstructs the promised population by excluding all nonzero radical vectors and counting the role-function weight directly on all raw inputs. It enumerates all literal word actions and reverses on their valid supports, then applies the [serialized programs](streams.json) as squarefree Boolean polynomials in the unknown target and status bits. Coefficients are truth tables on **every** admitted pair. Each actor choice is checked separately. Products intersect coefficient masks and take unions of variable sets, and sums combine masks by XOR. Every fresh destination must be zero. Every reversed assignment must already hold its exact answer. This verifies restoration and the service formula on 286,720 rank-four and 8,191,475,712 rank-six inputs. The optional lifted service doubles both counts, including both values of the retained extra bit. At ranks eight and ten the generator also emits resource ledgers, without exhaustive replay.

Lean proves the all-rank width inequalities from the count recurrence, the generic escape retraction given a dependent bit and a three-place embedding, local elimination identities, moving-reader necessity, covariance and reversal. The derivation of the recurrence, full recursive coordinate transformation and compiler composition are written proofs. The actual emitted programs are checked by exact computation as described. No formal verification of the Rust evaluator or physical substrate is claimed.
