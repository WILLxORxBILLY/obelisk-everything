# Does borrowing the same participant force mutual exclusion?

[Try the fork](Fork.html) · [Exact criterion](Exclusion.lean#L38) · [Return theorem](Return.lean#L52) · [One extra participant](Rescue.lean#L76) · [Complete experiment](Probe.lean#L165)

**The first write can silence the rival by removing a source the rival needs.** A shared source on its own does not do this. When both read the old values, the stronger requirement of reversible return rules out a double retirement precisely in the prepared case where it would empty the receiving field. There is a constructive exception with one more live participant.

## What changed from the earlier fork

The original [vacancy network](../vacancy/README.md) delivered the same command from n and y to either t or u. Both actions preserve both sources. Removing the tests of the rival's vacancy lets both destinations fill, in either order, with exactly the same full state. [Commutation and both arrivals](Exclusion.lean#L11) hold for arbitrary hidden values and every register law in this study.

The new network allows both deliveries. It moves the choice to which participant retires. A retirement is a positive write that cancels the visible value at its destination. Every mixed write uses two opposite-field sources and a distinct destination. The visible update is XOR with F, and four identical commands return the complete register. The two competing retirement rules require their own destinations and both sources to be active. There is no additional blocker, mutex bit or priority at this fork. The network still supplies the wiring, the requirement that a retirement acts on an active site and the occupancy rules around the fork.

For example, open with A,C. The field receiving first is called near. The five writes are as follows.

| Write | Mixed result | Effect |
|---|---|---|
| n from x,y | B | First receipt |
| x from n,y | A | Original near site becomes vacant |
| t from n,y | A | Near candidate arrives |
| u from n,y | A | Far candidate arrives |
| e from n,u | C | A common participant becomes active |

The near field now has exactly n=B and t=A. The far field has y=C, u=A and e=C. The last arrival e completes the three-site contact. No copy of the opening was supplied. Repeated values were generated internally.

| First retirement | Its command | Rival sees on a fresh read | Crossed outputs |
|---|---|---|---|
| n | F(A,C) = B | F(0,C) = 0 | B, B |
| t | F(B,C) = A | F(0,C) = 0 | A, C |

The common participant e stays live. **The two retiring sites are sources for one another.** For any two initially productive mixed writes g and h, g extinguishes h exactly when g writes into a source of h and g's command equals its own destination's current visible value. [Both directions](Exclusion.lean#L56) follow from the zero law for F and cancellation by XOR. [For one common source](Exclusion.lean#L65), either cancellation equation implies the other on active labels. The rule requiring an occupied retirement target prevents the same write from immediately refilling it.

## If both read before either writes

[Commit](Return.lean#L14) evaluates each selected command on the same input. All three nonempty choices are admitted for analysis. [ReturnIff](Return.lean#L52) proves, at the board above and for every distinct active opening with arbitrary hidden values,

**A finite sequence of legal mixed writes can restore the full pre-event board if and only if exactly one retirement occurred.**

One retirement is inverted by three more of that command. Two empty the entire near field. Every mixed write, even with arbitrary new wiring, must draw a source from the vacant field. Every command is therefore zero. [No length of continuation helps](Exclusion.lean#L137). This proof only needs the visible update to freeze. The register law need not stipulate what a zero command does to hidden data.

There are two senses of recovery here.

* Looking only at the three contact sites, two different assignments of A,B with e=C can finish at exactly the same triple, hidden values included. [One bit is necessary and sufficient](Return.lean#L130) for this two-way ambiguity. The fixed-label test in that proof is a decoder for this witness, never an input to the contact.
* On the prepared **whole board**, u and e preserve the two opening labels. These determine both commands. Applying the algebraic inverses to the two hidden registers reconstructs the entire pre-event board. [Separates](Return.lean#L105) proves this decoder exists while no sequence of mixed writes can perform the restoration.

All decoder claims use [Obelisk.recovery_iff_constant_on_fibres](../../../obelisk-v7/core/Obelisk/Recovery.lean#L8). The missing ability in the second case is to produce a live contact across the boundary.

## One additional live site changes the result

Keep the same board except that near site w may hold any visible value. Far site q is visibly empty with an arbitrary hidden value. [SpareIff](Rescue.lean#L76) proves the double retirement is reversible by mixed writes exactly when w is active. One fixed ten-write sequence works for all three active values, without reading which one it is.

| Destination | Command | Repetitions |
|---|---|---:|
| q | F(w,u) | 1 |
| t | F(w,q) | 3 |
| n | F(t,e) | 3 |
| q | F(w,u) | 3 |

For active w, F(w,F(w,u)) equals u. This regenerates the command needed to restore t. Once t is available, n follows. The helper remains intact and q returns exactly. [Internal](Rescue.lean#L88) also generates w from t,y before the double retirement and releases it with three writes afterward. No independent active input is needed.

The recovery sequence is an existence proof with a specified order. It does not run under the 27-write network's original autonomous permissions. This intervention changes which writes are available. The one-site threshold concerns this prepared family and this recovery task.

## Full comparison and return

The [network](Probe.lean#L20) has 41 rules plus their reflections. Each uses at most six sites. The two competing retirements each use three. With one elementary write per firing, both first receivers are offered, then four writes are forced, then both retirements are offered. Each retirement has a unique continuation through write 27, followed by no enabled write. The 27-write witnesses check the computed menus. They are never inputs to the dispatcher. The [experiment theorem](Probe.lean#L165) proves correct crossed answers on the same legal descendant pairs as the previous study, their contact result and exact return of all other registers. Exchanging fields exchanges the two executions.

This establishes a specific mechanism and a conditional necessity. The raw law does not choose which action wins, enforce fresh reads in hardware, or compel the network to withhold a helper. Demanding that every nonempty event admit return excludes simultaneous retirement on this prepared board. An autonomous implementation of that requirement with overlapping, delayed writes is a separate problem.

## Verification

Run `sh replay.sh` here and `node test.cjs` for the interactive example. The script replays the prior study's control, copies its two Lean dependencies locally and uses Lean 4.36.0 with one job and warnings as errors. No Lake build or write to the main repository is needed.

* [Lean axiom reports](proof.log) cover 34 new theorems plus the recovery theorem. This is a side study outside the live registry.
* [Independent event replay](network.py) checks the rule list against Lean and enumerates every enabled event. [Results](checks.txt) cover 288 paths with inverses, 594 distinct visible states, and all four routes for six input pairs, two register laws and six hidden patterns.
* [Physical checks](trials.py) include 768 prepared forks, 2,304 recoveries with arbitrary active helpers and 768 internal preparations and releases. The [native receipt](native.json) tests the three-site and extended decoders on two persistent laws. The finite engine checks record recovery. The no-continuation proof is in Lean.
* [The viewer test](test.cjs) runs all 90 opening, helper and action combinations with a JavaScript DOM stub. The display shows visible values.
