# Installation, trust and costs

[Report](REPORT-15.md) · [Resource output](evidence/resources.log) · [Guard instruction map](evidence/guard.json) · [Gate proofs](Capture.lean) · [Reproduction](REPLAY.md)

## 1 · Three executable contracts

**Base** is the instrument in the atlas. A fixed schedule selects one installed tap block per scalar. The same block binds the geometric sum, local change monitor and response register. Time is the protected position in the transcript. The value line works even if the local turn is bypassed. The guard checks separately whether the turn took place.

**Tagged** adds a two-rail phase counter and licenses each scalar write by an actual observed change. **Guarded** additionally disconnects the monitor from the call's choice of target. Its bank always observes *all three* installed sites, with the same three coefficients in the same order. This is the preferred installation. No command, site label from the caller or desired response is an input to this bank. It consumes the six local snapshots per opportunity internally. The ten scalar outputs are unchanged on successful runs.

The historical evaluator uses immutable named ports and expressions. A pulse means a native `turn` producing the next value of the corresponding live register. A physical realization binds each successive version of a slot to the same writable location, with source reads before target write. The programs supply exact operand routes. They do not turn a generated profile into a new named Port, provision a tamper-proof laboratory, or make immutable input declarations disappear. In particular, an observer of the model comparison matrix can learn the initial state and private bit. Private here means independently supplied by the installed respondent with no input wire to the requester for the answer. It is a data-flow contract.

## 2 · Native arithmetic and activation

Registers carry $v=(x,y)\in\mathbb F_2^4\times\mathbb F_2^4$ with $x$ in the low nibble. Use $B(v,w)=x_v\cdot y_w+y_v\cdot x_w$. The 33 declared names have their full comparison table in this form. The eight dual-axis tests distinguish all 256 profiles. `other(a,z)` writes $z+a$ and `turn(a,z)` writes $z+B(a,z)a$. Both undo themselves for unchanged distinct source, since $B(a,a)=0$. A bit rail is zero or $E=1$. The loader isolates each bit of the count register by turning with the dual axis, cancelling the old register and transporting the axis to $E$ by fixed turns. It then uses inverse transports to clear the old count register. This is reversible conversion with no lossy mask under the five-bit promise.

For a controlled XOR on rails $x,y,z$, turn $y$ with 17 to put it on the dual axis, XOR it into $z$, turn it by $x$, XOR it again into $z$, and reverse the two turns on $y$. The net change is $xyE$. For addition let $a,b,c$ be the addend, target and incoming carry bits. Form $u=b\oplus a$, $v=c\oplus a$, and replace $a$ by $a\oplus uv$, the outgoing majority. After using the carry, undo the product and recover $c$ and $u\oplus c$. The high bit discards no unknown input because the map is modular addition with an unchanged source. [Lean](Capture.lean) checks these truth tables. A width $w>1$ addition uses $16(w-1)+2$ instructions plus twice the number of copied source rails, with $w+1$ temporary slots. Subtraction reverses the same sequence.

## 3 · Capturing identity and time

The installed tap profiles are $1,1+2b,3$. The private bit $b$ is free. On a reading at phase $p=t-1$ the tagged actor is $a_p=17+64p$. The counter starts at zero. Between ticks XOR the low rail into the high rail, then flip the low rail. Its reverse is included in the trajectory cleanup. The primary actor uses $p=0$ throughout. For either permitted profile $r$, $q(a_p)=1$ and $B(a_p,r)=1$, so the intermediate recipient is $r+a_p$ and the return turn restores $r$. Bit 4 of the actual difference is one. A suppressed change has zero difference. The response probe turns the dual axis 32 by the pre-pulse recipient, cancels the axis and reads bit 1. This is the site's own $x_1$, copied to the reply rail only under the observed change. The temporary preimage is uncomputed after restoration.

Use the [Blueprint 14 bank](../blueprint-sparse/lean/Field.lean) with polynomial $z^6+z+1$ and $\alpha_k=k$. Each tap projects the upper nibble $Y$ as $(Y,kY)$, packed low four then high six bits. XOR before and during the change gives the code of the difference by linearity. With exactly one active installed slot $k$, Guarded's sum is the same single-site code because all other terms cancel. It is zero on an uninstalled copy. For issued pulses $Y=1+4p$. The low two coefficients of $kY$ are exactly $k$ because the second coefficient of $Y$ is zero and no degree reaches six. Therefore bits 2 through 5 of the packed receipt equal $p+4k$. [Capture.lean](Capture.lean) checks this including the actual private response, all three sites, both profiles and all four phases. The ten scheduled tagged codes are

`17 33 49 / 85 165 / 153 297 441 / 221 429`.

A separate symbol for idle and ten possible site-phase pairs require four bits in an isolated unslotted event. The projection above attains that restricted bound. With a trusted time slot, the three site codes and idle fit in two bits. Ten retained bits per slot here preserve the older bank format. The 63-site lower bound of Blueprint 14 does not apply. The two continuation opportunities use untagged actor 17 gated by the live command and share a separate receipt. No scalar is acquired there.

A two-bit modular counter per reading increments on each detected local change. The fixed validation circuit tests all ten identities and all ten counts for exact equality with the issued schedule and one hit per slot. Counters guard against duplicated whole windows, even when repeated XOR cancels. Five identical writes could impersonate one under these modular counters. Neither arbitrary rewrites nor arbitrary multiplicity are covered.

## 4 · What the negative controls establish

Every row in the first table uses II at the second opportunity. Both possible scalar readings are zero. All ten numerators, the final PairFold table and the restored tap profiles agree across these runs. The guard is checked *before* discharge. All programs, including refused ones, run their own inverse.

|Program|Value|ID|Hits|Reply|Pass|Next site|
|---|---:|---:|---:|---:|---|---:|
|II|0|33|1|1|yes|2|
|Omit|0|0|0|0|no|0|
|Substitute|0|17|1|0|no|0|
|Bypass|0|0|0|0|no|0|
|Duplicate|0|0|2|0|no|0|
|Shadow|0|33|1|1|yes|2|

Omission and a bypass of the pulse with the value line intact are indistinguishable here. The untrusted Shadow control redirects the local monitor too. It changes only an equal copy of the intended site and passes every local test. Thus any verifier restricted to these returned fields must treat the two executions alike.

|Program|Changed condition at tick 1, tap 2|Value|ID|Hits|Reply|Next site|
|---|---|---:|---:|---:|---:|---:|
|Tagged|Base, normal phase|11|33|1|1|2|
|Shift|same, pulse encoded phase 1|11|165|1|1|0|
|Mute|actual pulse disabled|0|0|0|0|0|
|Guarded|II, taps 1 and 2 both have profile 1|0|33|1|0|1|
|Rewire|activate site 1 with the same profile|0|17|1|0|0|
|Decoy|activate an equal local copy only|0|0|1|0|0|

In Decoy the *local* change counter sees a pulse and the fixed bank sees none. Rewire changes identity alone, even with equal replies. The ID distinguishes these cases without learning any new characteristic of the site's value. The accepted path assumes correct placement connecting the fixed tap sum and tag, monitored access at the actual installed locations, exclusive capture buffers, a trusted association between counter advances and mass ticks, and an issued schedule. A rewired value source under a genuine tag, replay of a whole old protected record or a dishonest counter which advances with a forged trajectory is outside that promise. If all accessible wires including the monitor can be rerouted to copies, induction on the deterministic instructions preserves every accessible profile and every comparison. Some trusted distinction between those installations is necessary. Fixed pre/post access is sufficient here.

## 5 · Storage ledger

All indices are inclusive. The profile file reserves entire eight-bit slots even where only a bit is used.

|Slots|Role|
|---|---|
|0–8|Blank and eight stable axes|
|9–11|Installed tap registers|
|12|Reference selector|
|13–117|21 unpacked initial counts, five rails each|
|118–215|Ten unsigned numerators, 98 rails|
|216–315|Ten ten-bit bank records|
|316–335|Ten two-bit counters|
|336–345|Ten reply rails|
|346–405|Ten signed prefix differences, six rails each|
|406–419|Accept, two-bit command, ten-bit continuation ID and one reply|
|420–440 during load|21 raw mass ports, restored on final unload|
|420–429 during execution|Ten calibrated constants in reused space|
|430 onward|Phase, trajectory and local scratch|

The trajectory reserves $21(7+9+11+13)=840$ rails. Primary uses another 28 temporary slots at peak beyond the trajectory region. The tagged machines reserve two phase rails and 46 further slots. These account for the high-water address, including any holes. During load, temporary allocation starts at 441. No step of the inverse exceeds the same width. The working record at the transcript cut is 228 bits (98 + 100 + 20 + 10), with input rails still live there. At delivery it is 302 bits including the redundant 60-bit decoded result and 14 control/continuation bits. Clearing the input frees 105 rails logically. Installation, calibrated constants, program and current control location remain required. No stored preimage rail or trajectory survives success. Failure keeps the input. The immutable evaluator and output audit have their own storage.

|Whole issued operation including undo|Base|Tagged|Guarded|
|---|---:|---:|---:|
|Profile slots|1,298|1,318|1,318|
|Bits if eight per slot|10,384|10,544|10,544|
|Directed operand pairs|8,702|8,829|8,840|
|Forward instructions including load|91,018|97,732|99,924|
|Inverse instructions including unload|91,018|97,732|99,924|
|Total turns|78,612|84,460|86,380|
|Total other operations|103,424|111,004|113,468|
|Total instructions|182,036|195,464|199,848|
|Body assignments|138,239|148,755|150,067|
|Body ASCII bytes|4,796,777|5,176,251|5,262,773|
|Full schedule at 23 bits per command|4,186,828|4,495,672|4,596,504|
|Bank coordinate probes forward|96|96|288|

The 23-bit encoding uses two 11-bit addresses and one operation bit. An 18-bit program counter suffices including halt. A forward-only store with a reversing issuer can halve the command words by charging that direction and stepping logic. The replay files instead use five bytes per command. The pair counts specify addressed connectivity, with one read of the source and read-modify-write of the target per instruction. No nearest-neighbor layout is assumed. One implementation uses an addressed register file with two read ports and one write port. No claim is made about the area or delays of an unprovided physical fabric. A materialized SSA implementation needs separate space for versions, e.g. 150,067 eight-bit body results for Guarded before accounting for audit reads and evaluator overhead.

## 6 · Measurement and restoration costs

All three contracts pay for 33 actual port declarations, 1,089 comparison bits, the blank expression, the fixed law, the choice of two public reference traces and the schedule. The references are compiled as constant or selector-dependent rails. They can be derived from their public preparations. Neither program body nor issued order depends on a secret answer. The installer supplies the comparison matrix. The test harness additionally reads eight coordinates at observation cuts and checks expected results after computation. Those values never feed back into the circuit.

* **Loading.** 1,696 operations, 798 turns, 296 directed routes per direction, including 105 projections of mass bits and their uncomputation. Execution calibration takes 29 XORs, unwound by the inverse.
* **Physical scalar interface.** Three fixed cut placements, ten scheduled writes, no fourth tap. The four tick tables are computed internally. Tap 1 sums one cell, tap 2 three and tap 3 six. There are 28 term occurrences and 18 nontrivial additions for a single evaluation of the ten sums. Base computes each sum and uncomputes it. The tagged versions compute and uncompute the local sample again when clearing the gated copy, totalling four evaluations per scalar in the forward pass. The inverse repeats the same work. No additional independent input sample is assumed. Exact rational counts are supplied by construction. If one substituted an external analog readout, worst-case absolute error strictly below $1/12288$ per scalar would suffice for nearest-grid recovery. No noisy experiment is claimed.
* **Activation.** There are ten issued sampling opportunities and two gated opportunities in the continuation, each with a pulse and return. On success eleven pulses change their targets and eleven return turns restore them. The two turns at the inactive continuation route are still issued. All these operations repeat under reversal. For identity, each pre/mid snapshot probes four coordinates per monitored register. A protected three-site scan uses $12\cdot 2\cdot3\cdot4=288$ forward projections. Each projection has its own uncompute. Local change and private probes are additional, included in the instruction counts. The bank uses fixed XOR wiring for field multiplication, with no field oracle.
* **Guarded computation.** Forward after load costs 29 calibration operations, 33,078 to construct four tables and advance phase, 15,858 for the four groups of reads, 33,078 to uncompute the trajectory, 1,477 to validate, 7,120 to decode, 6,844 to clear the initial counts and 744 to engage the continuation. Reversal costs exactly the same again. [The ledger](evidence/resources.log) is generated from the schedules. Halting before the continuation leaves a complete packet but no new interaction. Progress through a supplied program is an external activation resource.
