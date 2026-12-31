# Independent program B · Calling a generated reference

[Body emitter](consumer.py) · [First installation](consumer/Sample0.obl) · [Second installation](consumer/Sample1.obl) · [Linked calls](consumer/TwoHop1.obl) · [Exact undo lemma](consumer/Ticket.lean)

## 1. The handoff

The only argument of `body()` in the emitted language is a generated profile called `handle`. The Python emitter has **no arguments**. B sees none of the producing program, its packet, private command, control state, execution history or computed address pins. It does see an installation with the fixed names `p1,t1,...,t63`. All new bindings have prefix `cb`. The fragment produces three ordinary profiles ready for further operations, plus terminal readings of actual named lines.

Use adjacent binary pairing on six disclosed coordinates and a perpendicular pair $e=64,f=128$, with $B(e,f)=1$. Name `p1` represents $f$. The actual slots `t_i` have profiles $t_i=i+b_i e$ for private bits $b_i$. The seven low names have $\bigoplus_{i=1}^7 b_i=1$. Their sum is $e$. This supplies one calibration equation, leaving 62 independent bits in this installation. It does not require quadratic roles. The sample matrices differ only in the two symmetric reader incidences of site 15. Both inputs generate the same handle, and all 63 by 63 site pairings agree. Reading the private incidence is permitted during service. A caller allowed to inspect the full matrix beforehand would already know the secret. Confidentiality is outside this model.

The handoff is $h=J+\delta e$ for $0\le J<64$. The sender can choose either lift. Off is $J=0$. A direct aperture onto $h$ is a genuine input slot. For fixed installation the 64 classes are distinguishable by the active-site indicator including all-off, hence six logical bits are necessary and sufficient for this reference interface. Physical storage of the arbitrary submitted lift requires both values when exact lift recovery is demanded. A generated reference has meaning relative to the wiring. No distinguished expression or actor follows it unless supplied.

## 2. One-hot routing

For the axis paired with bit $k$, let $p$ be its actual tag. The two turns $T_p h+T_{p+e} h$ give bit $k$ times $e$. This works for any $b_p$ and either lift of $h$. A bit $x$ travels as $xe$. Convert it to $xf$ via $T_{e+f}$, and multiply two bits via $T_{xe}(yf)+yf=xye$.

Decode each three-bit half into seven nonzero indicators. Compute $xy$, then obtain the three indicators for nonzero low two-bit choices by XOR. Multiply each by $z$, subtract it from the corresponding low choice for the zero-$z$ branch and get the final $00z$ indicator by elimination from $z$. This takes four products per half. Cross the seven nonzero indicators of each half. Recover zero-half boundary rows by XOR subtraction using their known margins. The 63 resulting masks are `cbSelecti` equal to $[J=i]e$.

**Exact scalar product price.** This uses $4+4+7\cdot7=57$ products. On all 64 inputs the 63 indicator functions and the constant one are linearly independent by evaluation at zero and then at each nonzero input. Six coordinates and the constant span dimension at most seven. Free affine operations cannot increase it, while each single binary product can increase it by at most one. Thus 57 is optimal in this scalar XOR/product model for simultaneous indicators. It gives no lower bound of 57 for general vector instructions or a different requested output.

## 3. Actual response and nominal continuation

Define $R(w)=T_{e+f}(T_f w+w)$ on $e^\perp$. Then $R(i+b e)=b e$. Let $y_i$ be the least numeric basis axis hitting $i$. A fixed actor $f+y_i$ is prepared via $f+t_{y_i}+R(t_{y_i})$. At every site issue

$$s_i=[J=i]e,\qquad g_i=T_{f+y_i}s_i+s_i+T_{e+f}s_i=[J=i]y_i.$$

Apply $T_{g_i}$ to the actual named tag once and again. Only site $J$ changes in the first pass and it is restored in the second. With the restored site as actor the response $T_{t_i}g_i+g_i$ is $[J=i]t_i$. Sum all returns to form `cbTag`. Apply $R$ to obtain `cbReply`, and add the tag, reply and all pulses to obtain `cbNext`. Thus the outputs are the selected profile, its one private bit times $e$ and the pure next reference $J+y_J$. Off gives three zeros. The schedule does not use the answer to choose which instruction is next. The local versions are single-assignment expressions over the original named slots.

In parallel B literally constructs both lines $i\to y_i$ and $y_i\to i+y_i$ with genuine installed names and issues `compose`. The three names are distinct and all three relevant geometric comparisons hit. Let the 63 outer lines form one case list. For each fixed real name $k$, the interpreter's Port versus line-case comparison returns **endpoint incidence by identity**. B uses `change` with the vector of request masks to produce

$$\text{cbAt}_k[i]=[J=i]\,[k=i\ \text{or}\ k=i+y_i].$$

These are selected observations of actual nominal compositions. All candidate line operations are statically legal and run. The profile `cbNext` continues through its own geometric computation. It does not arise by casting the terminal incidence bits to profiles. [Aliases.obl](consumer/Aliases.obl) proves the gap with two profile-identical junctions. One composes and one fails. A shared name really matters. [Cast](consumer/Cast.obl.reject) fails the historical checker on passing the exact returned profile to `line`.

**Finite continuation law.** For each candidate let a total, pure installed expression produce a profile $w_i$. This family can be compiled into a single returned profile. For the general case take $ke=T_e w_i+w_i$, $kf=T_{e+f}(ke)$ and $v=w_i+kf$, so $v\in e^\perp$. For $s_i=se$ the expression

$$T_{v+f}s_i+s_i+T_{e+f}s_i+T_{e+f}(T_{s_i}(kf)+kf)=s w_i$$

costs six turns and seven sums including preparation above. Sum these results across the installed family. This handles output-dependent reuse while preserving the received reference. Reading-valued results can instead be masked in their own sort. A line-valued continuation can retain a reference to a preinstalled family and defer elimination to a later observer. Every candidate must be safe to evaluate or be statically replaced by its refusal result. No equation makes an illegal branch safe to evaluate or removes the external effects of issuing 63 calls. A mutually exclusive physical write can use $T_{s w_i}$ on the recipient when the update is a turn. The compiler still has to issue every addressed opportunity.

## 4. What survives reuse

[TwoHop1](consumer/TwoHop1.obl) and [TwoHop2](consumer/TwoHop2.obl) feed a second instance directly from `cbNext`. The second call uses fresh local names and the same installed bank. The first call obtains a one-bit ticket from actual return lanes. It groups the returns with $y_i=2,8,32$ separately and extracts their incidence against that partner. The XOR of the three bits records whether the least nonzero two-bit block of the original index was 01. The only old wires referenced beyond this cut are `cbNext` and `ticket`. Old assignments still occupy the interpreter transcript.

In increasing bit-pair order, write each two-bit block in the usual binary notation. The update $F(i)=i+y_i$ acts on the lowest nonzero block alone and sends 01 to 11, 10 to 11, and 11 to 10. Off stays off. There are 21 triples. Distinct sources 1 and 2 therefore give the same next reference 3 and in the samples the same private reply. At least one more bit is necessary for recovering the source from that next reference alone. For $z=F(i)$, the second call gives $F(z)$. With a zero ticket this is the old source. With a one ticket replace $y_z$ by its adjacent partner. The program computes this exchange of basis coordinates by three turns using the paired axis sums and masks the correction by the ticket. It recovers the original low six coordinates in either case.

For every positive fixed call depth **one bit still suffices**, because $F^3=F$. Recover the first successor by applying $F$ another $n-1$ times after $n$ calls, then use the same ticket. [Lean](consumer/Ticket.lean) checks the finite base and proves this for arbitrary positive depth with the matching one-versus-two source obstruction. This argument assumes a supplied or retained depth. For unknown elapsed length $0\le n\le H$, exact recovery of both source and length from the final name instead has worst fibre $1+H+\lceil H/2\rceil$. A terminal 11 has two sources at odd depths and one at even depths. Terminal 10 reverses these counts, 01 has only the zero-depth source, and off has $H+1$. Numbering the alternatives within each terminal fibre attains the corresponding ceiling logarithm for offline storage. This does not supply a self-running clock or an online implementation of this offline index.

These lower bounds describe cuts where earlier names and other revealing observations are absent. If the receiver keeps the original nominal column, it already has the source index. Exact restoration of an arbitrary independent lift $\delta$ from the next pure coordinate requires retaining its bit too. On a different response bank, old private replies may need separate records.

**Authentication limit.** [Bypass](consumer/Bypass.obl) replaces both turns on site 15 by identity copies. Its final returned profile, reply, successor, nominal reads and final site slots match Sample1. Its active tap differs. [NoReturn](consumer/NoReturn.obl) retains the two site turns but drops the response. The nominal endpoint column is still right and the returned tag is wrong. These are different counterfactual programs. An observer seeing only terminal answers cannot certify the issuer or authenticate the actual history. A ticket is evidence only relative to a trusted acquisition path. It is not a cryptographic credential.

## 5. Bill and replay

| B stage | Turns | Profile sums |
|---|---:|---:|
| Seed and common actor | 0 | 7 |
| Disclose handle coordinates | 12 | 12 |
| Produce the indicators | 68 | 171 |
| Arm six keys | 12 | 18 |
| Contact, restoration and return | 315 | 189 |
| Three profile outputs | 2 | 127 |
| Total | 409 | 524 |

The fragment occupies 32,553 ASCII bytes with 618 bindings. Add 126 line formations, 63 compositions, 64 vector comparisons and 63 vector products, each vector spanning 63 sites. This produces 4,032 readout bits (including the 63 live indicators), plus three profile outputs. These measurements deliberately expose every possible nominal endpoint. The measurement panel is optional when only the three output profiles are requested.

For a conservative first-assignment reservation, keep 64 named inputs, one incoming handle, 933 intermediate and output profiles, 189 lines of two six-bit names and 127 vectors of 63 bits. That is $998\cdot8+189\cdot12+127\cdot63=18,253$ bits, including every nested result. Two cases are represented by lists of slot addresses in the program. The table itself takes 4,096 explicit input bits or 2,016 off-diagonal bits. It is static data, subject to the calibration constraints. Reserve separate target and selector access at the installed sites. A sufficient unrolled controller has 1,251 primitive or case instructions, seven opcodes and 11-bit addresses for the 1,316 possible records including the two case descriptors. Three indices and an opcode per instruction plus the 126 case indices take 46,422 ROM bits and an 11-bit position counter through halt. This counts a vector primitive as one instruction with 63 lane operations. It assumes direct addressing and charges the control structure separately from the source text. No local-wire or device-area optimum is claimed. All 933 profile results are retained on this accounting. The two site turns restore the recipients, not the other allocated work.

The standalone sample's pin and handle preparation adds 12 turns and 32 sums. Its audit compares eight independent probes against 320 profile slots. The second call adds the same B price, six turns and 26 sums for ticket acquisition, five turns and nine sums for inverse correction. Each linked example has 841 turns, 1,115 sums, 252 named lines, 126 compositions, 126 vector products and 136 comparisons including eight audit vectors. The old inputs and internal variables remain priced as retained first-assignment storage. Both calls are explicitly wired and triggered.

Run from the study root with the unchanged staged executable in `$obl`.

```sh
python3 -B consumer/check.py "$obl" | diff -u consumer/results.log -
python3 -B consumer/reuse.py "$obl" | diff -u consumer/reuse.log -
(cd consumer && lean -DwarningAsError=true Ticket.lean | diff -u ticket.log -)
```

Use `set -eo pipefail` in Bash to propagate either failure. Passing a dash instead of the executable reproduces sources and expected checks only. [First replay](consumer/results.log) checks all 64 addresses, both private settings and both handle lifts, adjusting one companion when the seed needs it. [Linked replay](consumer/reuse.log) checks all 64 initial names and verifies the count formula through horizon 63. The compiler, wiring, trusted trigger and actual event acquisition are outside the Lean arithmetic proof.
