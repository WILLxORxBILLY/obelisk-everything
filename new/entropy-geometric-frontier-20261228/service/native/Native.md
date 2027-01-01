# Two real opening diagrams and the price of a temporal carrier

[Program](Service.obl) · [Case list](cases.json) · [Generator](service.py) · [Pulse proof](meters.py) · [Engine audit](execute.py) · [Verdicts](execute.log) · [Pins](pins.txt)

## The common experiment

Use the [original-eight contract](https://github.com/WILLxORxBILLY/obelisk-everything/blob/236709c22440870b68d6deb5b2673135c3f27af8/new/joint-acquisition-frontier/ORIGINAL-EIGHT-TERMINAL-WITNESS-20270101.md). We number slots from zero. The positive child from slots 0 and 1 is 3. The permitted silent addition of slot 6 into that child gives 67. The native expression `other` evaluates this grade sum. An ordinary `turn` would leave 3. The opening and closing permissions are hypotheses. The same distinction applies to ordered signed products and an actual bound new role.

The five positive installation writes take E and U to the following banks respectively,
$$
 (1,96,100,8,16,99,36,128,67),\qquad
 (14,96,11,100,16,99,36,128,67).
$$
Both have target slot 7 and ordered H grades $(36,96,67,99,100)$ in slots $(6,1,8,5,2)$ for E and $(6,1,8,5,3)$ for U. The addresses are those of the actual [22-action entry fixture](../../gate/entry.json). Attempt the designated refusal after four successes even when the prefix repeats an actor.

Use [Blueprint's four-cell encoding](https://github.com/WILLxORxBILLY/obelisk-everything/blob/118f4ffbd13d11705ee9beadf2cc3b89a87dae2b/new/blueprint-gate/audit/README.md). A positive turn multiplies the target on the right by the signed actor. The signed silent shear is an additionally licensed right multiplication and its inverse. The program tests every legal word twice per initial orientation, once faithful and once with a central minus inserted just before reading. The 352 entries in [cases](cases.json) record bank, word, initial sign bit $a$, terminal insertion $f$, nine post-attempt grades, predicted sign bit $\sigma$ and required bit $\theta=\sigma\oplus f$. Beginning with orientation one simply chooses the opposite signed representative of original 128, which is untouched by entry and undo. There are no weights on these rows.

In the terminal experiment, independently of the initial orientation, a stable genuine child $W=XA$ gives $W^{-1}X'A=(-1)^\theta$. The fixture multiplies by the inverse of this central word and checks signed agreement at closure. This uses ten usable grade roles, one closed-product read and 24 structural actions plus the actual refusal, before correction. In the temporal experiment the samples are $a$ and $b=a\oplus\theta$. The supplied section must agree across cuts. Carry one changing bit on three outside roles as proved below. The two experiments use distinct read permissions. After either answer, a negative result admits the six successful H hits ABCABC. [Exhaustion](service.log) checks all shorter H words and lists all six minima. The interpreter evaluates both potential correction leaves. Feedback chooses the billed leaf. Undo uses inverse actors, including at the silent shear. The restored word must agree with the initial one before reusing the common inverse path.

## A sharp connectivity theorem for three sockets

Suppose three independent outside grades can be used without touching H or the moving target. In this menu a letter is a positive adjacent F19 crossing on sockets 01 or 12, indexed 0 or 1. On a miss the two entries simply exchange. On a hit $(P,Q)$ becomes $(QP,P)$. Each of the following stages has a fixed length across the two values of its controlling bit. The lengths at different stages may differ.

1. The first section sample selects one of two crossing words.
2. The second sample alone selects another word on the same three sockets. A separating grade reading must now report the XOR.
3. A word controlled only by the reported XOR clears the sockets to the original signed values.

There is no other retained control or intervening state read. Assume that the required distinguishing grade observation is available. This assumption need not supply a signed sample, which is a separate purchase.

**A clean meter of this form exists exactly when the three grades have a connected hit graph.** This holds for every initial assignment of the three square signs.

For necessity let $P,Q$ now denote the two carrier states after stage one. The two words in stage two must send $(P,Q)$ respectively to $(U,V)$ and $(V,U)$ for distinguishable grades $U,V$. Indeed, cleanup is bijective for a fixed report, so two states with the same report must coincide. Taking one second word followed by the inverse of the other must exchange $P,Q$. With three silent pairs all actions are permutations of the three distinct grades. The relative permutation is even, and cannot have an orbit of length two.

With exactly one hit edge, follow the isolated grade. A crossing acts on its position by the transposition of the two addressed indices, including when the isolate is elsewhere. If its positions in $P,Q$ differ, an even relative permutation cannot exchange them. If they agree, delete the isolate. The remaining ordered hitting pair evolves in a three-cycle in grades, advancing one step exactly on crossings that miss the isolated position. Given the starting position, any fixed word including inverse letters therefore translates this cycle by a fixed amount. A translation of three states cannot exchange two distinct phases. Equal grades at stage one could never give distinguishable grades at stage two. This proves the obstruction at all lengths.

For sufficiency encode the three edge bits 01,02,12 with 01 least significant. Use the following pairs of words in chronological order. Repeat the same pair at all three stages, choosing the first word on zero and the second on one.

* Mask 3 uses `00000011` and `01100110`.
* Mask 5 uses `00001100` and `00110011`.
* Mask 6 uses `00000000` and `10011001`.
* Mask 7 uses `00000110` and `11001100`.

The first word fixes both poses and the second exchanges them exactly in the signed algebra. These are shortest **common repeatable pairs** for each edge mask if the same pair must work for all square assignments. A fixed square assignment can be cheaper. Of the 270 prior selected installations, 13, 121, 113 and 23 have respectively zero, one, two and three edges on the three unused sockets. This is a structural count. The available marker and sample permissions still have to be specified.

## Exact finite certificate and tariffs

Write the independent socket generators in increasing order, with square bits $q_i$ and edge bits $B_{ij}$. A signed product on binary masks $u,v$ adds the scalar exponent
$$
 \beta(u,v)=\sum_i q_i u_i v_i+\sum_{i<j}B_{ij}u_jv_i\pmod2 .
$$
Thus all pulse outcomes depend only on six bits. Independent generator reorientations commute with product and inverse. It suffices to start from signs zero to prove the lower bound. [The pulse checker](meters.py) enumerates every word of length one through eight on each of the eight square assignments. It keeps the words exchanging the initial state and a grade-distinct second state, then requires a common same-length word fixing both states throughout. It checks all initial orientations and sample pairs again on the selected witnesses.

For the more general three stages let $F_k$ be the exact $k$-letter forward image set of the initial pose and $R_n$ its exact $n$-letter inverse image set. Construct each next layer by either adjacent letter. For every pair in $F_k$ apply $l$ layers with the **same** letter acting on both components at each step. The reachable set must contain both $(U,V)$ and $(V,U)$ with $U,V\in R_n$ of different grade readings. These conditions are sufficient given the marker, by using the witnessing words. All three lengths are positive for nontrivial exact service. The recursion exhausts every candidate by removing the final letter. [The certificate](meters.log) checks all 64 input types. None admits $k+l+n\le8$. At nine only square mask 7 and edge masks 3 or 6 work. At ten only two further types occur, both with at most one negative square.

In either opening a suitable ordered triple $(r,s,g)$ of negative squares with silent $r,s$ and both hitting $g$ admits the existing [three-crossing pulse](https://github.com/WILLxORxBILLY/obelisk-everything/blob/c81cebcb7cc2a973c47df31e82aa25c7dcf1ac4c/new/correspondences/12/Gate.md). Use `111` on zero, `000` on one. The hit cube is signed identity by direct multiplication. The silent cube exchanges $r,s$. Compare the left marker with 100 and complement the result. This reports the exchanged order.

* U uses slots $(0,4,2)$ holding $(14,16,11)$. Thus nine crossings are sharp.
* E initially has only the edge $(1,16)$ among outside grades $(1,8,16)$. Hit slot 0 by slot 2, then slot 1, giving $1,101,5$ in succession. Use $(3,4,0)$ holding $(8,16,5)$, then reverse setup after clearance. These four writes plus nine crossings are sharp for the sum of costs when setup consists of positive writes to outside slots and the reverse must be paid. Without setup, connectivity fails. One write leaves at least two negative squares and therefore requires at least eleven crossings. Two or more writes require at least nine crossings plus the setup and its reverse.

Hence the separated temporal totals are 35 actions for E and 31 for U including the original 22, if each crossing costs one action. Charge separately the attempted refusal, two signed samples, marker reading, delivery, and zero or one direct correction or zero or six H hits. This price covers the stated storage menu. A supplied persistent bit changes the question. If variable-length choice is allowed, a silent pair can swap only on a one, leaking its control to a duration observer. Even fixed lengths need not protect an exposed address or hit trace.

## What the controls establish

Run `bash native/verify.sh` from the service directory. Add `--full` with `WORKDIR` pointing at the parent of the prepared verified native tree. [The full driver](execute.py) passes all 15 judgments through the original compiler executable and the independent Python evaluator, comparing the 3,746 grades, 7,818 signed words, 710 marker grade triples and 19 read columns. It reverses each judgment separately. The signed crossing extension of the grade braid is checked by exact product arithmetic. The expression evaluator shares immutable results, including both counterfactual reference methods. No instruction trace of a physical meter or mutable source is claimed.

A single negated use of A reverses both readers despite identical grades. Reorienting both uses cancels. Reversing the order at witness birth on one slice flips 88 results. Surprisingly closure against the corrupted reference can still pass after its wrong correction, since the error is now on the target too. Comparison to the genuine starting version detects the residual. Equal-value source aliases and skipping the silent turn while retaining its comparison preserve all values. The latter comparison certifies a response value, without proving that an addressed request was consumed. An actual section, source continuity and any record carried through release remain explicit operational requirements.
