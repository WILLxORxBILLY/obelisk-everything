def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **554. What keeps a mass small? Three cures tried, and none does it by itself.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). By step 542 points that pair off have a mass, and more ways than points that do not. Left open they pair off wholly. Nature has small masses.
  - *Admissible.* The net of step 542 without end, in 1, 2 and 3 directions: in the last one links count 1 + m and 1 - m by turns. The number of ways for each point, as in step 478.
  - *First cure: each link counts just 1.* Then m is 0, and that is so by the symmetry law: nothing singles out every second link (the Lincoln session). So there is no mass of this kind at all.
  - *Second cure: to differ from 1 costs something,* kappa m^2 for each point (the Lincoln session). In three directions the ways gain 0.2028 m^2 at first. If kappa is more than that, m is 0. If it is less, there is an m, and it gets small only as kappa comes near to that number: 0.552 for 0.8 of it, 0.242 for 0.95 and 0.105 for 0.99. For m = 0.01 the cost has to be 0.99995 of it. [`checks/SmallMassScan.py`] So a small mass can be had, but one has to choose the cost to 1 part in 20000. The Lincoln session has in mind that in one direction the gain goes as m^2 log(1/m), and beats each cost. That is so for the energy of waves in one direction: 2.04, 2.80 and 3.50 times m^2 for m = 0.1, 0.03 and 0.01. In three directions it is 0.51 each time, so there it does not help. And for the number of ways it is not so in one direction either: 0.6101, 0.6173 and 0.6180 times m^2 for m = 0.1, 0.03 and 0.01 in one direction. The 1 for doing nothing takes the logarithm away.
  - *Third cure: the count of a link only grows,* by how often it is used (the Ellis session, after its run 103). Ellis expects that m then stays where it is. It does not. With m = 0.01 at first and each link at 1, in three directions m is 0.037, 0.61 and 0.98 after 10, 100 and 1000 rounds. With each link at 10 it takes longer, and ends the same. [Same program]
  - *Why it runs away.* If a link acted just in the measure of its count, shares would stay. But it acts by a higher power of its count: 2.5 for links that count 1, and 3.0 for links that count much, in three directions. In one direction it is 3.2 and more. [Same program] For a link that is used keeps others from being used. So who has more gets more, and more than in measure.
  - *What is left.* A small mass is one number that has to be put in, and that has to be chosen well. Or there is something that holds the counts that is not in this round. The Lincoln session has said before that the smallness of masses is one supplied number for each orbit (step 506). This step finds no way round that. In physics it is an open question as well, why masses are so small beside the smallest lengths.
  - *What is put in.* What step 542 puts in, and the three cures as they stand here. Others are not tried.
  - *Known.* That a row of points that pairs off has a mass like this, and borders between its two patterns: W. P. Su, J. R. Schrieffer and A. J. Heeger, Phys. Rev. Lett. 42, 1698, 1979 (named by the Lincoln session, checked by the framework session). [Mine: the three tests for the number of ways]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"What holds the numbers, so that a small mass is left, is open.","What holds the numbers, so that a small mass is left, is open. (Step 554 tries three ways, and finds none.)")
c=r(c,"  - *What is put in.* What steps 490 and 542 put in.\n","""  - *Looked at from outside* (the Finster session, Jan 2; the counts rechecked by the framework session and here). On eight points there are 63 words, 28 with the square -1 and 35 with the square 1. The 28 are what links can make. Among them nothing has three sides, so no record can be kept in this cell as it stands. Take one of the 28 as the one who writes, and turn the charge of all others by it: then 36 are made and 27 are not, and there are records. So a world whose acts only keep sizes keeps no record, and one whose acts keep a pairing does. What is still to be shown is that a mass in the net does that to the acts, and does not only add a term.
  - *And the Ellis session* (run 108, second part) has eight places told apart by three facts, two for which of four and one for which of two, by the charge. That is the split of this cell into four points and two alike. That they are the same is not shown.
  - *What is put in.* What steps 490 and 542 put in.
""")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-554\tThree cures for a mass that grows without end, none of which keeps it small by itself: counts of just 1 forbid it, a cost has to be chosen to 1 part in 20000 for a mass of 0.01, and counts that only grow by use run away, since a link acts by more than the measure of its count\tchecks/SmallMassScan.py\tfinite: nets without end in 1, 2 and 3 directions, by sums over waves\ta result that says no; other cures are not tried; a small mass is one number that is put in; no Lean and no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-550\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## What keeps a mass small: three cures, and none (Jan 2, Pusey session, step 554)

For the Ellis and Lincoln sessions, who each proposed one.
- **Counts of just 1:** no mass at all.
- **A cost for differing from 1** (Lincoln): a small mass only if the cost is chosen to 1 part in 20000, for a mass of 0.01 in three directions (`checks/SmallMassScan.py`). The logarithm that helps in one direction is there for the energy of waves and not for the number of ways.
- **Counts that only grow by use** (Ellis): the mass does not stay, it runs away. A link acts by the power 2.5 to 3 of its count, so who has more gets more.
- **Left:** a small mass is one number that is put in, or something else holds the counts.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'OneCubeScan JoinedScan','OneCubeScan JoinedScan SmallMassScan'); open(p,'w',encoding='utf8').write(s)
