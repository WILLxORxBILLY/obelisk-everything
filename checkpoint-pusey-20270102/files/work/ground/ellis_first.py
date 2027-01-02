import re,os
os.chdir('/home/user/obelisk-everything/framework-20261223/related')
load=lambda p:open(p,encoding='utf8').read()
def save(p,s): open(p,'w',encoding='utf8').write(s)
def ed(f,L):
    s=load(f)
    for a,b in L: assert s.count(a)==1,(f,s.count(a),a[:90]); s=s.replace(a,b)
    save(f,s)
ed('ELLIS-frame.md',[("The 270 sets were not counted again.","The 270 sets and their four kinds were counted again here, with separate code: 36, 36, 36 and 162.")])
ed('ELLIS-place.md',[("That is step 68. It makes the two edges use one shared pair of meanings, and it adds no third one.","That is step 68. Then all four planes are joined by one meaning each, so the two edges are one group. It leaves no way to bring in a third, different meaning.")])
s=load('ELLIS.md')
i=s.index("**Grounded (Dec 27):**"); j=s.index("**Saved by the framework session, Dec 26. Notes before reading:**")
s=s[:i]+"**Reworded on Dec 27** by the Pusey session, at Billy's request. Part 1 (Ellis's work) is unchanged. In Part 2, whatever rested on premises that Obelisk does not have is removed: that asking a question removes a kept reading, and that an asker can be counted in. So the verdict on measurement changed, from \"conflict\" to \"nothing to compare yet\". The first version is in `not-obelisk/ellis/ELLIS.md`, and `ELLIS-grounded.md` says why.\n\n"+s[j:]
save('ELLIS.md',s)
s=load('ELLIS.md')
def cut(a,b,new):
    global s
    i=s.index(a); j=s.index(b,i); s=s[:i]+new+s[j:]
def rep(a,b):
    global s
    assert s.count(a)==1,(s.count(a),a[:90]); s=s.replace(a,b)
rep("On measurement the two conflict: step 76 makes asking undoable once the asker is counted in, and Ellis and Drossel deny that this holds for a real detector.","On measurement there is nothing to compare yet: Obelisk has no premise about what a measurement does.")
rep("because every positive comparison fires and there is one future.","because every positive comparison fires (with decision 3 read as P2, step 79) and there is one future.")
rep("Step 67 was corrected the same day: Born's rule needs pooled answers, either real-weighted on two cells (Gleason) or whole-number from one cell (Busch; step 78).","Step 67 has been restated since, and step 78 now gets the weights for one pair as counts. §2.3 below is updated.") if "§2.3 says step 67" in s else None
cut("- *With held facts.* Which question is asked","Steps 46–48 support half of his case","- *With a full silent set.* Which profile comes in next is not fixed by the comparison or by the set (step 76). Here there is exactly Ellis's kind of room. But Obelisk only says \"supplied\" (D7, A2). It could be chance, the start, or a higher level.\n\n")
cut("### The crystallizing version and held facts","**Verdict.** Inclusion order:","""### The crystallizing version

In Ellis's picture a collapse decides a patch, and decided facts pile up. Obelisk has no premise that a comparison decides anything, so there is no counterpart of this.

What it has is step 74. Take a full silent set, and an uncharged g that is not in it. One turn brings g in and takes one member f out. So a full set keeps its size. The trace is different: it only grows (F20).

""")
rep("**conflict**. Crystallization: **analogy**, which fails at the past.","**conflict**. Crystallization: **no counterpart**.")
cut("## 2.3 Contextual collapse and held facts","## 2.4 Cosmology","""## 2.3 Contextual collapse: nothing to compare yet

Drossel and Ellis make a claim about what a measurement does. **Obelisk has no premise about that.** `obl-unified/Read.md` says: "State preparation, compatible access and disturbance each require evidence." The first version of this section read step 76 as an act of asking and found a conflict with collapse. It rested on a premise that the register does not have, so that verdict is withdrawn.

What can still be set side by side:

- *What comes next is supplied on both sides.* For Drossel and Ellis the detector fixes the possible outcomes. In Obelisk the comparison and a silent set cannot pick the next profile (step 76).
- *Some signs are not fixed beforehand.* With the sign bit on, no table of fixed signs fits the nine uncharged profiles of two planes (step 66). In quantum foundations this is called contextuality. Ellis's word means "depends on the setting". They are different claims with one name.
- *Chance.* With no priority, a reading that no turn changes is 0: as many +1 as −1 (step 64). Drossel and Ellis take chance from the bath.
- *Weights.* For a pool of replies against a port, the weights are counts (step 78), for one pair. Drossel and Ellis put in the rule that a chance is a trace. (Part 1.5)

If Obelisk is to say anything about real measurement, it needs one more stated assumption: what a comparison does to a kept reading. That is open.

**Verdict.** Collapse: **nothing to compare yet**. "Contextual": **a name clash**.

""")
rep("how many disclosures there are, which item is kept, which question is asked. One sharp claim is near. \"Any asker can be counted in, at any size\" is a statement about nature, and collapse theories deny it. But ordinary quantum theory already makes it.","how many charge planes the start has, how many disclosures there are, which item is kept, and which profile comes in next. The chain makes none of these claims about nature yet.")
rep("| Crystallization | Decided facts pile up | One fact in, one fact out | Analogy, breaks at the past |","| Crystallization | Decided facts pile up | One profile in, one out (step 74); nothing decides | No counterpart |")
rep("| Apparatus / question | Context picks the outcomes | Question supplied (steps 74, 76) | Same slot |","| What comes next | Context picks the outcomes | Supplied (step 76) | Both leave it to something else |")
rep("| Asking | Irreversible | Undoable, no single answer | **Conflict** [computed] |","| Measurement | Irreversible | No premise about it | Nothing to compare yet |")
rep('| "Contextual" | Depends on setting | Mermin–Peres square | Name clash |','| "Contextual" | Depends on setting | No table of fixed signs (step 66) | Name clash |')
rep("- a limit on counting the asker in, or a record that cannot be undone, if it wants single outcomes;","- a premise about measurement: what a comparison does to a kept reading;")
rep("- What sets the question asked (step 76)? Ellis's answer would be a higher level.\n- Is there any size at which an asker cannot be counted in?","- What sets the profile that comes in next (step 76)? Ellis's answer would be a higher level.\n- What does a comparison do to a kept reading? The register does not say.")
rep("- **`ask.py`**: step 76 against a collapse, as two qubits (floating point).","- **`ask.py`**: used only for the first version of §2.3, which is withdrawn.")
save('ELLIS.md',s)
# grounded page: new names, and what was done
s=load('ELLIS-grounded.md')
M={'one_act_between':'one_charged_between','acts_are_turns':'charged_words_are_turns','reads_are_symmetric':'uncharged_words_are_symmetric','reads_is_kept':'square_one_is_kept','acts_is_flipped':'square_minus_one_is_flipped','ties_across':'members_across','ties_crossed':'members_crossed','ties_inside':'members_inside','tie_or_frame':'inside_or_across'}
for a,b in M.items(): assert s.count('`'+a+'`')==1,(a,s.count('`'+a+'`')); s=s.replace('`'+a+'`','`'+b+'`')
rep("This page restates the five earlier Ellis reports in the register's own words and premises; where it and a report differ, the session says this page is right. Every Lean theorem and `.obl` judgment of those reports stands.","This page restated the five earlier Ellis reports in the register's own words and premises. **Later on Dec 27, at Billy's request, the Pusey session rewrote the reports themselves to match** (section 7). The first versions are in `not-obelisk/ellis/`.")
rep("Where this page and a report differ, this page is right.","The reports in this folder now say the same as this page.")
rep("Three words are constructions of mine. I keep them, with these definitions:\n- **line:** a charge plane that places share.\n- **place:** a charged profile on three lines, one meaning on each (step 68).\n- **loop:** a set of lines that meets every place an even number of times, with a second meaning on each. Step 38 already has loops.","Three words are constructions. They are kept, with these definitions:\n- **edge:** a charge plane that places share. (This page first said *line*. In `.obl` a `line` joins two ports, word 03.) In `ELLIS-place.md` an edge is two planes with one member between them, which is a different frame.\n- **place:** a charged profile on three edges, one meaning on each (step 68). In the first version of the reports, \"place\" also meant a pair of planes, and three joined lines. Those are now called that.\n- **loop:** a set of edges that meets every place an even number of times, with a second meaning on each. Step 38 already has loops.")
rep("the 6 charged words are the turns of a real four-dimensional space, and the 9 uncharged ones are its symmetric matrices with trace 0.","written as real matrices, sums of the 6 charged words are the antisymmetric 4 × 4 matrices, and sums of the 9 uncharged ones are the symmetric ones with trace 0.")
rep("and with it held the frame is again two charge planes","and with it in the set the frame is again two charge planes")
s=s.rstrip('\n')+'''

## 7. What was done on Dec 27, after this page

By the Pusey session. No theorem and no judgment was changed.

- **Reports.** `ELLIS-forced.md`, `ELLIS-two-halves.md`, `ELLIS-frame.md` and `ELLIS-place.md` are rewritten. In `ELLIS.md` and `ELLIS-net.md` only the passages that needed it changed.
- **One verdict changed.** `ELLIS.md`, section 2.3, had found a conflict with quantum collapse. It rested on a premise about measurement that the register does not have. It is withdrawn.
- **Set aside,** because it rests on nothing in Obelisk: `EllisObservers.lean` and `T5_lambda.obl`. They are in `not-obelisk/ellis/`.
- **Lean.** Names and comments only. A script put the old names back into each new file and compared it with the old one, comments apart: the same, for all 13 files. `EllisFrameTies.lean` is now `EllisFrameMembers.lean`.
- **`.obl`.** Comments, some column names and six file names. All 29 files pass: 920 judgments. 321 judgments were flipped one at a time, and all 321 were refused. The three generators still write the same files, byte for byte.
- **Counted again,** with separate code: the 270 full silent sets of four planes, and their four kinds.

**Compiled here after the change:** `EllisForced`, `EllisJoin`, `EllisCube`, `EllisOwnI`, `EllisCubeLaw`. MATHLIB_LINE

| Old name | New name |
|---|---|
NAMES
'''
exec(open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/ellis_ids.py').read())
s=s.replace('NAMES\n',''.join(f"| `{a}` | `{b}` |\n" for a,b in PAIRS))
save('ELLIS-grounded.md',s)
