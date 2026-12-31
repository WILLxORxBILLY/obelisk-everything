# An independent recipient for polar proofs

[Turn generator](machine.py) · [Lean lemmas](Recipient.lean) · [Literal audit](audit.py) · [Resource ledger](ledger.json) · [Native verifier](native.py) · [Remeasurement](anchor.py) · [Replay](verify.sh)

The caller submits labelled positive equations. The recipient chooses a subsequent private-bit response according to the law they certify. It receives no claimed law, quadratic chart, pivot decomposition, program counter of the sender or elimination advice. It can reject even an entirely true list whose equations do not isolate a law. It needs an independent way to bind the observations to the intended specimen. A separate native experiment obtains that binding by measuring the specimen again.

## Contract and theorem

Over disclosed binary coordinates let $n=2t$, $N=\binom n2$, $m=N-t$. Assume an unknown **nondegenerate alternating** polar law frozen during the required observations. Rank four uses four rows and rank six twelve. Each row has two $n$-bit endpoints, one returned bit and one presence bit. Repetition is permitted on input. The front end admits neither implied positive values in lieu of actual reports nor silent replies treated as absent. An audit after run completion is an external observation.

The input banks are a retained authoritative tape $A$, an untrusted presentation $P$, an ordered binary request $(a,x)$, a stable independently supplied private bit $b$, and two XOR destinations $d,o$. The order is part of this transport format. Let $v$ mean that the two tapes agree bit for bit, all presence and return bits are one, and exactly one admitted law $B$ satisfies those $m$ equations. Define $s=vB(a,x)$ on success and $s=0$ on refusal. Then the fixed word realizes
\[
 (A,P,a,x,b,d,o)\longmapsto(A,P,a,x,b,d+v,o+sb).
\]
On **every** boundary input it restores the site and all work. Executing the inverse restores both initial destinations. Both tapes, both request operands and the private value stay available. Their retention matters because the controls must agree on the way back. To use one bit as a fresh status, provide a blank or remember its previous value. If a third party already took the output, reversing the remaining object cannot by itself recover the old output. Simultaneous private-bit change invalidates this inverse.

If the authenticated law domain is exactly the nondegenerate alternating laws and the recipient must answer **all** future polar requests, uniqueness of the bare equations is necessary. Two rivals differ on a basis pair. With $b=1$ and a common blank destination they require different replies. For one fixed request the weaker exact condition is constancy of its required response on the surviving fibre. A caller restricted to $b=0$ cannot test polar sufficiency through this output. The circuit deliberately implements the stronger reusable-law contract. It does not certify a role chart, identity of historical participants, fidelity to a claimed algorithm or completeness of an event stream.

## How the proof is checked

The recipient itself forms one wedge row for each of the supplied pairs, with entries $u_i v_j+u_j v_i$ in lexicographic upper-triangle order. It requires full row rank. This is necessary for a length-$m$ certificate. Otherwise there is no solution, or the affine solution space has more than $t$ free bits. On the latter cube the Pfaffian has degree at most $t$, so the sum of its values vanishes modulo two, excluding exactly one nonsingular solution. Over the binary field the alternating determinant equals the parity of matching products. In the permutation expansion a permutation and its inverse cancel unless they coincide. Fixed points vanish, and the remaining transpositions contribute the indicated products since bits square to themselves.

The [eliminator](machine.py) has a fixed order, even on singular and malformed inputs. At a row $L=(L_0,L')$ with right hand side $b_0$, compute the one-hot selector $e=(e_0,e')$ for its first set bit. If no pivot exists the final validity output is forced to zero. Otherwise for the arbitrary shorter vector $Y$ put
\[
 d_0=b_0+L'Y,\qquad X=(e'Y,Y)+e d_0 .
\]
When $e_0=1$ this solves for the first coordinate. Otherwise $L_0=0$ and it solves for the selected tail coordinate while placing its free parameter in the first coordinate. Thus this is a bijection onto the first equation's solutions. A later row $R=(R_0,R')$ of value $r$ becomes
\[
 (R'+R_0e'+(R e)L')Y = r+(R e)b_0 .
\]
This reduction preserves the whole solution set and removes exactly one dimension. Reverse substitution on the constant column and $t$ linear columns yields the complete affine solution $H_0+\sum z_iH_i$. The processor evaluates all four or eight Pfaffians, latching whether any and whether multiple are one. It extracts the unique index by XOR of selected indices, then reconstructs the law. A temporary candidate inside a failing run has no authority. Validity gates every private reply. For example a zero-padded five-row claim in rank six happens to leave temporary number 656, yet receives no service.

[Lean](Recipient.lean) checks the first row and row substitution identities, the two latches, six-turn site protocol, destination involution, refusal and private separation. The rank argument, affine bijection and compilation induction are written proofs. The independent expected-value calculation uses column independence on the raw alternating forms. It does not use the eliminator or Pfaffian to supply the expected result.

## Issued contact and actual return

Use the initialized binary words of [Observer 29](../../REPORT-29.md) with [Observer 28](../../REPORT-28.md)'s general 14-turn XOR into an arbitrary destination. The compiled Boolean graph uses only prepared blank targets for fresh operations. A NOT takes six turns, XOR fourteen and a product thirteen. Reverse the very same letters to clear a temporary while its controls still hold. Every gate receives a different slot from either source. The execution is topologically fixed. Even a zero answer takes the prescribed turns.

Specialize [Blueprint 12 §3](https://github.com/WILLxORxBILLY/obelisk-everything/blob/ae659876a92f942581d010b879958375b08ca7ce/new/blueprint-contact/ACCESS.md) to one site. Use control profiles $H_0=1,H_1=2$, site $t=2$, key $K=3$, separate prepared $V=1$. A preliminary turn by 3 arms the site from a blank. The six ordered F18 operations compute $g=T_K H_s$, turn the site twice by $g$, turn $g$ by that restored site, then turn the reply by $K$ and $V$. The intermediate site equals 3 on a requested hit and 2 otherwise. Both site and strobe are restored. In particular, a private zero can accompany a genuine contact. A fresh product of the returned strobe with $b$ writes the private response, preserving the independently supplied private source. The two destinations receive their XOR writes. Reverse the product, verification and site arming.

The six-turn protocol attains two necessary site-target appearances for a transient effective change followed by restoration. Its one returning actor appearance is necessary under the separate physical demand to use the site as a replying actor. The mathematical output function alone has no such lower bound. On a valid hit we deliberately removed the site's acting instruction. Both output bits can still look right. [Full-state negative control](native.json) detects a remaining dirty slot. This experiment does not grant the recipient any automatic ability to observe a skipped internal contact by checking its outward answer.

## Two ways to bind an observation

**Retained authority.** The [first implementation](native.py) requires an independent protected copy of the tape. Its equality test is a circuit, while integrity, source identity, session binding and immutability of that copy are premises. The issuer cannot create this authority merely by duplicating its own statement. Swapping coordinate labels 1 and 2 gives an entirely valid proof for a different law. Substituting this proof only in the caller bank is rejected. Substituting it in both banks is accepted, and the response changes. A presentation and a colluding authority indistinguishable from the honest input of a different world cannot be separated by any decision on those same inputs. No external authentication implementation or free alert is assumed.

**Fresh remeasurement.** [The second implementation](anchor.py) is a closed native graph from an installed comparison model to the recipient's answer. The reader chooses the public list of labels in advance for each fixture. They are identical on the genuine and adversarial specimens. The apparatus supplies $H\perp U$ with the four ordered controller names $1,3,5,8$ and $n$ specimen axes. Linear setup constructs $(u,11)$ and $(v,3)$ per pair. Turn the latter by the former, obtaining $z=(v+B(u,v)u,3+11B(u,v))$. The word $z,2,z,1$ on a blank supplies the actual reply. Turn the bus by the original actor again to restore it. This version charges **two specimen contacts per scalar** including the restore. It uses [the direct cell identities](../../internal/route/Switch.lean). Each set label bit is loaded by a turn, and a further turn writes the presence field per row. This is scheduled presence under lawful traversal, not an independently authenticated sensor of event history. The source binding here pertains to the present specimen. The earlier issuer could have omitted every event. Labels on this static verification panel are the object of challenge. The verifier itself is the same network for arbitrary presentations.

| Rank | Base claim | Rival agreeing on the projection | Private request | Projected rivals | Misses among rivals |
|---|---:|---:|---|---:|---:|
| 4 | 12 | 22 | $(2,4)$ | 16 | 6 |
| 6 | 656 | 4882 | $(2,16)$ | 424 | 192 |

The rank-four prefix is its first positive row. Rank six uses the five relevant rows including the pivot. Every displayed base law answers one. Each rival answers zero. In rank six the rival's actual twelve replies are `111111011001`, agreeing on every one of the first five. Its failed remeasurement suppresses service. [Native results and hashes](anchor.json). With both banks equal and all answers positive, merely changing the final pair to $(1,34)$ in the base six-dimensional list would also leave full equation rank and three possible laws. The uniqueness test rejects this in the [independent trial](ledger.json). The corresponding rank-four ambiguous list leaves two.

## Ledger

| Prepared direct graph | Rank 4 | Rank 6 |
|---|---:|---:|
| Caller tape | 40 | 168 |
| Authority tape | 40 | 168 |
| Request, secret, status and reply slots | 11 | 15 |
| Separate site, key rail and reversible work | 766 | 8,790 |
| Slots including inputs, excluding three fixed actors | 857 | 9,141 |
| Binding turns, forward | 1,411 | 5,843 |
| Equation formation and triangular solution, forward | 6,806 | 102,120 |
| Completion checks and request, forward | 1,606 | 8,868 |
| Site preparation and response, private product and destination writes | 48 | 48 |
| Reversal including disarm | 9,837 | 116,845 |
| **Total verification and response turns** | **19,708** | **233,724** |
| Effective on base hit | 14,903 | 180,077 |
| Silent on base hit | 4,805 | 53,647 |
| Flat direct address ROM bits | 394,160 | 6,544,272 |
| Position bits including halt | 15 | 18 |

**A sharp interface charge.** For a bit-access verifier of this exact two-tape contract on arbitrary inputs, every accepting run must inspect every one of the $2m(2n+2)$ tape bits. If a location was not read, flip just it in one bank. The answers to all inspected questions are unchanged, while the correct status changes because the banks differ. Reading both tapes meets this bound of 80 or 336 distinct input bits. A single fixed F18 network of separate mutable slots must therefore use every one of those slots at least once as an actor. A slot that is only a recipient cannot transmit its old value to a different status destination. This is a distinct-access bound and does not optimize the number of subsequent gate turns. If one tape is trusted in advance to satisfy an extra internal coding invariant, a one-bit flip can violate that promise and its side of the argument may cease to apply.

The native pure header uses one further turn to define profile 2. The ordered bank layout and four controller basis names are supplied. The table assumes caller and authority hand over existing distinct rails and own them again afterwards. Loading a fresh copy of one tape from existing rails costs 280 or 1,176 turns at seven per blank. This copies data only. Each auxiliary starts as an independently prepared profile 1. Literal interpreter bindings to equal-valued names denote equal starting values, not permission to alias independent writable rails. The initial state and its entire physical slot cost are part of the contract. Four coordinates per pure slot and three fixed actors give 3,440 or 36,576 reserved coordinate bits. The fixed roles have direct links and known placement. These are sufficient costs, not layout minima. No unknown chart lookup, address-dependent issuer, dropped output or fresh uncharged scratch is used.

For fresh remeasurement the corresponding totals **including setup** are 19,750 and 233,863 turns plus 14 and 55 profile additions. The held tape bank is filled by the prelude. Reserve the graph slots plus all $n+4$ source names, generated sum slots and the prepared 2, giving 880 or 9,207 slots of $n+4$ coordinates. [Detailed ledger](anchor.json) records direct routing fields, op selection, profile additions and audit readbacks separately. The clocked implementation requires a position source to issue the fixed list. A spatial one-use graph requires an actual activation mechanism as in [Observer 33](../../REPORT-33.md). Reversibility alone supplies neither. Hardware observation beyond the declared outputs would change the privacy and evidence contract. The verifier processes fixed-length requests, including all failures.

The pure control words have maximum simultaneous value range three per slot including intermediate recipients over the prepared input domain. [Word check](audit.py) verifies every permitted input and the inverse for each word. The site also stays inside those three profiles. Fixed-label specimen additions and intermediate reads in the second prelude have at most two possible values per slot over varying laws, since each cell's only varying parameter is its scalar answer. This last observation does not cover arbitrary dynamic routes or instruction faults.

## Replay

From this directory with the pinned release evaluator in `B` run `bash verify.sh`. The upper graph and its reverse are tested letter by letter on the 280 rank-four submissions, all 57,040 ordered rank-six proof tapes, all actor, payload, private and destination values at each base law, and the adversarial populations in [ledger.json](ledger.json). All rank-six laws are covered. Varying all commands independently on every one of those laws is not the scope of that finite replay. The native evaluator runs sixteen pure graphs and four independently anchored graphs. Five pure full-state judgments are reversed one at a time, with rejection of precisely the changed judgment. The additional echo-deletion test intentionally fails the complete state check.

To export one ordinary native graph in a fresh path use `python3 -B native.py 6 hit /tmp/Recipient.obl`. Use `python3 -B anchor.py 6 1 /tmp/Rival.obl` for the independent remeasurement of the rival. Replacing the last numeric argument by zero selects the genuine installation. Audit reads and expected comparisons are outside the computed answer path.
