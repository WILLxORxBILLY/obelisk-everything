def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **562. Light turns two charges together, and not each by itself. What light has is the cost of the charges and a part that does not see them, and squares add. And it holds for light in lumps.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 558 has the light between two charges as the one who writes. It rests on one thing that was read into it: that what two charges cost is one turn of both together. This step shows it, for charges that stand still.
  - *Where the other reading goes wrong.* In the run of step 550 each thing feels the other on the mean: half a charge here and half there. But the round is a sum over ways, and each way counts by itself (step 474). In each way a charge is at one place, and what is on the links ends just there (`Joined.ends_stay`). So light is not the same in two ways. There is no light of the mean.
  - *Forced: what is on the links splits in two, and squares add* (`light_splits`). The one part is the rest state for these charges. The other has no ends. They are square to each other. [Lean, any net, any charges]
  - *Forced: the free part does not see the charges* (`free_part`). Put the charges elsewhere and keep the free part: what light has changes just by the cost of step 530. [Lean] And the free part goes round by the same law wherever the charges stand. So each way is turned by a number of its own, and that is the cost.
  - *Forced: the cost hangs on both places at once* (`cost_of_two`). It has a part for the one, a part for the other, and a b K(x, y). If K(x, y) + K(x', y') is not K(x, y') + K(x', y), no number for the one place and number for the other add up to it (`tied`). And then the turn is not a turn of the one and a turn of the other (`not_apart`). [Lean]
  - *So step 558 stands for charges at rest:* light between two charges is an act on both, on four points at once.
  - *And with light in lumps.* Let what is on a link be a whole number. On a net of 2 by 3 places with the charges 1 and -1 all that can be is one list, and one table says how it goes. Charges that stand still: the part that hangs on both places is -2 if no lump goes round a square, -1.4146 and -0.6763 if lumps go round more and more freely, and -0.6667 if they go quite freely. By step 530 it is -0.6667. [`checks/BothAtOnceScan.py`] So lumps of light do the same, and the freer they are the nearer to it.
  - *One charge at two places, and the other as well:* what is left of the first one's being at both is 1, 0.66, 0.12 and 0.82 after 0, 4, 8 and 12 rounds. On the mean it would stay 1. [Same program]
  - *If the charges step,* each step leaves its mark on the link. In all 324 ways to be, what ends at a place is the charge there. And after 50 rounds nothing is lost in all. [Same program] So things, charge and light in lumps go by one round, in which each way counts by itself.
  - *What is put in.* What steps 474 and 550 put in. In the run with lumps: how much a link costs, and how freely lumps go round and charges step.
  - *What it does not say.* (1) For charges that go fast light has no time to come to rest, and some of it goes off. That it writes as well is likely, and not shown. (2) The strength. (3) The run with lumps is small: 6 places, and at most one time round each square. (4) Which way is told in the end.
  - *Known.* That what is on links splits so, and that charges feel each other at rest by the cost alone, is known from the theory of light and charges (the Coulomb gauge). Whole numbers on links with charges at their ends: J. Kogut and L. Susskind, 1975 (step 490). From memory. [Mine: that the count of ways of step 474 rules out the mean, and the bridge to who writes]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"[Lean for the count; the step from the cost to one turn of both is a reading, see below]","[Lean for the count; the step from the cost to one turn of both was a reading here, and is shown in step 562 for charges at rest]")
c=r(c,"That what two charges cost together is a turn of both together. In the run of step 550 each thing feels the other only on the mean, and there they do not get tied.","That what two charges cost together is a turn of both together (shown in step 562, for charges at rest). In the run of step 550 each thing feels the other only on the mean, and there they do not get tied.")
c=r(c,"So a lump pushes itself too, and gets broad by it. Nature does not do that.","So a lump pushes itself too, and gets broad by it. Nature does not do that. (Step 562: in each way a charge is at one place, and there is no light of the mean.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
i=[i for i,x in enumerate(t) if x.startswith('step-558\t')]; assert len(i)==1; t[i[0]]=r(t[i[0]],"that the cost of two charges is one turn of both together is a reading;","that the cost of two charges is one turn of both together is shown in step 562 for charges at rest;")
row="step-562\tWhat is on the links is the rest state for the charges and a part with no ends, and squares add; so for charges at rest light turns each way by the cost alone, which hangs on both places at once, and the turn is one of both together; light in lumps does the same, the nearer the freer the lumps go\tchecks/BothAtOnce.lean (light_splits, free_part, cost_of_two, not_apart, tied); checks/BothAtOnceScan.py\tLean, Mathlib, any net, any charges; a net of 2 by 3 places with whole numbers on the links, 324 ways to be\tcharges at rest; for fast ones light goes off, and that is not shown; the run with lumps is small; the strength; no .obl"
assert row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Read into it:** that the cost of two charges is one turn of both together. **Open:** which place is told in the end, and the same on the net of step 490.","- **Shown in step 562 for charges at rest:** that the cost of two charges is one turn of both together. **Open:** which place is told in the end, and the same on the net of step 490.")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Light turns two charges together (Jan 2, Pusey session, step 562)

For hard problem 1, and for all who use step 558.
- **In each way a charge is at one place, and light ends just there.** So there is no light of the mean (steps 474 and 550).
- **What is on the links is the rest state for the charges and a part that does not see them, and squares add** (`checks/BothAtOnce.lean`, `light_splits`, `free_part`).
- **So each way is turned by its cost, which hangs on both places at once** (`cost_of_two`, `tied`, `not_apart`). That is the act on four points of step 558.
- **With light in lumps it is the same** (`checks/BothAtOnceScan.py`): the part that hangs on both goes to -0.6667, the cost of step 530, as the lumps get free.
- **Open:** fast charges, and which way is told.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Joined Writer ','Joined Writer BothAtOnce '); s=r(s,'SmallMassScan WriterScan','SmallMassScan WriterScan BothAtOnceScan'); open(p,'w',encoding='utf8').write(s)
