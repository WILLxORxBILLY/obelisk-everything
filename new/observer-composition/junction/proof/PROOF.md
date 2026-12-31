# A physical proof for the reversible lowering

[Addressed turns](Lower.lean) · [Request laws](Lift.lean) · [Independent stream check](Audit.lean) · [Compiler](../machine/lower.py) · [Actual input](../peer/native/Joint.obl)

## What is proved

**The straight-line program can be simulated exactly for every input bit pattern, including refused requests.** This first assertion concerns its literal simultaneous tap values. It needs no assumption about what chronological histories mean. Running it destructively on a single register with clean scratch on return is a stronger contract. The second proof gives an exact criterion for the chosen two-evaluation construction.

1. Use one address space for all cells, including actual shared operands. Initially every bit is on rail 1 or 2. The only fixed actors in the issued words are 3, 5 and 8. Each invocation updates one recipient by $z\gets z+B(a,z)a$ and reads the actual current control cell. A control may recur any number of times. Neither source cell can be the recipient. `Gate.live` proves that this repeated access agrees with a calculation using the initial control values, since the issued letters leave these cells alone. This proof grants no duplicate memory cells.
2. `word_correct` and `length_exact` check both orientations of both templates directly in the rank-four coordinates. The physical word toggles a recipient by the indicated bit expression for either initial polarity. The one-literal XOR uses a live controlled flip and fixed 3. The OR uses the identity $a\lor b=a+b+ab$ over binary arithmetic. `physical_run` extends the calculation to any finite list with the stated operand separation. `rail_test` certifies the four comparisons used by the native streaming harness. Each allowed four-comparison result identifies exactly one rail in the entire 16-point model. `split_forward` gives the exact rule for cutting a script between complete gates.
3. Each newly defined source gate has its own target initially on rail 1. `fresh` proves the toggle implementation agrees with ordinary overwrite semantics when no two source definitions share a target. `run_cancel` proves that reverse execution restores the input. Its conclusion about reversal also holds on dirty binary scratch, but the computed forward values can then be wrong. For example a dirty output complemented by an XOR update is always the opposite of a clean readout.
4. The destination addresses for the readout are separate from the source net, with one address per copied tap. `extract` and `extract_tap` prove that forward evaluation, tap writes and reverse evaluation give $(m,y)\mapsto(m,y\oplus T(m))$, where $m$ includes the original work cells and $T$ is the simultaneous source readout. No output copy is implicit. A shared source can be tapped repeatedly. The tap destinations must be distinct. `cleanup` permits a more general intervening program as long as it restores every internal cell before the reverse pass.
5. The code update in the intervening program briefly borrows a computed outcode cell. Write $x$ for one incoming code bit, $z$ for the corresponding computed bit, $v$ for validity and $t$ for a separate destination. Toggle $t$ by $x$, toggle $z$ by $x$, toggle $t$ by $zv$, then undo the toggle of $z$. `write_code` proves that the only residual change is $t\gets t+x+v(x+z)$, including when $v=0$. `write_actor` and `write_cmd` give the two other output masks, $a+v\,a_{\rm out}$ and $c+v$. The first evaluation also toggles the status destination by $v$ using an ordinary controlled flip. A reliable status read requires a known initial value for that slot. `swap_run` and `move_run` verify the three controlled additions for swapping two occupied cells and the two additions for moving a value to a known blank.

## Why one stored register is enough at a cut

`Duplex` specifies the graph of an accepted push. Appending nonzero $a$ at $q$ succeeds with $r$ iff removing at $r$ succeeds with $(q,a)$. `Matches` states **exactly which raw responses are used** from the native network. It requires the valid response and the returned address and actor on successful edges, and the validity bit alone on a refusal. A pop carrying a nonzero actor must be refused. No assumption is made about diagnostic bits or rejected payloads.

The masks therefore exchange the two requests $(q,0,a)$ and $(r,1,0)$ on a legal edge. They fix every other request. `all_requests` proves involutivity, including padding. `detector` and `empty_iff` check that five successive OR gates followed by negation on the last target compute the test for six zero actor bits. The compact convention sends precisely actor zero for pop. `encoded_preserved` proves that the exchange stays in this encoding and `encoded_requests` proves involutivity on 62 bits. A proposed zero push and a pop with a stale actor are absent from the compact interface. The 63-bit version exposes those inputs separately.

For any bit bank and any proposed transformation $F$, initialize $(X,Y)=(x,0)$. Apply the same XOR oracle in opposite directions, then issue the two moves per corresponding pair.

$$
Y\gets Y+F(X),\qquad X\gets X+F(Y),\qquad X\gets X+Y,\qquad Y\gets Y+X.
$$

**The final pair is $(F(x),0)$ iff $F(F(x))=x$.** This is `clean_iff`. The criterion applies point by point, even to an incorrect circuit. Thus the two identical oracle calls cannot silently repair a non-involutive update. `installed63` and `installed62` apply it to the two exchanges under `Matches`. These laws account for an output request, a clean temporary bank and independently charged status. An external user who takes the returned actor or overwrites a live command still needs a physical protocol for that transfer.

## What the independent run checked

Run `bash verify.sh` here with Lean 4.36.0 and Python 3. The [dump](Dump.py) only serializes the compiled macro tuples and verifies their hashes against the [ledger](../machine/ledger.json). A separate Lean program reads the original native source, checks operand order, target freshness, output names and the 808 tap references. It independently rebuilds the expected operations from the addresses, including unit XOR, shared control labels, detector, masks, status, literal inverse and return path. It also compares the actual two sets of templates with the words used by the kernel proofs. It checks all serialized macro bytes and rejects a one-bit mutation in the middle of each stream.

| Interface | Addressed operations checked |
|---|---:|
| All 808 taps | 155,898 |
| 63-bit request plus separate status | 310,783 |
| 62-bit request plus separate status | 310,841 |

The 37 printed Lean dependency reports use at most `propext`, `Classical.choice` and `Quot.sound`. The source parse and byte comparison are executable checks. The theorem about the request exchange is conditional on the raw codec contract. These proofs do not verify the historical evaluator implementation, the entire Rust emitter or the existence of an actuator. Work cells, instructions, access, initialization, transmission and scheduling require the separate physical ledger.
