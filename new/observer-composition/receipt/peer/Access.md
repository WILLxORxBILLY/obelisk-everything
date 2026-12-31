# 11A · Access, program and cost ledger

[Main proof](REPORT-11.md) · [Direct](evidence/ledger.csv) · [Blocks](evidence/words.csv) · [Fixed cuts](evidence/space.csv) · [Optimal cuts](evidence/optimal.csv) · [Load and Open cuts](evidence/aux.csv) · [Device](evidence/device.csv) · [Turn programs](native/turns)

## 1. What reaches a physical slot

Use profiles 1 and 2 as false and true in the four-coordinate adjacent-pair form. A turn by $a$ sends $v$ to $v+B(a,v)a$. The declared rank-four basis 1,3,5,8 has exactly the path comparison matrix in [live.py](live.py). Thus $T_3(1)=2$. The historical files use this single setup turn to name 2. That one-time expression does not install arbitrarily many unknown inputs. The physical contract supplies binary rails and prepared destinations. Fresh 1s must actually be available at every specified blank. They cannot be cleaned from unknown states by a fixed permutation.

On a fixed command each elementary step uses one recipient slot, one live selector slot or one of three fixed actors, and an externally issued trigger. A miss still occupies an instruction. Reserve four binary coordinates per installed slot in this realization. Peak three refers to simultaneous support in each changing slot, not three hardware bits or three values along its whole lifetime. The [seven verified words](lean/Rails.lean) use three or fewer such values on their specified images. The support proof includes the backwards sweeps. A live recipient is never read as its own actor. The [Rust decoder](tests/physical.rs) rejects duplicated control addresses, recipients used as controls, wrong arity, bad opcode, framing, out-of-range and forbidden nonlocal instructions. An illegal input value on good rails has a logical refusal path. Violating the blank or pin contract is a hardware preparation error.

A static entry point chooses Load, Join, Split or Open. A four-way caller keeping its command needs two extra bits throughout. An inverse-issue flag, if provided independently, adds one. No hidden program counter is translated into a tree position. Fix the layout at installation or retain a separate three-way selector (two bits) and the appropriate data pin widths. There is no inferred mode, memory of a previous actor, arbitrary branch on a bit, or runtime change of compiler semantics.

## 2. Input conversion without a cast

The original [63-name bank](peers/Literal.obl) supplies the literal comparison matrix. Using a different model for the rank-four executor requires an input connection. Here is an explicit additional installation that implements it with existing words. [Jack.obl](native/Jack.obl) and [PlugLoad.obl](native/PlugLoad.obl) use a single 64-port comparison model, the historical maximum. In eight ambient bits write

$$b_x=2+4x\quad(1\le x\le63), \qquad p_1=1 .$$

The $b_x$ are the actual 63 installed line names. Their mutual comparisons are unchanged and the restriction has rank six. The extra port pairs with the common 2 component. The XOR of $b_1,b_2,b_3$ is 2. The remaining coordinate directions follow, so the installation spans rank eight. Adding a row and column can raise rank by at most two. **One additional name is minimal for this rank-eight extension** of the unchanged bank. No claim of rank-eight necessity for every conceivable interface is needed. The upper coordinates are used only at the input adapter. The packet processor, including Join and Split, acts entirely in a rank-four subspace.

For bit $i$ put $e=4\cdot2^{i\mathbin{\mathrm{xor}}1}$. From a prepared 2 issue five turns, in order,

$$1+e,\quad b_x,\quad 1+e,\quad b_x,\quad 2+e.$$

The first recipient is $3+e$. Its pairing with $b_x$ is $1+x_i$ in the binary field. For $x_i=1$ the two mixed turns cancel and both raw turns miss, leaving 2. Otherwise the first raw turn adds $b_x$, the second mixed turn misses, and the next raw turn removes $b_x$. The last turn sends $3+e$ to 1. Reverse to restore 2 on the exact image. [Plug.lean](Plug.lean) and the native file check all 378 outputs and restorations. In this paragraph the plus sign on disjoint bit positions agrees with XOR.

**Five is shortest** for this one-recipient transducer with prepared 2, arbitrary fixed actors and a single varying raw actor $b_x$. Any varying first letter fixes 2. With only one effective raw letter the image of a fixed target is constant or has at least 32 elements, since a nonzero coordinate form hits 31 or 32 names up to complementation, and the translated values are distinct. Fixed permutations preserve cardinality. Adjacent raw letters cancel. The only remaining four-letter pattern is fixed, raw, fixed, raw. Call the first fixed result $t$. On the at least 32 inputs demanding output 2, reversing the last raw gives 2 again. A fixed injective third step therefore requires all of them to have missed at $t$ (two differing hits cannot coincide, and no hit equals a miss). None of the zero-bit inputs can miss at $t$ now. Thus for all those hits the third fixed turn must send $t+b_x$ to $1+b_x$, while sending $t$ to 2. Its two required displacements $t+1$ and $t+2$ differ. The case $t=2$ has no hits. If $t=1$ the hits are universal and the required misses fail. In all other cases both displacements are nonzero, impossible for a single fixed transvection. This proves the stated lower bound.

The varying raw source itself has support 63. The receiver's peak is 32, attained after the second letter (31 zero-bit hits and a common miss). The first effective raw turn on any fixed target forces at least that many. This explains why the initialized binary peak-three theorem cannot silently include raw name input. Twelve prepared 2s receive two names in 60 turns. The physical Load leaves those inputs available, so 60 more restore them. [PlugLoad](native/PlugLoad.obl) wires start 10 and actor 1 straight into Dense Load in the same native expression graph, with 5,868 total turns, 12 input rails restored to 2, 222 scratch rails restored to 1, status 1 and packet 356. The model installs 64 names and the listed fixed profile expressions (11 `other` applications including the nested constructor). Reserve eight coordinates for any adapter target used in the mixed stage. A uniform eight-coordinate installation of that example reserves $303\cdot8$ coordinates. Its two named inputs remain incident. These costs assume one addressed live input at a time with no simultaneous fan-out. A zero actor is an explicit empty command using prepared zero bits. No port 0 exists.

## 3. Output and routing

Open reports six-bit start, six-bit end, four-bit length and six-bit actor, zero actor except for a leaf. On empties the end equals the start. A fresh copy of a rail takes seven turns, a move into a blank fourteen. Thus transferring a 68-bit intact record takes 476 turns or 952 to move, in addition to providing the destination. A two-bit request costs 14 to copy or 28 to move. These are interface alternatives, excluded from the in-place ledger. A successful split already returns the two results on addressable banks. Keeping both while consulting one requires keeping the other bank live. For example, move the chosen child to a blank input bank and hold its sibling outside the next operation's work region. Non-overlapping callers may reserve a further 68 slots for that sibling. The cost of retaining arbitrarily many simultaneous branches is not one packet.

For one output name [Strobe.obl](native/Strobe.obl) uses six address inputs, 63 prepared one-hot outputs and 30 restored scratch rails. Two three-bit banks produce eight tests each. Pairwise products drive all nonzero addresses. This costs $12\cdot6+111\cdot13=1515$ turns per name, or 3,030 including its subsequent clearance with the address retained. All 64 inputs, including all-off, run natively. Two independent name outputs can use two such banks or two serialized requests retaining the first response. The flags are requests at installed lines. The native grammar of `line` requires named ports, as the [negative control](peers/GeneratedPort.obl.reject) demonstrates. Induction on a straight-line term with static line operands shows that its line endpoints come from the named leaves of that term. Changing a profile register does not change which names occur. For dynamic external contact, even a choice between two possible names requires a responding connection or a supplied name selection. The strobe realization specifies the 63 separate terminals it would drive. No unpriced conversion of a variable profile to `Port`, consumption of an unknown name, or autonomously closed switch is asserted.

On the direct machine the live actor can be addressed anywhere. [The line alternative](machine.py) assumes local access to fixed actors and only adjacent live controls. A one-control word with gap $g$ takes $g-1$ outbound adjacent swaps. For two controls the minimum under the requirement that both be adjacent throughout the word is span minus two, plus one when the target is exterior. Three occupied locations must become consecutive, so every intervening gap must close. An exterior target also has to cross one control. Moving across the near control and then closing the two gaps attains the bound. Restore the route after the word. A swap uses three controlled additions of 14 turns each. Hence add 42 times the listed swap count, which already includes restoration. At interior letters a slot may be nonbinary, so all transport occurs at binary word boundaries. [Scalar audit](audit.py) checks all placements on six slots. Rust executes the entire adjacent Wide Load (553,234 turns). Long adjacent schedules are counted by exact expansion lengths, without claiming they were all run.


## 4. Whole-machine prices

![Time and space](visual/frontier.svg)

Every Join has $2k$ input rails, $k$ destination rails and one status. Split exchanges these roles. The joint physical reservation includes all $3k+1$ slots. In the direct schedules the ledger is as follows.

| Layout | Persistent bits | Clean scratch | Slots | Fixed turns | Live turns | Total either direction | Routed Join turns |
|---|---:|---:|---:|---:|---:|---:|---:|
| Dense | 68 | 41,627 | 41,832 | 1,286,653 | 865,993 | 2,152,646 | 21,763,429,022 |
| Stride | 68 | 23,731 | 23,936 | 718,911 | 489,661 | 1,208,572 | 8,664,758,404 |
| Wide | 69 | 20,242 | 20,450 | 574,530 | 393,024 | 967,554 | 7,638,013,698 |

For Stride Join the fixed occurrences of 3,5,8 are respectively 175,975, 370,262 and 172,674. The first and second live sources are used 317,397 and 172,264 times. These are dynamic uses of physical selectors. The arithmetic circuit by itself contains 25,113 gates and peaks at 851 simultaneously live intermediate *Boolean* wires. Stride Split has 25,846 gates and 945 such wires. This [source liveness](evidence/costs.csv) permits forgetting after last use. It cannot be substituted for reversible work. All 205 entry and exit slots plus scratch are real. The fixed actor names and the 1 used for preparation are separate from that count.

### Minimum under ordered cuts

Within a forward oracle split the ordered, pruned gates into intervals. Compute one interval into free slots. Keep exactly its outputs whose last use reaches the next interval or readout. Uncompute only the other gates in reverse order, since their inputs are still present. All prior checkpoints stay held, even past last consumption, until the mirrored reverse pass. At the final interval one may go straight to readout. The peak has already been paid. Each oracle restores its bank before the next one.

For a trial ceiling $b$ let $K[j]$ be the fewest checkpoints after gate prefix $j$. With zero-based last use $l(r)$ and $K[0]=0$,
$$
K[j]=\min_{i<j,\ K[i]+j-i\le b}
\left(K[i]+\#\{i\le r<j\mid l(r)\ge j\}\right).
$$
Every cross-boundary source that can still be used exists in every feasible prefix. Thus extra expired checkpoints never help. This proves optimal substructure. A minimum over an empty list is infeasible. Subtract $j$ from the objective for each candidate. Each expiration of gate $r$ now decrements exactly the prefix of candidates $i\le r$. Insert each new candidate once, permanently remove those past their capacity deadline and query the minimum. The [planner](space.py) uses lazy range updates, binary search and predecessor reconstruction in $O(N\log^2 N)$ word operations. It checks all lifetime vectors through six gates against every cut subset. The [certificates](evidence/optimal.csv) give actual cut ends and first failed prefix at one slot less. Because the two scratch banks are shared sequentially, take the maximum of the separate minima.

| Layout | Join oracle | Split oracle | First failures at one less, J / S | Joint installed slots | Turns each way |
|---|---:|---:|---:|---:|---:|
| Dense | 2,939 | 3,203 | 37,376 / 41,622 | 3,408 | 4,137,376 |
| Stride | 2,187 | 2,384 | 20,881 / 23,728 | 2,589 | 2,289,710 |
| Wide | 2,081 | 2,321 | 15,130 / 20,227 | 2,529 | 1,812,320 |

These minima are for the fixed order and discipline of [Observer 28 §4](peers/B28). Arbitrary interleavings, gate resynthesis and general reversible pebbling remain open. Minimum space and minimum turns need different comparisons. For example at a 5,000-slot budget the 512-gate Stride schedule uses 4,384 slots and 2,214,672 turns, faster than this minimum-slot Stride schedule.

### Issue, reservation and traffic

[service.py](service.py) reserves the maximum slots across the four commands and sums the program stores. It reuses slots between invocations after outgoing data are removed. A caller keeping results there must choose disjoint destinations or pay traffic. In the minimum-space Stride version Load uses 189 slots and Open 433, so the 2,589-slot exchange reservation suffices for the service. The same 2,589 slots cost 10,356 binary coordinates when all are four-coordinate profiles. Names, caller pins outside the machine, extra retained siblings and the optional raw adapter remain separate.

For $s$ installed slots a flat instruction takes $\lceil\log_2 s\rceil+\lceil\log_2(s+3)\rceil$ bits for target and selector. A counter through halt for $T$ turns uses $\lceil\log_2(T+1)\rceil$ bits. Alternatively four tag bits distinguish seven words and their reverses. Three slot addresses suffice per block. Add a four-bit letter index for the longest word, plus its fixed template dictionary (69 symbols at three bits each for the seven words, plus lengths and decode logic). The serialized proof stream uses a simpler nine-byte block format. These are explicit constructions, without a circuit-area bound on the controller.

| Stride service | Slots | Flat program bits | Longest turn PC | Word program bits | Longest word PC |
|---|---:|---:|---:|---:|---:|
| Full | 23,936 | 75,827,220 | 21 | 9,174,858 | 17 |
| Ordered cuts | 2,589 | 114,896,400 | 22 | 14,194,160 | 18 |

[Complete reservation table](evidence/device.csv) gives all six designs. Add the retained command selector and the issue mechanism. A fixed program may instead have a dedicated source per entry. No implicit clock or free decoder is assumed. The line alternative can use the same flat formula with the expanded turn count and local actor addresses, or an external route sequencer.

The interpreter's single-assignment names are an execution transcript. Physical slots are the compiled logical placement, distinct from host RAM. [Twelve single-file runs](evidence/whole.log) use 9,010,494 body turns plus 12 setup turns and 744,472 basis comparisons for full-slot validation. The [additional streamed runs](evidence/audit.log) use 13,186,594 body turns plus 201 setup turns and 3,762,004 comparisons. They expose all touched rails at word boundaries. Carrying these exact binary values into a new interpreter process is test transport. The one-piece programs remove the intermediate transport entirely. Neither a verification transcript nor a saved status is an input to Split.

