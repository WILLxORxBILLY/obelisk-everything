# What must survive a reversible encounter?

[Return of the opening pair](Loan.lean#L40) · [Exact criterion](Profile.lean#L126) · [Uniform inverse](Cycles.lean#L83) · [Three-way failure](Example.lean#L141) · [One bit of history](Example.lean#L194)

**Returning two different active labels to their original sites on opposite fields requires keeping both fields active and at least two different labels somewhere.** Under unrestricted mixed writes on a finite board with at least three sites per field, that condition also suffices for restoring every register. The surviving sites can change. So can the surviving labels.

## Which part comes from the interaction?

Use the [mixed write reading](../../../obelisk-v7/core/Obelisk/Readings/MixedWrites.lean) and the [register interface](Separate.lean#L16) of the earlier [vacancy study](../vacancy/README.md). A register has a visible value 0, A, B or C and a hidden value. A write reads one site on each field and acts on a third site. A vacant input gives command 0. Equal active inputs give their common label. Different active inputs give the third label. The command is combined with the destination by XOR. Four repetitions of a command restore the full register. No assumption about the hidden effect of a zero command is needed.

Two facts follow immediately, for any size and any subset of those wires.

* If one field is vacant, every command is zero. No visible label can change.
* If all active labels are A, every future value lies in {0,A}. The same holds for B and C. Hidden information cannot supply an absent command through this interface.

These losses persist through any later sequence of batches or single writes. Consequently even a promise to restore just the two visible values of a distinct opening pair forbids either loss at **any intermediate point**. This is [pairNecessary](Loan.lean#L12). The pair can also be equal if the entire initial board uses only that one active label. Restoring an arbitrary subset of loans can be weaker. The ring below leaves the entire far field untouched while destroying diversity.

Capacity here concerns which commands the boundary can eventually produce. The immediate set of enabled interactions, the number of occupied sites and the current holders of the labels can all change. A single productive write may retire one participant and silence a competing write exactly as in the [previous fork](../exclusion/README.md).

## Exact return for a given history

Start live. A [batch](Profile.lean#L17) uses one common pre-event state and at most one productive write per destination. A history consists of finitely many such batches. Return uses a finite sequence of single mixed writes with fresh reads. For sufficiency we supply access from every opposite pair to any third site and at least three sites per field. We make no minimal size claim.

| Initial active labels | Necessary and sufficient final condition for a legal way back |
| --- | --- |
| Just A | Both fields still active. Only A can have survived. |
| At least two different labels | Both fields still active and at least two different labels in total. |

The proof constructs the return. A live diverse board has a distinct pair on opposite fields. Such a pair can [supply any command](Probe.lean#L77) to a third site, borrowing an already occupied helper if necessary and restoring it exactly. On a board with one label the pair supplies the only command needed. Each destination has a path of individual register edits from its old value to its new one because the state actually arose from a history. [Assembly](Assembly.lean#L116) performs those edits using a temporary pair away from both the starting and finishing pairs. This permits the original sources themselves to change. [Reversing the construction](Profile.lean#L126) gives full return. No blank auxiliary register is supplied.

Thus [restoring the visible opening pair](Loan.lean#L40) and being able to restore the complete starting state are equivalent existence statements for distinct opposite inputs. They can use different sequences. The theorem does not provide a controller with the missing history or an autonomous way to select a sequence.

### The same vacancies can hide opposite answers

Let the near field be B C v and the far field A A A. Each of the first two near sites reads the other and the same far A. Fire both using the old values. The near field becomes 0 0 v.

| v | Future | Full return |
| --- | --- | --- |
| 0 | No contact | Impossible |
| A | Only A can be produced | Impossible |
| B or C | All three commands are available through further writes | Possible |

For v=B, use B,A to issue C three times to the second site. Then use that C and A to issue B three times to the first. For v=C reverse the roles. The fourth-power identity restores the hidden values. The [criterion](Example.lean#L61) holds for every hidden assignment. The [one-bit repair](Example.lean#L98) for the two preparations v=A and v=B asks whether the helper differs from the far A. In the previous fork the far field itself already carried two labels. That explains why any active helper sufficed there.

## Which simultaneous combinations always work?

A fixed plan chooses at most one opposite pair per destination. All read the same input. Draw an arrow from each source to its destination. On any finite board [three requirements coincide](Cycles.lean#L83) with having no directed cycle.

1. One fixed sequence of the plan's own wires restores every starting board.
2. Every fully occupied preparation admits some legal return, even allowing arbitrary rewiring for return.
3. The complete endpoint determines the complete input.

For a plan without cycles, begin with untouched sites. When both sources have been restored, apply the original wire three times to its destination. [This order](Wiring.lean#L117) restores sources before their dependents and works independently of the values. Independent branches can share sources. The resulting partial order does not choose among them.

For a cycle, mark all untouched sites, then repeatedly mark a target whose two sources are marked. Some sites remain unmarked. Put A at every marked site. Put B at every unmarked site in one preparation and C in another. An unmarked target with two unmarked parents cancels to zero. With one marked parent it becomes A. Marked sites finish at zero or A. Choose each hidden input by working back three applications from hidden value zero at the endpoint. [Both fully occupied inputs](Cycles.lean#L19) now have the very same full output. No continuation can restore the lost label. The [one-bit repair](Cycles.lean#L68) distinguishes these two inputs for decoding only. It cannot make an absent command available.

### No pairwise exclusion test can capture this

Arrange the near sites in a single ring. Each reads its successor and one common far A. [Omitting any one write](Ring.lean#L34) breaks the ring and gives a uniform inverse. [Including them all](Ring.lean#L59) on near B B B and far A A A turns every B into A. Every site remains occupied. Every pair of the three writes was universally safe. The entire triple destroys return. The proof applies to an arbitrary single ring, with [three sites instantiated](Example.lean#L141).

## Why capacity alone cannot select a return

B C B and C B B on the near field, against A A A, can both finish at exactly the same 0 0 B against A A A, hidden values included. [Each start admits a legal inverse](Example.lean#L168). The first needs C restored on the second site in the six-write construction. The other needs C on the first. Any procedure using only the identical endpoint has the same available future observations under identical subsequent choices. It cannot guarantee the correct original arrangement for both.

The [exact repair](Example.lean#L194) is one binary distinction on this pair, recording which of the two sites originally held C. That distinction selects one of the two six-write sequences. All three record results use **Obelisk.recovery_iff_constant_on_fibres** directly for the collision, necessity and attainment. Each bound concerns the stated pair of inputs. The proof supplies no independent memory.

[Single-contact replay](setup_check.py) removes even the extra far labels from this example. Start at 0 0 B against A 0 0 with arbitrary hidden values. Use B,A three times to put C at either vacant near site. Then use C,A three times to put B at the other. The two simultaneous writes now return to the *same original contact*, down to every hidden value. The two intermediate boards were made internally. If the contract ends at returning the opening, both routes succeed. If it requires recovering the intermediate arrangement, a distinction between the routes must survive. This is where the scope of the return promise matters.

## Checks

Run `sh replay.sh` in this folder. This is a side study outside the live registry.

* [Kernel reports](proof.log) come from Lean 4.36.0 with one job and warnings as errors. [Audit](Audit.lean) checks the recovery theorem and the new theorems. Only the three standard axioms are permitted.
* [Prior controls](prior.log) replay the earlier network, its hidden-value cases and its native receipt. [Independent checks](checks.txt) enumerate the 3+3 visible graph and every 2+2 wiring. [verify.py](verify.py) checks both register laws and the [native and local receipts](native.json) for the two concrete record problems.
* [setup_check.py](setup_check.py) reaches the ambiguous intermediate boards, the two helper outcomes and the three-way failure from one active contact. It checks six ordered distinct pairs, all 4,096 hidden assignments and both register laws. The preparation sequences are explicit choices. The experiment does not assume that the original interaction selects their order.
