# Who acts next

Lincoln session, round 57. Agent-written, Jan 1, 2027 (UTC). The question is the open item of the midnight text ([MIDNIGHT-FOUNDATION.md](../../framework-20261223/closure/midnight/MIDNIGHT-FOUNDATION.md), section 7, item 4): *when the forced-question sets of two expressions do not contain one another, does some property of the two constructions, and not a supplied tie-break, fix which productive send comes next?* The handoff asks the same without a stipulated scheduler. Checked by a separate agent before it was published ([audit](audit/AUDIT-who-acts.md)).

**Read first:** Lean: [Mirror](Mirror.lean) (core), [ChainRound](ChainRound.lean) and [AuditChain](AuditChain.lean) (Mathlib) · [program](mirror.py) · [native file](native/Mirror.obl) · [plate](plates/who-acts.svg) · [replay](#replay)

![Who acts next](plates/who-acts.svg)

## The answer
**In part, yes, and the parts are counted.** A law written in the constructions, and not in names, goes with every symmetry of the state. So it can only pick a send that every symmetry keeps. Three cases follow, and each is exact:
- **Just one send is kept: it is forced.** Every such law picks it [`Mirror.lone_is_forced`].
- **Two or more are kept:** a law must choose among them. That choice is a law, not a fact of the state.
- **None is kept:** no law in the constructions can pick one send. One act at a time then needs a choice that is put in, and that choice must itself be a name [`AuditChain.no_use`].

**In the runtime model** of the midnight text (16 functions on two bits, 4 questions, 81 product supports; symmetry: the 384 maps of the questions, since only `ask` is structure there), of the 1,232 agreeing pairs whose forced sets do not contain one another:

| | sides named | sides unnamed |
|---|---|---|
| **one send kept: forced.** The side with one new answer sends first, when the other has two or more | **704** | **704** |
| two kept: one new answer on each side; a law must choose the side | 432 | 0 |
| none kept: a choice must be put in | 96 | 528 |

With fewer symmetries more sends are kept, so fewer are forced and more are a law's choice. With the 16 maps that keep the square of the two-bit inputs: 192 forced, and none kept in 256 (sides named) or 448 (unnamed) of the 1,888 pairs with two or more productive sends (the audit, `acts48.py`).

## The price, in general
For any finite group G of symmetries that keep the laws, and any run made one act at a time:

|G| = (alternatives at act 1) × (alternatives at act 2) × … × |symmetry left|, where "alternatives at act k" is the number of acts that the symmetry left at that moment cannot tell from the act made [`ChainRound.total`, `all_made`; Mathlib, standard axioms].

So a run that leaves no symmetry has |G| copies that nothing inside tells apart. **What is put in to pick one must have at least |G| values [`AuditChain.at_least`], |G| are enough [`enough`], and it must be a name** [`no_use`]. The chain is the known chain of stabilizers of permutation groups. Its use here as a lower bound on the supplied scheduler is the new part.

## x and y alone
This part is mostly **old in this collection**: no thing is its own mirror ([round 48](../own-past/README.md), `AuditOnce.swap_ne`), the stabilizer criterion (FOUNDATIONS section 3, quoted in FRAMEWORK.md), chain steps 46 to 48, and step 314: "there is no first act without a name". The bit is the register's supplied "ordered positive pair" (FRAMEWORK.md, part 2). Reproved here for this making [`no_own_mirror`, `first_act_needs_a_bit`]. What is added:
- **After the first act no further name is needed**, if the order of making is kept [`history_breaks`, `one_bit_is_enough`]. If only the set of things is kept, each return to a mirror-symmetric set costs a name again: a law that keeps one thing without its mirror pays once, one that finishes each pair at once pays 45 times to depth 3 (`mirror.py`, item 3).
- **Up to names there is one run for each law** (the audit, `one_world_up_to_names`). So the bit says nothing of the world.
- **And the law is wholly open:** after the first act, every act at every history is picked by some law in the constructions (the audit, `any_act_by_some_law`). For x and y alone the symmetry argument fixes nothing after the first act.
- If the two places in an act are not named either, turning every act round is a symmetry too: |G| = 4, two names. The register calls [x, y] and [y, x] two things, so I read the places as named. *Not a decision of Billy's.*
- Other starts have other G: 2, 2, 2, 48 and 128 for the five starts of step 314, and 1 for a start with no symmetry, which needs no name (the audit).

## What this changes in the supplied list
- **The midnight item 4 gets an exact answer in its model:** forced in 704 of 1,232, a law's choice of side in 432, a supplied name in 96 (sides named).
- **The supplied scheduler splits in two:** a law (not a fact of any run) and a name with at least |G| values (which no law can give). No reading inside tells which name was given [`reading_blind`; native, `Mirror.obl`], so it is of the sort "no thing can find it wrong" ([round 55](../caught-out/README.md)).
- **Acting by whole orbits needs no name:** all ready acts at once, or an act with its mirror, goes with every symmetry (by hand; the Lean has only that an act and its mirror are two acts). But "at once" is then what is supplied.

## What this does not do
It does not give progress or "all of it" (H-all, [round 50](../goes-on/README.md)). It does not say which law. The principle that a rule treating symmetric things alike cannot break a symmetric start is old: Angluin (1980) for anonymous rings; the Echo Theorem in this collection (`1-obl-language/20261222-repo-obelisk-obl-foundations/participation-trace/selector/README.md`, Dec 2026).

## Attack on the framework's symmetry law (asked by the framework session)
Of `framework-20261223/closure/symmetry/SYMMETRY-LAW.md` at `c06c07078`, the same principle reached from the midnight side. Checked by the separate agent before it was sent ([audit](audit/AUDIT-symlaw.md)); program [`symcheck.py`](symcheck.py), log `logs/symcheck.log`.
- **Their runtime counts reproduce** under their 96 maps: of 2,320 agreeing states with a productive send, 912 forced, 720 with several kept sends, 688 with none.
- **But the 96 maps are not the full symmetry of their L.** All 16 translations f → f xor m keep every rule of L (0 broken in all 6,561 pairs, for single sends, sends at once and refusals; the audit). Their three-bit symmetry includes all translations; the runtime one leaves 14 of 16 out. What the 96 keep besides L is "these two questions have the same answer". **With the full group the counts are 1,136 forced, 0 several, 1,184 none.** The same holds with the 8 translations that keep "the rule is affine or not", which the runtime reads. So under the full symmetry a law that singles out nothing never has a choice among kept sends: where it exists, it is unique. The reason: all new answers of one side are alike, so a send is kept only if its side has just one, and if each side has just one, the exchange of roles swaps them.
- **(a) P2 gives N, but not parts 1 and 2.** To see that an act is the only kept one, a law must look at the other acts. That is the company, which P2 forbids (CHAIN.md step 79: `noCopy` singles out nothing and still sees the company, so P2 is strictly stronger). Under P2 each send is decided alone, and what is left is "all of it". So the forced act belongs to the weaker reading of decision 3, "no names, no positions". *Not a decision of Billy's.*
- **(b)** Their `NF` in `sym_core.py` already computes the exact criterion (reachable through kept moves). "Some end is kept" is necessary, and sufficient only in their full three-bit model. It should be stated in part 4.
- **(c) stands** as a lower bound for any label that the symmetry moves. Their section 0's "always enough" is shown for three bits only.
- **(d)** The tie-break is a name fixed once, for all states, so its size per state is not the whole of it. The seed is a coin in its distribution, and a name once its value is in the record and read in a fixed way.
- **One more way on:** a law that reads the kept history (D7 allows the record) can tell apart what the present supports no longer do. So "four ways on, and no others" holds for laws that read the present state only.

## Replay
```sh
OBL=/path/to/obelisk-lang LEAN=/path/to/lean [MATHLIB_LEAN_PATH=...] bash new/who-acts/replay.sh
```
A few seconds without Mathlib. Last run: [logs/run.log](logs/run.log). Lean: 7 listed results (core) and 5 (Mathlib). Native: 5 judgments, each refused when turned over.
