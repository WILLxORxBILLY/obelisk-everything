# Blueprint 23 · What a refusal can prove

[Explorer](visual/index.html) · [Eight plates](visual/plates.pdf) · [Costs](COST.md) · [Source ledger](LEDGER.md) · [Replay](REPLAY.md)

## 1. Answer

**The bare gate cannot authenticate its own silent comparison.** The smallest collision needs one silent pair and one opportunity. Even if the gate retains a perfect signed reference, a comparison that writes nothing agrees with doing nothing. In this gate another installed actor can give exactly the same answer. One protected transition of a pending request resolves the single-opportunity collision precisely when the transition is exclusive to the intended interaction. Ordinary evaluation can use that state. It cannot establish its provenance.

There are three concrete implementations here.

* [The unchanged language](eight.py) executes the original-eight grade and signed calculations, plus an eight-address encoding that actually executes the nine requested three-argument Graph turns, including the miss. It predicts, measures a **formal** signed discrepancy, repairs and unwinds. All its named Graph participants come from the initial eight. The two extra logical occupations are computed values.
* [The occupied service](audit/service.rs) executes the full nine- or ten-role interface with movable, versioned roles, a growing and shrinking Graph and an atomic consumed refusal. This is an explicit operational extension in Rust. Its authority is conditional. It uses neither a new language word nor a change to the interpreter.
* [The native receipt experiment](commit.py) isolates exactly what the missing response buys. A supplied bit on a declared two-value profile alphabet gates actual four-step profile and signed continuations. A fabricated equal bit works just as well.

![How the implementation and its assumptions fit together](visual/map.svg)

## 2. Original eight, then the supported crossing

Use unsigned grade bytes with XOR addition. The alternating form has packed rows $(22,41,73,134,97,146,148,104)$, low bit first. E begins on $(1,2,4,8)$, U on $(14,13,11,7)$, followed by $(16,32,64,128)$. The compiler declares the eight-port Gram matrix for the **chosen** bank. A supplied chart distinguishes the two coordinate conventions. An invocation supplies the bank and word. There is no ninth input, hidden choice of suffix, autonomous next call or timestamp.

The signed section uses comparison pairs $(6,33),(9,18),(105,106),(151,255)$. For each pair $(a,b)$ the two bits of grade $v$ are $(B(v,b),B(v,a))$. Build the eight dual profiles from the original bank, perform 64 comparisons and multiply the selected elementary words in X-before-Z order. In these coordinates the signed law is

$$
(x,z,s)(u,v,t)=(x+u,z+v,s+t+z\cdot u),\qquad
(x,z,s)^{-1}=(x,z,s+x\cdot z).
$$

These are real signed words over a finite presentation. No metric on amplitudes or probability is needed. Let $q=x\cdot z$. Its polar is $B$. All eight roots have $q=1$, while the five actors $H=(36,96,67,99,100)$, ordered ABCDE, have $q=0$.

1. The positive pair at 0 and 1 retains both roots. `produce(p0,p1)` yields grade 3 on both banks. The ordered representative is the right product of those parents.
2. Slot 6 holds 64. Its comparison against 3 is zero. `produce(junction,p6)` yields **zero**, and `turn(p6,junction)` yields **3**. `other(junction,p6)` gives **67**. A write to the same bound child requires the separate permission described below. Its signed forward rule is right multiplication by the held 64. Undo uses the inverse. Since the lift of 64 squares to minus one, repeating the forward word gives the right grade and the wrong signed child.
3. Use these five positive (actor, recipient) turns. All indices are zero based.

| Bank | In order | Occupied grades after installation | ABCDE slots |
|---|---|---|---|
| E | 85, 01, 51, 12, 26 | 1,96,100,8,16,99,36,128,67 | 6,1,8,5,2 |
| U | 85, 53, 36, 01, 51 | 14,96,11,100,16,99,36,128,67 | 6,1,8,5,3 |

The new address 8 exists literally in Rust. In `.obl` its logical contents are profiles and words. The first dependency is on 0,1,8. For its indicator $k$, Origin's invariant is $D=|k|+\sum_{i<j}k_i k_j B(v_i,v_j)$ mod two. A target addition $i\to j$ changes the dependence by $k_i\gets k_i+k_j$. Equivalently $D=\sum k_i(1+q(v_i))$ by polarization of the zero relation. Hence the jump is $k_j(1+B(v_i,v_j))$. Here the silent update at 8 changes zero to one. Positive installation preserves it. This distinguishes a supported write from calculating an unrelated 67 elsewhere.

### Why seven in and seven out

Use the [pinned separated menu](pins/EIGHT-TO-GATE-20270101.md). A positive birth and positive writes among $q=1$ residents preserve that class. With at most six successes and one mandatory birth, all five writes must each gain a new H, beginning with the sole silent write. Subsequent gains cannot overwrite an H already gained. Each needs a distinct old $q=1$ target in $\langle H\rangle$, since the actor has to be in H by polarization and the sum is again in H. Four such targets must remain after the silent write. The [Lean census](lean/Price.lean), [Rust census](audit/audit.log) and [joint replay](pins/eight-to-gate-results-20270101.json) give the following exhaustive counts, allowing the silent target to be a parent or the child on the support.

| Bank | Positive births | Supported silent choices | Immediate H with two remaining | With three | With four or more |
|---|---:|---:|---:|---:|---:|
| E | 12 | 120 | 10 | 4 | 0 |
| U | 20 | 136 | 8 | 5 | 0 |

Reversal gives the same lower bound for a separated close. The nine-role rank requirement is also sharp. Five actors span only four dimensions, so eight simultaneous grades containing those five have rank at most seven.

![The dependence crosses at the silent write](visual/opening.svg)

## 3. A native eight-port Graph for the actual gate

The interpreter accepts named original ports for a Graph turn. A generated grade as actor fails [the checker](native/Cast.obl). The following construction uses only legal named calls. It implements the observable action on the requested comparisons and grades. It gives no new physical rights over X, C or the witness.

**Common-shift theorem.** Let $z$ be perpendicular to H, X and the held parity resident. Replace actors $a_i$ by $u_i=a_i+z$. Suppose the encoded actors and X lie in an available basis and there is a linear probe $B(d,-)$ with value one on every $u_i$ and $z$, zero on X. Keep the actual encoded target $y=x+bz$, initialized at X with $b=0$. Then $B(y,u_i)=B(x,a_i)$ along every word. Indeed $x$ stays in $X+\langle H\rangle$ and $z$ is orthogonal to all these terms. A hit adds $u_i$, toggling $b$, while a miss changes neither. Thus $b=B(d,y)$ throughout. There is no free chronological parity register.

The decoder uses native profile turns $T_a(v)=v+B(a,v)a$. Form $f=T_d(y)$. As $B(z,y)=0$ and $B(z,d)=1$, $f+T_z(f)=bz$. Hence

$$x=y+f+T_z(f).$$

The compiler builds $z$ as the sum of the five encoded actors. Their unshifted sum is zero. It recovers all five true actors and the full installed grade list with XORs. The two remaining outsiders use $y_0$ and $y_1+y_2+y_3+y_4$ on E, or $y_0+y_1+y_3$ and $y_2+y_4$ on U, where subscripts now denote the eight encoded slots.

| Bank | Positive preparation | Encoded bank | ABCDE addresses | d |
|---|---|---|---|---|
| E | 01, 13, 43, 36, 62, 21, 15 | 1,92,95,27,16,124,91,128 | 3,2,5,1,6 | 94 from 0+2 |
| U | 10, 42, 26, 63, 30, 35 | 95,13,27,92,16,124,91,128 | 2,0,5,3,6 | 97 from 1+4+5 |

Both have $z=63$. The decoder is checked on all 32 encoded states times five letters per bank, including the inactive row. These setup lengths are **minimal in the declared class** of positive-only preparation from the original eight with a single perpendicular shift, 16 and 128 retained in the result, and five encoded actors. Since every available grade has $q=1$, the shift has $q=1$. Enumerating all 256 grades leaves only 63,134,185. [The search](structure.py) drops order for a lower bound, tries every ordered positive pair, and prunes when the number of missing required grades exceeds remaining writes. With equality every next write must add a missing grade without losing one. No order-free solution exists through six writes on E or five on U, even before requiring specific addresses or a decoder. The table attains both bounds. This is a different cost from the logical seven-action entry.

**Coupling and its limit.** Every Graph call uses the previous Graph. A matching profile turn uses the current two rail values. In both calculations adding the actor to a hit recipient adds its row and column to the recipient row and column, so induction gives the Gram invariant. The native decoder feeds the next true comparison. Its result must equal the separately applied true profile turn. Both comparisons must agree before their conjunction selects the signed factor. The independent replay checks every emitted Graph row against every live rail and the rank. The language offers no direct `compare(Graph,port)`. Omitting only a positive Graph update can leave the native packet unchanged while violating this invariant. [BrokenGraph](native/BrokenGraph.obl) exhibits exactly that. The occupied service closes this program-level separation by reading the Graph and checking the live profile before it advances. It still relies on custody.

![Moving target and the encoded rail](visual/gate.svg)

## 4. Histories, signs and restoration

The target X starts at 128 with hit row $(1,0,1,0,0)$. Every hit toggles the four other entries. Nonzero even rows alternate weight two and four, so a closed path has even length. Each actor then occurs evenly. Four distinct first hits force at least eight hits for a return. In the larger menu the multiplicities are prescribed. E is requested fifth, succeeds zero times and contributes no factor.

| Successful word | Target sequence including the attempted E | Order sign |
|---|---|---|
| ABCDDABC | 128,164,196,135,228,228,135,163,195,128 | − |
| ABCDDCBA | 128,164,196,135,228,228,135,196,164,128 | + |

At E the alternative A compares silently as well. The 16 histories with distinct first four have eight of each sign. For all 44 there are 28 plus and 16 minus. The refusal grade is 228 on 16, 128 on four, and 160,163,196,199 on six each. Knowing the counts gives no probability. Two comparisons to resident 16 after successes two and six predict sign on the 16. That formula fails on **20 of the 44**. Four A,B readings at these same two cuts identify the 16. They still give only 16 codes on the broad family. Full history needs four or six bits respectively, given the bank and language. This compiler has a supplied word.

For all 44, retain one predictor bit $p$ initialized to zero. Toggle it on accepted C,D,E by the incoming comparison with $A+D,A+E,A+C$ respectively. For the proof, pack the row $r$ with A low. Actor parity mask $m=r\oplus5\oplus31[|r|=4]$ toggles precisely the accepted actor. Put $F(r)=[r\in\{20,30\}]$. On a step at $i$ the change of $p+F(r)$ equals the hit bit times the parity of old mask positions above $i$. This follows by the [75-transition check](evidence/structure.log). Thus it counts the swaps to sorted order. Since $F(5)=0$ and all actor squares are positive, at closure $p$ is the faithful sign. A transient sign fault does not change a single one of these comparisons.

**Terminal interface.** While 128 and 36 are still the initial gate versions, bind the ordered positive child $W=XA$ of grade 164. Retain it independently even when the first hit also produces 164. For returned $X'=(-1)^\theta X$ and unchanged A, $W^{-1}X'A=(-1)^\theta$. With independent drifts of A or W their bits XOR into this answer. Reverse the birth order and it is negated. Rebuild W from the terminal parents and the answer is always positive.

At nine roles, the high grade bit, also $B(104,-)$, is one precisely on X. Twisting signs by this linear functional commutes with products and inverses, and fixes all central words. It negates exactly X in the final nine. Hence even every current invariant product and every deterministic postprocessing gives identical observations on opposite returns. [Lean](lean/Observer.lean) proves this by induction on expressions. The independent W breaks the symmetry with a three-term relation. **Ten usable roles and one read are sharp for this terminal-only menu.**

**Temporal interface.** Retain a calibrated section sign of X, measure the returned sign in that same chart and XOR. This uses nine simultaneous roles and two observations. One uncalibrated endpoint cannot distinguish the two orientations. Both machines repair the measured sign, preserve the output separately, and close W where present. The direct repair multiplies by a selected central unit. The alternative legal H-only word ABCABC has three swaps, returns to grade 128, and reverses sign. No shorter negative return exists by [exhaustion](lean/Price.lean). Rust tests both. The native main circuit uses the central repair. Reverse the five installed products with the held inverses, invert the silent shear and discharge 3 against the **current ordered** parents. The eight original grades and signed representatives return. An uncorrected target can pass child discharge, as [Origin 70](pins/REPORT-70.md) predicts. The separate root-sign audit catches it.

![Held witness, calibrated samples and signed transport](visual/words.svg)

## 5. How much of W has to be stored?

There are two distinct ways to hold it implicitly. Both retain signed information. One stores coordinates of an occupied relation. The other needs extra access at every update.

### A. Coordinate record, including the missing central bit

Take the eight independent current pivots $v_j$, with signs $s_j$ in the fixed section. For either additional role use a mask $c$ and residual $d$ such that its grade is $\sum c_j v_j$ and its section sign is $d+c\cdot s$. A product of pivot parents starts with the two parent indices and the section multiplication fee. Suppose pivot $j$ is updated using an actor with record $(a,e)$ and $a_j=0$. This last condition is exactly independence after the pivot change. Let $\gamma$ be the new pivot sign XOR both old operand signs, including inverse fees and any injected sign. For every held record use

$$
c'=c+c_j a,\qquad d'=d+c_j(e+\gamma).
$$

Substitution into the two decoding equations cancels the change. For an updated nonpivot recipient simply add the actor mask and XOR $e+\gamma$ into its residual. A pure sign repair of pivot $j$ toggles $d$ on each record using that pivot. At the terminal cut compare the held and fresh product masks, then XOR their residuals. The result agrees with the explicit W. [Packed Rust](audit/packed.rs) checks every occupant at every transformation against the full bank, with eight pivots sufficient for these paths. A path with $a_j=1$ requires a basis change or a different representation. The masks encode values. They do not implement occupied incidences or provenance.

### B. One running sign with two live versions

Let $G_t$ be the expected signed factor for the issued request, identity on refusal. Let the true outgoing word be $X_{t+1}=(-1)^{e_t}X_tG_t$. Consume the opening relation $(X_0 A)^{-1}W=1$. Initialize $L_0=1$ and on every handoff form

$$
D_t=X_{t+1}^{-1}X_tG_t,\qquad L_{t+1}=L_tD_t.
$$

The local defect is exactly $(-1)^{e_t}$. For the faithful ordered product $F_t$, induction yields $X_t=X_0 F_t L_t$. Thus the original ordered witness is exactly

$$
W=X_t L_t F_t^{-1} A.
$$

At a closed gate $F_t^{-1}=(-1)^p$. At earlier cuts the parity mask and section correction of §4 recover the ordered product with stable representatives. The [native implementation](native/EABCDDABC_implicit.obl) reconstructs at the **terminal** cut and then uses the ordinary relative read. It never calls back to a saved initial X or W for that calculation. [Lean](lean/Implicit.lean) proves the transport theorem for arbitrary finite lists satisfying the clean-return hypothesis. [The separate rail proof](railproof/README.md) proves the decoder and hit correspondence along arbitrary finite axis words.

The abstract central accumulator takes one bit. The emitted program represents it as a full word, retains its declarations, and spends nine old/new/factor observations. This is **more access** than a terminal-only measurement. Reconstructing old X as $X_{t+1}G_t^{-1}$ forces every defect to be zero. A negation shared by both the predictor factor and the actual use evades this monitor. A flip **after** the final handoff and before the read is caught by the independently held W and the calibrated temporal pair. It fools the streaming witness, which rebuilds a correspondingly wrong W and leaves the root negated. [The gap controls](evidence/controls.log) catch that residual with the separate absolute check. This is the exact custody interval the substitution requires.

### Joint lower bound

Fix either bank and any of the 44 legal words. Let $u$ be an unknown entering target orientation. Use one hidden negation of the first selected factor when $u=1$. The two signs cancel in the product, so every subsequent bare state agrees, including the signed nine just after four hits. Independently leave the silent request pending or commit it, bit $c$. The bare bank, Gram matrix and grade versions are **identical in all four worlds**. The required suffix permission is $c$. After serving any still pending E, the required relative sign is $p+u$ and restoration must respect that original orientation. These are four distinct response classes over one bare checkpoint. Any additional record injects these four classes, so at least **two bits** are required. The consumed distinction and one retained orientation or transported defect attain this bound given the declared access. The predictor is fixed by the word here. One may encode the consumed bit inside a controller state. It cannot be silently supplied by a time index.

This proof prices **information** in that cut, not a protected memory technology. In the calibrated positive-root native fixtures $u$ is fixed, so this particular joint lower bound needs the enlarged uncertainty family. [Rust](audit/service.rs) constructs the four cases for each of 88 bank/word pairs. [Lean](lean/Commit.lean) proves cancellation, injectivity, one-bit impossibility and sufficiency.

![The small and full history families](visual/fibre.svg)

## 6. The exact physical obstruction

Write $O(h)$ for everything actually delivered about a history and $P(h)$ for genuine completion of the designated interaction. A perfect decoder exists exactly if $P$ is constant on each fibre of $O$. Necessity follows by applying the same decoder to equal observations. Sufficiency follows by reporting the common predicate on each attained fibre. For a merely sound authorization rule the largest acceptable set consists of fibres wholly inside $P$. Such a rule can block forever. A nonblocking protocol additionally needs an available safe return at each demanded configuration. This specializes [Origin 69](pins/REPORT-69.md).

At 228, $B(100,228)=B(36,228)=0$. Omitting E, using silent A, and issuing E all preserve the entire signed and grade bank, including W. Every true miss in the 44 has this omission collision, regardless of the alternative actor. Substitution of an equal signed copy is a collision even on positive steps. The bare transition returns no privileged occurrence record. Equal observations remain equal under arbitrary subsequent deterministic operations, including Force calculations on those observations. Source bytes, program-counter motion and a trusted reply list would each add an observation. Merely writing the expected zero, or reading the tape of issued instructions, cannot prove delivery.

[Six actual counterprograms](controls.py) against the E negative path have identical **complete declared native values**. They omit the attempted contact, use another miss, duplicate it, substitute another equal profile, read an old target with the same guard, or remove only the Graph contact. Their sources and source hashes differ. The old target here need only give the same zero. Four of the 44 histories actually return to **grade 128** before E, so even requiring full grade equality with that old version fails there. A controller that sees the same owner, address, revision, value and response in two physical realizations cannot tell which source participated.

**Smallest extra distinction.** With a fixed commissioned pair, one outstanding request and one opportunity, at least two successor classes are necessary. Pending and consumed suffice if, and only if, the successful transition can arise only from the actual designated comparison, and that comparison can deliver it. The bit can be an exclusive change in eligibility. An implementation has to protect this fact. No number of freely copied labels suffices when a replacement can copy every delivered fact. With no attempted issue, pending remains pending. There is no finite waiting rule in this model that turns silence into a certified omission.

For an already authentic callback stream there is a second price. XOR handles a single opportunity and detects odd multiplicity. Without exclusivity a duplicate problem remains. An irreversible saturating counter needs three states for exactly one over arbitrary length. A reversible recognizer valid through length $N\ge2$ needs exactly $N$ states. Equality of states at $0\le i<j<N$ lets us cancel $i$ applications by injectivity, then append one, confusing one with $j-i+1$. Rotation modulo N attains the bound since zero and N both reject. Thus a finite reversible record cannot decide unbounded exactly-once multiplicity. [Lean proof](lean/Commit.lean). A test of the current count does not supply an end-of-stream event.

![Failure and conditional repair of a silent comparison](visual/receipt.svg)

## 7. Smallest operational change for this experiment

No new dictionary symbol is needed to express the calculations. To execute the literal occupied contract the implementation must additionally authorize the following effects. These are semantic requirements for the declared menu, not a uniqueness claim about an instruction set.

| Effect | What the present operations compute | What the occupied interface grants |
|---|---|---|
| Positive retain and close | `produce` and ordered `enact` | Attach a writable child at the occupied pair without consuming the parents. Close only against the same current signed relation. One attachment for J, another for terminal W |
| Supported silent write | `other` and signed right product or inverse | Replace that same J at 3 or 67 with held 64. Restricted to the certified support. Update the actual incidences |
| Version handoff | `compare`, `turn` and signed masks | Exclusive current actor and target, live Graph agreement, consume the one pending request atomically even on zero, advance only its proper successor |
| Signed evidence | Formal `enact` products and sign | Continuous independent W and a relative read, or two calibrated samples, or protected edge checks. The physical lift and read are supplied |
| Repair and discharge | Selected central multiplication, or legal H turns | Authority to apply the correction, reverse the same occupations and release the two children |

In [Rust](audit/service.rs), only a matching live call with the prescribed guard can advance the private demand. A miss changes step 4 to 5 while grade versions remain fixed. The suffix cannot skip ahead. Wrong owners, stale revisions, another silent actor and resubmission fail. A replacement carrying the complete trusted representation remains invisible. This solves the finite protocol **inside** an exclusive transaction. It does not derive that transaction from the gate.

**A native use of the extra bit.** [Delivered](native/EABCDDABC_bound.obl) and [pending](native/EABCDDABC_pending.obl) use the two profiles $0,D$ as the response alphabet, with $D=99$, $C=67$. The experiment sets `delivered` explicitly. The observed miss is computed from the actual target difference, zero or E, converted to zero or D with $T_{D+E}$, and complemented with D. To AND two such bits $u,v$, put $s=T_{D+C}(v)$ and return $s+T_u(s)$. Because $B(D,C)=1$, this equals D precisely for two true inputs. AND delivery with miss, consume pending and show a second grant is zero. Transport the resulting profile to any actor $a\ne D$ by $T_{D+a}$, or leave it alone for D. Every suffix operation now uses that selected profile in an actual profile turn and its hit to select a signed multiplication. Zero holds the target still. The Graph in this supplementary experiment ends at E. The four suffix effects are conditional calculations on profiles and signed words, with a fixed instruction stream. They cannot dynamically rename Graph ports, force a callback or schedule themselves.

The [resource ledger](COST.md) separates the response from the underlying observation, the model from the literal processor, and the returned answer from reset. The [replay](REPLAY.md) includes the altered sources, formal statements, interface tests and fresh interpreter build.

