# Blueprint 12 · Physical access and costs

[Main proof](REPORT-12.md) · [Native files](native/live) · [Direct schedule](evidence/ledger.csv) · [Compact schedule](evidence/compact.csv) · [Physical checks](tests/physical.rs)

## 1. Which demand can be met?

The unchanged interpreter distinguishes an installed Port from a generated Profile. The two-argument `turn(actor,recipient)` accepts profiles and evaluates F18, producing a new profile. `line` demands names. [Cast](native/Cast.obl.reject) fails the type check even though the computed value equals the installed third profile. Anonymous integer-port construction allocates a fresh identity beyond the model bank in the archived `engine.rs`. It cannot alias the installed name of a computed address.

Inline a straight-line term. A primitive named line has its syntactically supplied endpoints. A successful composition keeps the first and last endpoints of its two subterms. A turn can produce a profile but cannot replace those names. Induction gives a fixed pair wherever that term succeeds. Suppressing unsuccessful terms still leaves that property per term. Two different requested names are already impossible for a single dynamically bound endpoint. Likewise no static trace can issue exactly one site-specific instruction and change the site between two inputs. This is the fixed-wiring obstruction checked in [Rails](lean/Rails.lean).

A different demand is **one effective response** on a bank of installed recipients. An issued miss costs a turn, but leaves the recipient unchanged. Each potential site must occur as a target in a static scan that can change it. At least 63 such instructions are necessary. If each must be restored by the same schedule after an observable change, at least two target occurrences per site are necessary. Our pure response uses exactly 126 site-target occurrences. Require each site also to act as a replying selector and 63 selector appearances are necessary. The six-turn construction uses exactly one such return per site. These are role counts. We do not claim a global minimum for all gates.

The recipient in the interpreter is a named value, followed by its computed versions in single-assignment form. A physical realization must supply the corresponding writable slot and the stated reader or response wiring. No command mutates the underlying model declaration, discovers an unwired device, or performs external I/O. A private reply bit at each site is an additional physical input. Two worlds differing there but presenting exactly the same accessible inputs remain indistinguishable by deterministic induction. A writable slot for an effective change and an input channel for unknown data are therefore substantive conditions.

## 2. Acquiring a common frame

[The adapter](access.py) names the reader `p1` and the 63 tags `t1` through `t63`. Their supplied matrix has tag pairings $B(i,j)$ and reader incidences $1+Q(i)$. It is an actual installed specimen with disclosed labels. Coordinates do not appear as a hidden argument to a turn. The smaller universal installation uses just the ten old labels in §5 of the report.

Recover $e$ by the seven-tag sum and set $H_s=f+s e$. The blank is $H_0$. For $a,b\in e^\perp$,

$$T_a b+T_{a+e} b=B(a,b)e.$$

Turning $f$ by that answer produces a binary law rail. From $t_i$ obtain $r e=T_{e+f}(T_f t_i+t_i)$ where $r=1+Q(i)$. Adding this to the tag removes the extra coordinate. Turning $e+f$ by $r e$ supplies the chart bit as a rail. For $w\perp e$ and a pure mask $s e$ use

$$T_{w+f}(s e)+s e+T_{e+f}(s e)=s w.$$

Use the acquired law to compute the hit on each pure axis by linearity. Starting at zero replace $y$ by $y+s(y+a)$ at each candidate axis $a$. The last hitting axis $y_i$ is guaranteed for every nonzero $i$. No host branch selects it. In the four-dimensional basis $f,f+e,\text{axis}_0,y_1$ the pairing is the standard adjacent pairing. The three fixed actors 3,5,8 are $e,f+\text{axis}_0,y_1$. Their numerical coordinates in the large carrier can depend on the installation. The processor uses only their common frame relations.

Acquisition spends 73 turns and 76 profile sums. The 21 rail values are retained unless explicitly packed or returned. In the 19-bit recall runs Pack writes an index and a validity bit, Expand clears coefficients and validity, a second Expand restores them and inverse Pack clears the index and status. The context exchange costs 89,640 turns. The subsequent Open takes only the rebuilt coefficients and a packet. The physical installation continues to exist. The cleared coefficient bank is checked at the cut. This is a 19-bit cut for logical context data, with no claim that the installed geometry has disappeared.

## 3. Two actual response protocols

![Contact](visual/contact.svg)

**Selected profile and transport.** The literal Dense Open directly supplies the six end rails. For typed Open substitute the root rails. On refusal both supply zero. Six negations, two groups of pair and triple tests and 63 final products compute the one-hot bits $s_i$. Reverse the preparatory gates. The result uses six address rails, 63 outputs and 30 clean work slots. Forward cost is 1,515 turns. Clearance with the address still present costs the same.

Use $g_i=s_i y_i$ and issue $T_{g_i}t_i$. It changes exactly the requested recipient. Its comparison with the original is $s_i$. In the opposite orientation $T_{t_i}g_i+g_i=s_i t_i$. XOR of these replies yields the actual selected tag or zero. Repeating the site turn restores the tag. The selected profile turns two supplied recipients and then undoes both. These orientations require a preserved tag or a restored slot. The expression graph retains both versions explicitly. The return network spends 1,185 turns and 2,951 sums, the paired motion and undo four more turns. Total past Open is 4,219 turns plus the sums. Including acquisition, Open, contact, and reverse Open costs 172,844 turns for typed service or 417,320 for literal service, each with 3,027 sums. [Native evidence](evidence/couple.log) includes all-off padding.

**Six turns per site, no profile sums after setup.** For a pure response service precompute $V_i=f+Q(i)y_i$ and $K_i=V_i+t_i$ by the same mask identity. This separate key preparation uses 996 turns and 2,889 sums, including repeated role sensing. It does not assume the 21 logical answers are all the physical accesses used. Each lane uses a strobe $H_s$, the actual named recipient $t=t_i$, and fixed $V,K$.

| Step | Operation | Result |
|---:|---|---|
| 1 | Turn strobe by $K$ | $g=T_K H_s$ |
| 2 | Turn installed site by $g$ | $t'=t+s g$ |
| 3 | Repeat at site | $t$ restored |
| 4 | Turn pulse by restored site | $g'=g+s t$ |
| 5 | Turn reply by $K$ | $T_V H_s$ |
| 6 | Turn by $V$ | $H_s$ restored |

Indeed $B(V,t)=1$, $B(V,H_s)=s$ and $T_K t=V$. Conjugation gives $B(g,t)=s$ and $T_K T_t T_K=T_V$. Suppressing step four leaves $T_V H_s$ at exit. Its comparison with a retained original signal is exactly $s$. This audit needs an original signal or known input in the test harness. It is not an automatic fault detector. Even equal-valued slots must be independently addressable.

The returned signals control an independent bank $b_i$. For each site write $s_i b_i$ into one blank (13 turns), XOR it into the output (14), reverse the product (13). Thus $o\gets o+\sum_i s_i b_i$, preserving all local inputs and returning work to blank. All response data are scanned. No confidentiality or exclusive bus usage is implied. There are 378 encounter turns, 2,520 data turns and 3,030 fan/clear turns. The [two native runs](evidence/echo.log) differ only in binding site 15's data. The answer flips. Each includes 413,028 literal Open and inverse turns. The armed service therefore costs **418,956 turns**, or **420,025 turns and 2,965 sums** with setup. The 68-bit record survives, all strobe and work rails return and the independent output is handed out. XORing the same answer again clears it when the data and request are still available.

### Whole-machine charge

For the pure literal read reserve 7,780 Dense Open slots including its 68 inputs, 23 taps and 7,689 scratch. Add 93 strobe/work, 63 private bits, one product and one answer, reusing the existing six taps. Add 64 installed names. A deliberately conservative installation retains every setup result, including nested ones, one eight-coordinate slot per turn or sum. This includes the 126 prepared keys and the three frame actors. The total is $7780+158+64+4034=12036$ profile slots or 96,288 coordinate bits on this reservation. No charge for cleanup of setup is silently waived. The installation remains present under reuse. There is no deinstallation in this contract.

Direct addressing for the armed read fits two 14-bit slot indices per turn, giving 11,730,768 ROM bits and 19 position bits including halt. For out-of-place setup one operation bit plus three 14-bit indices per node costs 173,462 further program bits and 12 position bits if separately issued. The 64 by 64 symmetric .obl input is supplied, equivalent to 2,016 off-diagonal bits if literally installed by pairs. Wiring, a trigger and a controller that issues these addresses are external. This is one sufficient allocation. It prices actual profile slots separately from memory for interpreter expressions and the far smaller persistent packet.

For the mixed adapter the logs give exact assignment counts as well as turns and sums. Keeping every primitive output as a separate eight-coordinate value costs at most $8(P+T+S)$ bits for $P$ initial profile names, $T$ turns and $S$ sums, with fixed bindings. Reserve independent rail banks for variable inputs in addition. This deliberately loose transcript bound covers retained unknowns. Read-only audit comparisons are tabulated separately. None is fed back as an undeclared selector.

## 4. Processor exchange

[The lowering](machine.py) parses the native Boolean circuits, fuses $x+y+xy$ into OR, removes dead wires and computes fresh targets by the seven checked fixed words. A negative destination in a packed instruction requests the reversed word at the complemented index. Fresh-target words assume a prepared blank. Copies into general binary destinations use XOR. A complete oracle computes the live gates, accumulates into outputs and runs its gates backward. Status is an XOR destination. Let $J$ return zero on invalid children and $D$ return zero on a nonparent. Join applies

$$P\gets P+J(L,R),\qquad (L,R)\gets (L,R)+D(P).$$

Split executes these shears in the opposite order. Each is an involution with its controls held. A lawful Join with vacant parent returns that parent alone. An independently issued Split with vacant arms recovers both trees from it and the common context. A failed request holds its submission because the zero output of the first oracle is outside the inverse domain. The first validity toggles a status slot. An independent read uses a fresh status slot. Undo reuses the submitted status. Opposite service clears the held success on a legal exchange. On refusals use literal reverse for arbitrary status. Dirty destinations or aliased storage violate the boundary conditions and are rejected by the harness. Equal values at distinct slots are permitted data.

![Resource comparison](visual/cost.svg)

| Service | Pins in | Taps incl. status if used | Installed slots | Scratch | Fixed turns | Live turns | Total |
|---|---:|---:|---:|---:|---:|---:|---:|
| Pack | 21 | 20 | 630 | 589 | 9,788 | 6,176 | 15,964 |
| Expand | 19 | 22 | 1,139 | 1,098 | 17,466 | 11,390 | 28,856 |
| Load | 27 | 46 | 1,141 | 1,068 | 17,146 | 11,220 | 28,366 |
| Open | 66 | 10 | 3,263 | 3,187 | 50,436 | 33,840 | 84,276 |
| Join | 111 | 46 | 13,722 | 13,565 | 404,596 | 266,290 | 670,886 |
| Split | 66 | 91 | 13,722 | 13,565 | 404,596 | 266,290 | 670,886 |
| Compact Join or Split | same | same | 1,347 | 1,190 | 770,934 | 506,252 | 1,277,186 |
| Zip | 384 | 192 | 576 | 0 | 1,536 | 1,152 | 2,688 |
| Unzip | 192 | 384 | 576 | 0 | 1,536 | 1,152 | 2,688 |

The compact row optimizes the two exchanges alone. Open would set a larger reservation for a shared machine using that unmodified schedule. The 157 nonscratch exchange slots are 21 parameters, three banks of 45 and one status. Add three separate frame actors. No physical layout aliases a live selector and its destination. Load and Open preserve the submitted packet or name. Blank preparation is a premise. Supplying a fresh copy from a live rail costs seven more turns per bit, moving into blank costs fourteen. If a client retains a sibling, command or context index off bank it must keep the corresponding additional slots. Eight independently selectable services require three dispatch bits if retained, with a further direction bit for arbitrary reverse issue. The compact placement is chosen at build time.

The peak is three for the prepared binary processor, two for successful interleaving. Values are counted in the common rank-four frame. The comparison adapter sees a larger alphabet across installations. No bound of three is asserted for the entire eight-dimensional acquisition apparatus, private site values or the historical interpreter's declared names. Zip only consumes authenticated successful inputs. The natural recursive leaf uses slot zero. The wires carrying the other 31 slots must start blank on such a leaf. The higher halves of both child banks are blank on a valid exchange. The wide processor has no acceptance flag.

**Sharply minimizing ordered scratch.** [compact.py](compact.py) applies [Report 11's optimizer](../blueprint-literal/space.py) to the new ordered graph. At each cut uncompute every gate born in this block whose last use is internal. Retain all earlier boundary gates until backward replay. If $K_i$ is the minimum retained work after $i$ gates, the next segment ending at $j$ fits a $b$-slot bank iff $K_i+j-i\le b$. Its retained count is $K_i$ plus the number of gates born in the segment whose last use is at or after $j$. Minimize over feasible $i$. Every still-needed earlier gate survives in every feasible prefix, so smaller retained count dominates. This proves the recurrence and exact infeasibility one below the minimum. Terminal reversal can wait until after copying taps. [Cut lists](evidence/cuts.json) give Join 28 blocks and minimum 1,108, Split 29 and minimum 1,190. Max is sufficient since the two oracles reuse the same bank. The one-smaller failures are at prefixes 11,617 and 13,565 respectively. Reordering gates, releasing old checkpoints or choosing another encoding is outside this optimality proof.

For $s$ slots flat turn ROM uses $\lceil\log_2 s\rceil+\lceil\log_2(s+3)\rceil$ bits per turn. Count through halt. Direct Join costs 18,784,808 ROM bits and 20 position bits. Compact Join costs 28,098,092 and 21. Nine-byte packed blocks plus the fixed word dictionary are a different storage option. [Instruction hashes and counts](evidence/words.csv) and [compact prices](evidence/compact.csv) give exact alternatives. For a line of slots with locally supplied fixed actors, bring controls adjacent at binary boundaries and restore every route. A swap uses three controlled XORs or 42 turns. Direct Join requires 64,305,286 such swaps on this routing plan. Compact Join needs 45,590,984. The ledgers report counts rather than executions for these long swaps. The response bank assumes direct predetermined wiring to its local actors and address rails. No adjacent routing of arbitrary eight-coordinate values is assumed.

## 5. Checks and limits

[Small](native/live/Small.obl.xz) and its chart variant spend 1,398,579 turns and 76 sums each. This includes two positive production probes, two Loads, Join and independently issued Split. The literal line and composition declarations are additional grammar operations. The two load outputs are handed to Join. Their original names and statuses are retained. Split uses the actual parent bank and the same calibration, fresh arms and status. It never reads the held input arms. The test retains those wires for auditing refusals. The indexed [native logs](REPLAY.md) include the full exact source sizes and checks, even for unused prepared slots.

Observer 31 distinguishes terminal inference from access to the next operand. The six-turn experiment enforces that distinction. The [companion pricing study](peers/Return) also separates inference and physical return, which need not cost the same under adaptive interrogation. Here the common schedule budgets the actual restores. No route optimality outside the specified class is inferred.
