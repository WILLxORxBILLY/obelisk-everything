# 29 · The exact intermediate alphabet on initialized runs

[Joint theorem](REPORT-27.md) · [First lowering](REPORT-28.md) · [Lean](junction/proof/Three.lean) · [Shortest words](junction/machine/search3.py) · [Compiler](junction/machine/three.py) · [Opposite native pop](junction/machine/second.json) · [Ledger](junction/machine/three.json) · [Explorer](junction/index.html)

**On the actual command contract, three intermediate values are necessary and sufficient.** The seven-byte executor can take advantage of the very initialization it must pay for. The two legal junctions have now both run all the way through native turn programs. One uses the general four-value blocks. The other uses a new schedule with three values and about half as many turns.

## 1 · A four-input obstruction that survives arbitrary scratch

Fix the cost convention. At a given step count the different profiles one particular slot takes across the allowed inputs. Maximize over steps and slots. This is a simultaneous range, distinct from the number of different profiles visited at different times. Every slot starts at a binary value provided by a fixed installation, one separately encoded input or a prepared constant. A single ordered program acts on the whole support. At each step one physical recipient undergoes an invertible transformation selected by **one** other slot or a fixed name. The selector and recipient are addressed in advance. No hidden inputs or conditional routing. Read the prescribed binary outputs directly. Include storage and message slots as well as scratch.

**Theorem 29.1.** If that peak is at most two, every final bit is the restriction of an affine function of the installed bits. This holds even with correlations, arbitrarily many prepared slots, partial support and nonbinary intermediate profile names.

**Proof.** Encode each at-most-two-element stage range by a bit, independently per slot and time, keeping the prescribed encodings at the ends and unchanged encodings on untouched slots. Fix a value $a$ of the selecting slot. The target transformation on reached target bits is a partial injection. Extend it to a permutation of two symbols. Either completion is a translation by a bit $b_a$. Thus the update agrees on the actual support with
$$ t' = t \oplus b_0 \oplus a(b_0\oplus b_1). $$
A fixed name has zero control coefficient. Compose. This argument never requires reaching all four target-control pairs. Equivalently, any four input rows of even bitwise sum still have even sum after each step. [Three.two, preserve, collision](junction/proof/Three.lean) check the Boolean identity and the four-row obstruction. The extension of a singleton partial injection is immediate by matching the two unused symbols.

Take the same two nonzero push commands at the empty stack and at any full length-ten stack. The separate state and request encodings give an even rectangle at input. At full length both hold, so their state outputs agree. At the root both succeed with different stored successors. Some state bit has odd parity. This disproves peak two **for any injective register labeling and any separate injective command labeling**, even with arbitrary fixed blank workspace. A nonlinear preprocessor of the joint input could invalidate the rectangle. Its installation would itself need to pass the physical test. The obstruction is minimal among Cartesian rectangles. With three distinct vertices of a binary cube there is no such affine relation.

There is a stronger classification on a full independent input cube, for binary live controls 1,2 during every single-recipient word. At peak two, each slot always represents a constant, an original bit or its complement in its stage encoding. Induct until the first alleged mixing of two different literal bits. Their four pairs occur. The two control choices must take the same two possible target profiles onto the same two profiles, possibly reversing their order. Reversal would require $T_1^{-1}T_2$ to interchange the starting pair. That product has order three, as follows on the first coordinate pair by multiplying the two elementary transvections. It fixes the other pair. This rules out reversal. All other steps involve at most one variable. For a full permutation the output must therefore be a signed coordinate permutation. Conversely clean copies and moves below implement every such permutation with one spare. The four-row proof above applies even without binary live controls.

## 2 · Three values suffice

Initialize a fresh recipient at profile 1. The following words compute the indicated bit on rail 1 or 2, leaving the live inputs in place. Reverse the letters on that actual joint image to recover the blank.

| Assignment | Ordered F18 actors | Turns | Peak |
|---|---|---:|---:|
| Copy $x$ | `x35x5x3` | 7 | 2 |
| Complement $x$ | `x35x5x` | 6 | 2 |
| XOR | `35x85yx5x85yx3` | 14 | 3 |
| AND | `3x5y585x5y385` | 13 | 3 |
| OR | `xyx5x385x5y385` | 14 | 3 |

[Lean](junction/proof/Three.lean) checks the four input combinations, the reverse and the three-value upper bound in literal coordinates. [Breadth-first search](junction/machine/search3.py) starts at the four-tuple of profile 1s. Each of the five possible letters acts simultaneously on its four rows. Keep the tuple iff its number of distinct entries is within the bound. Complete reachable sets have 190 tuples at two and 4,810 at three. The words in the table are shortest for that single fresh target, fixed palette, two available live input rails and indicated bound. No global gate optimum is implied. [Native controls](junction/machine/Three.obl) test all four probes in both directions.

A move from an occupied rail to a blank takes 14 turns. First copy in seven, then run reverse copy on the original using the new live copy. That costs 392 turns to copy a pre-encoded address, 784 to move, 42 or 84 for a command. These improve the general toggling prices in [28 §3](REPORT-28.md) when the destination really is clean. There is no way to run this reversal on two unrelated values and generally obtain a blank.

A controlled product into an **unknown** target now takes one temporary blank and 40 turns. Write the product in 13, toggle the target from that live result with the 14-turn controlled addition of [26](REPORT-26.md), and undo the 13 letters. Restore the same blank after every gate. This suffices to compile any reversible Boolean network already decomposed into flips, controlled additions and two-control toggles. More generally any finite Boolean permutation can use three-value execution with enough charged blanks by evaluating a Boolean circuit into fresh cells, tapping the outputs, uncomputing, then doing the same with its inverse. Combine with the literal result above to obtain the sharp two-versus-three classification for nonempty full permutations with adequate prepared work. [Theorem 26.3](REPORT-26.md) still prices blocks whose recipient must accept both polarities for **every** assignment, including the scratch used inside. The cost conventions give different optima.

## 3 · No extra slot on Joint.obl

Keep the physical layout of [28](REPORT-28.md). Compute each of the 45,523 ordered definitions directly into its own prepared slot by the applicable fresh assignment. Each source occurrence reads its actual address. For the six-bit service, also compute the command OR chain into its five clean slots and flip its final bit. All six request inputs stay available until the readout is complete.

The source begins with `w65 = other(unit,code0)`, and none of the 808 taps references that slot. Undo its six letters after the source pass. Its later descendants remain stored. The masked transfer touches neither this address nor its input as a recipient. Use the recovered blank for **every** nonfresh product toggle in the transfer, restoring it each time. Recompute `w65` in six turns before reversing the definitions. [The compiler](junction/machine/three.py) checks these alias conditions, including both orientations of the two-bank exchange. For a raw tap read, ordinary controlled additions suffice and no slot needs to be borrowed.

Induction on the original definitions proves the same outputs on all 63-bit assignments for raw taps. During the transfer, temporary borrowing of an output-code value is undone before restoring the source. Every reverse fresh operation thus starts on its specified image. The masked response, the status write, the two-call cleanup criterion and its semantic premises are exactly those of Report 28. This induction is a written proof. The independent Lean parser in Report 28 audits the earlier streams. The new words have separate Lean proofs and the new schedules have separate literal tests.

| Schedule | Slots | Restored work | Turns | Turns with the stated line layout |
|---|---:|---:|---:|---:|
| All 808 taps | 46,394 | 45,523 | 1,205,098 | 11,387,151,670 |
| Uncompressed request | 45,650 | 45,586 | 2,399,262 | 21,278,109,690 |
| Six-bit canonical request | 45,653 | 45,590 | 2,399,462 | 21,270,906,050 |

The last row uses 182,965 blocks. The issued letters comprise 353,055 fixed 3s, 759,160 fixed 5s, 338,986 fixed 8s and 948,261 uses of live source addresses. A flat pair of 16-bit indices per turn costs 76,782,784 program bits. A counter identifying every position plus halt takes 22 bits. The line alternative uses 506,393,014 restored-route adjacent swaps in total, priced by the three-addition swap at 42 turns each. Ten installations by chronological push cost 23,994,620 direct turns plus all preparation, traffic and issue. Three simultaneous values still require a carrier able to hold those values at the appropriate stages. Our uncompressed implementation reserves all four coordinates at each slot.

[Historical execution](junction/machine/second.json) ran the other actual prefix, address 3,448,637,544,685,005, with the same zero pop request. The result was 3,379,284,481,000,849 with actor **1** and success. All work slots returned to profile 1. The 25 straight-line files add 25 fixture setup turns and 178,464 touched-slot readbacks at four comparisons each. A separate Boolean replay checks every assignment and reverse precondition on this call, the source hashes and the full rail images. The [literal simulation](junction/machine/three.json) checks 516 raw cases and 496 canonical cases. In the [explorer](junction/index.html), switch the register on the execution page to **56 · three profiles** to step through the actual new stream. The four-profile and three-profile programs implement the same canonical exchange.
