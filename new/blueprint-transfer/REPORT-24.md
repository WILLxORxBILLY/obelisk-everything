# Blueprint 24 · One occupied transfer, both directions

The decisive test comes on the fifth call. In layout E, run `ABCDEDABC`. Slot 2 meets slot 7. Their comparison is zero. The signed target stays at 228, the reference stays at 164, and the controller changes **1 → 3**. If that meeting is skipped, the state still reads 1 and the next D cannot commit. Undo at 3 names E by itself and returns to 1.

The executable guarantee is relative to **exclusive custody of the installed Rust slots**. The unchanged language computes each transfer and recovers the previous actor. Four substituted native calculations reproduce the complete genuine value map. Consequently physical provenance outside the entrusted boundary cannot follow from agreement of the returned packet. That distinction is a testable part of this construction.

![The actual stationary transfer](visual/transfer.svg)

## 1 · What runs

The [handoff](pins/NEXT-COMPOSABLE-EXECUTION-20270101.md) assigns the Blueprint execution lane. Start from [23](https://github.com/WILLxORxBILLY/obelisk-everything/tree/8683c63e0ae265443306abbe5ea9a2784b8cd677/new/blueprint-eight). [Entropy 40](pins/Cut.md) supplies the continuation automaton. The [unlabelled index](pins/UNLABELLED-ROLLBACK-20270101.md) supplies its lift. [Origin 72](pins/REPORT-72.md) and [73](pins/REPORT-73.md) specify the association to be secured. [Pusey's fork proof](pins/fork/README.md) specifies the observation. [Pins](pins.tsv) give exact revisions, paths and hashes.

Three executions check different things.

1. In [the occupied service](runtime/service.rs), a forward request contains the proposed letter. `pop()` takes zero arguments. Both use the same consumed mutable loan. The current grade and stored code identify the node. A denied offer makes no commit. For a legal offer, the service takes the named actor, X and W directly from the same live bank.
2. During the loan, [the adapter](runtime/native.rs) binds ten current grade and signed-word values and the projected code to a fixed push or pop program. Only push receives a letter. The archived interpreter executes the program. A successful proof and agreement on all 13 returned integers are required. The returned actor, hit and destination index drive the write. Rust updates Graph, signed target and code before returning any event. This is a synchronous software transaction. The temporary file contains a value snapshot. The interpreter has no physical port handle.
3. The [complete native program](native/EABCDEDABC_011.obl) separately starts from eight named ports, builds the operands, runs nine forward transfers, samples, suffers two test flips, diagnoses, repairs, runs nine inverse transfers and verifies closure. It carries forward actual computed values. The reverse body uses no earlier actor list. The Rust run loops until the root. The native whole program unrolls nine pops for this fixed test and [the standalone pop](native/PopE.obl) works at arbitrary legal nonroot depth.

The correspondence test compares every event in both implementations, including the four signs in each event. Only the occupied service has authority to bind the operands. Setup, sampling, repair and teardown execute in Rust and in the standalone language run. Only the 18 gate transfers invoke the interpreter inside the Rust commit.

## 2 · Commission from the original eight

Let $B$ have binary row masks $(22,41,73,134,97,146,148,104)$. The commissioned data include a bank choice, slot order and initial orientations. There is no role born from a ninth input.

| Layout | Initial ordered grades | Five held turns, actor → destination | Installed grades before W |
|---|---|---|---|
| E | 1 2 4 8 16 32 64 128 | 8→5, 0→1, 5→1, 1→2, 2→6 | 1 96 100 8 16 99 36 128 67 |
| U | 14 13 11 7 16 32 64 128 | 8→5, 5→3, 3→6, 0→1, 5→1 | 14 96 11 100 16 99 36 128 67 |

In either layout roles 0 and 1 compare positively. Retain both and attach their ordered product at 8, grade 3. Since $B(3,64)=0$, `produce` at that second pair gives zero and a turn leaves 3 fixed. Use `other` to compute $3\oplus64=67$ and ordered multiplication for its signed lift. **Writing that result into the same occupied 8 is an explicit host capability.** The inverse divides on the right by the same 64. Each subsequent turn passes a positive comparison. Actor grades A through E are $(36,96,67,99,100)$ at addresses $(6,1,8,5,2)$ or $(6,1,8,5,3)$. X occupies 7. A second positive birth holds $W=X_0 A$ at address 9 with grade 164. X and A remain available.

The signed chart uses the ordered pairs $(6,33),(9,18),(105,106),(151,255)$. For each pair $(a,b)$ the coordinates are $(B(g,b),B(g,a))$. On the supplied real section a word has coordinates and sign bit $(x,z,s)$. Right multiplication and inversion give

$$
(x,z,s)(v,w,t)=(x+v,z+w,s+t+z\cdot v),\qquad
(x,z,s)^{-1}=(x,z,s+z\cdot x).
$$

These are signed-word rules with an installed chart. Comparison alone does not fix a sign convention. For every live grade replacement the service checks the current Gram bit against the profile pairing. A hit adds the actor's incidence to the target's row and column, undo does the same binary operation. The ordered word uses the **inverse** factor on undo. Birth adds a dependent row and column. Closure requires the current ordered parents and child. The original rank remains eight.

![Opening and whole-bank return](visual/bank.svg)

## 3 · Two different continuation questions

The broad language has two hits apiece by A through D, with a required negative E attempt after the first four hits. Every hit must compare positively at its own time. E is a committed miss. Restricting the first four to distinct actors gives the 16-word sublanguage. Enumerate recursively from 128, extending a hit only when the quota and guard permit it, requiring E at the midpoint and checking return. This exhausts all 44 completed words. The lift gives 28 positive and 16 negative returns. Sorting the eight factors pairs equal actors. Here the four different actors anticommute in pairs and their four square signs sum to zero, so inversion parity $p$ of the paid word gives the sign change. Each supplied actor orientation occurs twice.

For a prefix $h$ let $g(h)$ be its current grade and $R_h$ the partial map sending each legal remaining suffix to its final sign change. A difference of domains is detected by asking for the distinguishing continuation. A difference of outputs on a common suffix is detected by completing it. Equality is preserved by taking derivatives. Thus the exact forward state is $(g,R_h)$ for this view. [The unchanged monitor](pins/Monitor.obl) is replayed and its 425 state-letter results checked against the same specialization, including illegal offers. Its accepted transitions are injective **per supplied letter**. That alone does not give an unlabelled inverse.

| Depth | 0 | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | Total |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Residual states | 1 | 2 | 6 | 10 | 18 | 18 | 14 | 10 | 4 | 2 | 85 |
| Actual prefixes | 1 | 2 | 6 | 10 | 24 | 24 | 32 | 44 | 44 | 44 | 231 |

There are **116 accepted residual edges**, including 18 E edges. The lifted tree has 230 edges, including 24 E edges. A reverse service which must emit the actual preceding labels through the root separates every two different prefixes by some pop or by the stopping point. No external phase, previous label, observed version, root copy or output tape enters this argument.

### The index used on every transfer

Give the root weight one. For state $v$ let $n_v$ count prefixes reaching it. In letter order assign the incoming edge $e:u\to v$ the half-open interval

$$I_e=[o_e,o_e+n_u),\qquad o_e=\sum_{f<e}n_{\mathrm{src}(f)}.$$

Every nonempty prefix has exactly one last edge. The intervals partition $[0,n_v)$. Push sends $j$ to $o_e+j$. Pop identifies the unique interval, emits the letter and subtracts $o_e$. Pack a second consecutive partition over all states having grade $g$, with base $b_v$ for each state. Only $c=b_v+j$ needs storage beyond the grade. This is a bijection by induction, including the zero-hit edges. [Lean](lean/Rollback.lean) proves both directions and the cardinality converse. [Occupied](lean/Occupied.lean) lifts the argument to the signed edge using $B(a,x+B(a,x)a)=B(a,x)$.

At the negative endpoint in the opening example, grade 128 and code 42 locate state 23, internal rank 10. This is in C's interval $[8,16)$. Pop therefore reads address 8, undoes C and returns grade 195, code 23. The same computation recovers E when it reaches the stationary edge.

![The attained incoming intervals](visual/index.svg)

| Visible grade | 128 | 132 | 135 | 160 | 163 | 164 | 195 | 196 | 199 | 228 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Forward states | 15 | 4 | 4 | 9 | 9 | 11 | 11 | 9 | 9 | 4 |
| Distinct prefixes | 59 | 8 | 8 | 19 | 19 | 36 | 36 | 19 | 19 | 8 |

Hence the peak above grade alone is **59 alternatives, six bits**. The separately largest residual count per grade is 15 and the largest history count per residual is 28. Charging four bits plus five would waste three. Clean signed access can reduce the peak to 43. If even a terminal target flip is allowed, the 16 negative completions may all be made positive and the 59 bound holds even on identical signed payloads. [SignedPrice](lean/SignedPrice.lean) checks both cases.


## 4 · What actually binds a refusal

For a request let $G$ mean that the required working legs occur together exactly once, with no additional use in the declared window. Let $V$ be everything available at the observation boundary. Exact verification is possible precisely when $G$ is constant on every fibre of $V$. Necessity follows by feeding the same value to the alleged verifier twice. For sufficiency return the common answer on each attained fibre. This criterion applies equally to the complete state of any subsequent deterministic calculation. It is F15–F16 applied to the actual observation interface.

**Countermodel.** In one realization E compares against current X. In another a detached controller advances as though that stationary operation happened. All grades, signed words, Graph entries and the projected controller output can agree. Replace the actor by an equal-signed stranger and even the actor data agree. Dot products, a noiseless signed witness and repeated deterministic reuse of these values still agree by induction. Hard-coding a receipt calculated from the requested letter fails the same test. An ordinary omission in the occupied service *without* the power to advance its code is easier to detect.

The [four native controls](controls.py) change exactly the value computations at the refusal. They fabricate a zero, split the comparison from a different stationary crossing, cross twice, or rebuild the same profile. Every returned variable agrees with the original program. Source text and hashes can differ and do not describe an actual physical performance. [ForceCut](native/ForceCut.obl) tests the separate finite proposition. The bare view leaves both directions undetermined. A protected distinguishing record suffices. Its genuineness is a premise to justify.

![Event and value controls](visual/refusal.svg)

**Construction at the software boundary.** A request holds a unique mutable borrow of the gate. It can be consumed once or dropped. Dropping leaves the same pending state. The only commit path checks the admissible edge and the ordered identities of the actor, X and W locations, reads the current Graph and payload, obtains the native result while holding custody, and writes under that same borrow. A mismatching result cannot advance the gate. There is no public function to supply a receipt or advance the index independently. The right to call the operation and the identity of its initial occupants come from the installation. The result is linearizable relative to safe clients of this service, with observation at the return boundary. No claim covers an aborted process, a compromised implementation, independently observable microsteps or an intervening replacement through another physical channel.

Induct over returned requests. Initially the installed bank and index denote the root. A rejected or dropped request leaves both unchanged. The only successful update takes its operands from the current committed bank, implements the interval transition and grade/sign law, and publishes the whole new boundary together. No client can interleave a competing borrow. The induction establishes the Origin seam condition at this software granularity. Re-issuing E after success is illegal at the new node. Distinct legal invocations, including consecutive letters of the same name elsewhere, are fresh demands. No global clock or hidden version tag is used.

At a pending edge, an omitted event and a genuine miss require at least two distinguishable outcomes for continuation. The code already has them. There is **no additional permanent refusal bit** for this language. If the environment can independently forge the code, the lower bound concerns a protected association and cannot be met by increasing the width of a forgeable packet. A physical implementation must enforce joint use and freshness or supply independent evidence separating the forbidden paths. Atomic physical contact is **not derivable** from the arithmetic. The service realizes a specific software contract by existing host operations, without adding a fused word to the language.

## 5 · Why the reference needs a second observation

In a product or inverse the central error of each ancestor adds once per use modulo two. Induct on construction. A product adds the two errors and inversion preserves a central bit. Thus a closed probe changes exactly for odd net ancestry of the disturbance. The retained W is made from this very X and A before the monitored word. A pre-fork X twist travels down both X and W and cancels in the relative read. A later twist on just one branch appears once. A different maker supplying equal data need not be observable. This is the [actual fork criterion](pins/fork/Fork.lean) and the [corrected audit](pins/PRIMITIVE-CLOSURE-AUDIT.md) specialized in [Ancestry](lean/Ancestry.lean).

Keep A stable. Allow independent late signs $t,w$ on X and W **after** the last protected forward handoff and **before** diagnosis. Sample $u=s(WA^{-1})$ on the protected side of that cut. This equals the initial sign of X even if the actor is negative. If $X',W'$ denote the observed returns, the two diagnostic bits satisfy

$$\rho=s(W'^{-1}X'A)=p\oplus t\oplus w,\qquad
\tau=u\oplus s(X')=p\oplus t.$$

| Late sign fault | Relative read XOR prediction | Temporal read XOR prediction | Repair |
|---|---:|---:|---|
| None | 0 | 0 | Neither |
| X | 1 | 1 | X |
| W | 1 | 0 | W |
| Both | 0 | 1 | Both |

Compute $t=p\oplus\tau$ and $w=\rho\oplus\tau$. Two Boolean outcomes are necessary for four error pairs at fixed clean history and orientation if these outcomes are the observation channel. The construction uses the stored calibrated sample and two later sign evaluations. If only the relative product is available, X-only and W-only faults are indistinguishable. Corrupting W before the protected sample poisons the baseline. [The early corruption control](native/BeforeSample.obl) reports the wrong target fix and fails the final signed return check. The service makes no guarantee in this earlier fault window.

Repair gives $(-1)^p X_0$ and the original W. Preserving the predicted negative sign is essential. Pop all edges, discharge W at the restored ordered parents, reverse the installation including the silent write, check the first child against both parents and retire it. All eight original signed words and the complete Graph return. If the **disturbed input** must also be reconstructible, export the two answers or an equivalent record. Otherwise correction merges four histories. The exact inverse claimed here is for committed transfers with the faithful endpoint restored. Neither test disturbances nor printed output disappear reversibly by assumption.

![Central signs, shared ancestry and timing](visual/witness.svg)

## 6 · The sharp joint bound with faults

The memory cut is just before diagnosis, or at any earlier prefix, with no supplied terminal flag. A downstream reader may use the actual signed roster and Graph and the stored code. It must determine the pop sequence through the root and restore the original signed state. All retained distinctions outside this roster count, including any free-looking orientation or stage. The channel is known at compilation. The code is written **before** the late disturbance and stays protected. There is no other side channel through the disturbance.

**Full independent faults require exactly 103 code values.** Fix one layout and all original signs except X. Fifteen proper prefixes with positive initial X show the same grade-128 bank. For each of 44 completed words and either initial sign $u$, set $t=p\oplus u$ and $w=u$. Now X and W also agree with that same bank. Other residents and Graph never changed between these examples. Different words demand different reverse outputs. Two starting signs for one word demand different final restoration. Hence at least $15+2\cdot44=103$ values are necessary even given the entire signed bank. [Joint](lean/Joint.lean) and the two Rust collision sweeps check this count.

The live service attains it. Proper prefixes use the ordinary grade-local code. At the last accepted transfer only, sample $u$. If zero, use its ordinary terminal code. If one, use 59 plus the rank among the 44 terminal codes. On pop project back to the ordinary code and then use the incoming interval. After the first pop the stored orientation is no longer needed since the repaired W and A determine it. At most 36 codes suffice at any other grade. All 103 codes are attained. Early allocation of a separate sample at every prefix would reserve 118. Both use seven fixed bits. The implementation uses one byte.

![Joint state over a fixed payload](visual/width.svg)

### Why counting a single observed fibre can fail

More generally, let each demanded clean record $d$ have a set $S_d$ of possible observations after the fault. A code chosen before the fault must give different values to two distinct demands exactly when their sets intersect, in the sense that every such pair is constrained. Conversely a proper colouring of this intersection graph permits unique decoding from colour and observation. This proves the exact code minimum for an unrestricted finite lookup at this cut. Its attainment here also requires causal transport along the gate. At every clean grade-128 visit decode the current prefix and orientation from colour and pins, perform the actual interval update, then recode the successor using the still intact fork. At other grades use the ordinary local rank. At a perturbed terminal decode first, repair, then resume with clean pins. This induction allows either direction without a remembered colour history. It assumes paid access to the signs at the recoding visits.

For this gate express the observation as $(s(X'),s(W'A^{-1}))$. Completion with sign $p$ and orientation $u$ has centre $(p\oplus u,u)$. The 88 complete demands have centre multiplicities 28, 16, 16, 28 in binary order. For each $u$ another 15 proper demands have the noiseless singleton $(u,u)$. If the terminal disturbance set is $D$, the complete supports are translates of $D$ in the four-element binary plane.

| Allowed faults in addition to none | Largest demand count at one observation | Minimum causal values | Bits |
|---|---:|---:|---:|
| None | 43 | 43 | 6 |
| W only | 59 | 59 | 6 |
| X only | 59 | 59 | 6 |
| Either single, never both | 75 | **88** | 7 |
| Both together only | 71 | 71 | 7 |
| W or both | 87 | 88 | 7 |
| X or both | 87 | 88 | 7 |
| All | 103 | 103 | 7 |

For $|D|\le2$ the supports are equal or disjoint cosets. Number each terminal group separately and give the proper singletons the first unused colours at their points. Maximum load is exact. For $|D|=3$, every pair of terminal supports intersects, so **all 88 terminal demands require different colours**, even if no observation sees all 88. Each of the two proper points is missing from at least 16 terminal supports. Its 15 singletons can reuse those colours. With all four disturbances, every terminal support meets every proper singleton and the two proper groups can share colours with each other. This proves every row. The first single-fault channel, for example, loads a diagonal point by $28+16+16+15=75$, giving a strict 13-state gap. [Ambiguity](lean/Ambiguity.lean) proves the pairwise lower bound.

The [interactive fault explorer](visual/causality.html) reads the actual native colour and decoder tables. Select a history and change the received pair to see where code reuse is safe. [Channel replay](channels.py) transports the alternate codes over the actual recorded transfers and checks the decoder on all 2,000 attained native table cases in [eight programs](evidence/channels.log). The two observed pins at diagnosis are reconstructed from the measured temporal and relative readings and the trace's entry sample for testing. The decoder itself takes only those pins and the colour. The alternative interfaces would require access to both calibrated pins. The complete occupied implementation uses the last row and the deferred sample, with no recoding read required on a proper prefix. The other seven schemes are verified recodings of the transfer traces, without claiming seven additional live deployments.

## 7 · Verification boundary

The [claim ledger](LEDGER.md) distinguishes the borrowed results and the [resource ledger](COST.md) separates hardware assumptions, action counts and observations. The [replay guide](REPLAY.md) rebuilds the implementation and enumerates the controls. The result is exact for these installed banks, this finite language and this failure window. It supplies no autonomous command issuer, probability rule, physical source sensor or proof that comparison geometry creates a particular hardware boundary.

