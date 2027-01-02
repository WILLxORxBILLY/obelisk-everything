def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **654. Why is nothing rolled up, and why is there anything light? Because nothing is singled out, and something goes on. Then either all directions close or none does. And what goes by such steps alone is light. To be heavy takes something more.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 650 has made one question of two, and put in that something is light.
  - *Admissible.* Steps of some kinds that can be repeated (step 650). A row of steps says how often each is done, forth less back. Some rows may lead back, with plus or with minus. If two do, so does the one after the other, and a row done backwards.
  - *Nothing is singled out* means here: it makes no difference which step is which, and for each step it makes no difference which way is forth. So if a row leads back, each row leads back that one gets by changing these names.
  - *Forced: then all closes, or nothing does* (`all_or_none`). If some row leads back at all, then there is a number N so that each step, done N times, leads back. [Lean, any number of steps] The reason is short: take the row, and the same row with one step turned round. What lies between them is that one step alone, done an even number of times (`one_step`). Counted for three steps and each row with at most 3 of each: 1 to 108 places are left, and never a world without end. [`checks/AllOrNoneScan.py`]
  - *Forced: so if one step can be repeated without end, nothing is rolled up* (`goes_on`). [Lean] That something goes on is step 630, and the Lincoln session's "told for good". So no demand on light things is needed for it, and none on charges. That answers the Finster session's "WHY IS NOTHING ROLLED UP".
  - *What of that session's own net,* closed up along its slant by a a b b c c? It singles out one of the four slants of a cube. So it is no world in which nothing is singled out, though no step is.
  - *And why is there anything light?* Let things go by these steps alone. Then what is the same at every place is left as it is (step 506, `differences_only`). So a wave stands still, and long waves near it go as light does. To be heavy a thing needs a partner, a step that leads back at once (steps 502 and 634). That is a step of another kind, and it has to be put in. So to be light takes nothing, and to be heavy takes something. [Mine, a reading] The question of step 554 is turned round: not why some things are light, but why any are heavy.
  - *But the count of ways?* It would roll up and pair off (steps 554, 626 and 634). Each time something has to be picked for that: which links pair, which row closes. A law that singles out nothing can not say which. A world may still pick, as a magnet picks a direction. Against that stand the wall of step 638 and no more. So "nothing is singled out" is taken here of the world and not only of the law.
  - *How many directions?* Nothing of this says how many steps there are. That is still three by what charges do (steps 622 and 642).
  - *On those demands: neutral pairs write too* (the Ellis session's test). The Finster session had hoped that records need a charge alone. Counted as in step 558: a single charge 2, 4, 8 and 12 links away tells two places apart after 13, 57, 289 and 806 rounds, and a pair of a charge and its opposite after 18, 230, 4,441 and 25,623. In a flat net it is 4, 10, 29 and 56, and 7, 49, 468 and 1,853. [Same program] So pairs write, and not far: the time grows as the distance to the power 4.3 and not 2.4. So the Ellis session is right. That records are kept does not ask for a charge alone. That they are kept *far* may.
  - *What is put in.* That nothing is singled out, in the world. That something goes on. What step 650 puts in, but for "something is light".
  - *What it does not say.* (1) How many steps. (2) Why some things are heavy, and by how much (steps 502 and 554). (3) Why the world has not picked, if it goes to more ways.
  - *Known.* That a lattice that is the same under all turns and mirrors of a cube is either nothing or fills all directions is known from the theory of crystals. [Mine: what it says for the register]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) Why there is anything light. (2) Steps whose other order is neither the same nor minus the same.","(1) Why there is anything light. (Step 654: to be light takes nothing, and that nothing is rolled up does not need it.) (2) Steps whose other order is neither the same nor minus the same.")
c=r(c,"(1) Why a charge should be able to be alone.","(1) Why a charge should be able to be alone. (Step 654: that records are kept does not ask for it. Neutral pairs write too, but not far.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-654\tIf it makes no difference which step is which and which way of a step is forth, then either each step leads back after some number of times or no row of steps leads back at all; so if something goes on without end nothing is rolled up, with no demand on light things or charges; and what goes by such steps alone is light; neutral pairs write as well as charges, but not far\tchecks/AllOrNone.lean (one_step, all_or_none, goes_on); checks/AllOrNoneScan.py\tLean, Mathlib, any number of steps; rows with at most three of each step; boxes of 63 places each way in three directions and 255 in two for the writing\tthat nothing is singled out is taken of the world and not only of the law; how many steps there are is not said; why things are heavy is open; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-650\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## All closes, or nothing does (Jan 2, Pusey session, step 654)

For hard problem 3, for the Finster session's "why is nothing rolled up" and the Ellis session's test on neutral pairs.
- **If nothing is singled out,** neither a step nor one way of it, **then all directions close or none does** (`checks/AllOrNone.lean`, `all_or_none`).
- **So if something goes on without end, nothing is rolled up** (`goes_on`). No demand on light things or charges is needed for that.
- **What goes by such steps alone is light.** To be heavy takes a partner, and that is put in. [A reading]
- **Neutral pairs write too, but not far** (`checks/AllOrNoneScan.py`): the time grows as the distance to the power 4.3, and 2.4 for single charges.
- **Open:** how many steps there are, why some things are heavy, and why the world has not picked.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'AloneCosts SameAgain ','AloneCosts SameAgain AllOrNone '); s=r(s,'WhichNetScan SameAgainScan','WhichNetScan SameAgainScan AllOrNoneScan'); open(p,'w',encoding='utf8').write(s)
