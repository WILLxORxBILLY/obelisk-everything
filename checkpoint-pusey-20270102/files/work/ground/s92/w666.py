def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **666. Light's own count need not be put in. Let each square be left alone or gone round, each way once, and compare each way with each way: then charges come free, with no number chosen. For the light of names the same rule does not give what nature has.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Item 5 on the list of step 662 is that light's own count is 1. Step 590 has the edge between 1 and 1.02, so the margin was thin, and it hung on the form of the cost, which was put in as well.
  - *Admissible.* Light of one angle on a closed net of 8 places in each of four directions, as in step 590. F is what is left over round a square. In each round a square is left alone, or a lump goes round it. These ways turn by 1, by F, and by minus F. Each counts once (steps 462 and 474). To read is to compare each way with each way (step 454). So the weight of a square is the square of the sum of its ways, and no count k is in it.
  - *Three readings of "its ways".* A: left alone, forth or back, (1 + 2 cos F)^2. B: left alone or done, one way round only, 2 + 2 cos F. C: B for each of the two ways round, (2 + 2 cos F)^2.
  - *Counted: in all three charges come free.* What one link more costs at 3 links is a third of what it costs at 2, in A, B and C, if the run starts with all angles near 0. That is as for free light. Where charges are held, with exp(0.9 cos F), it is about the same at both. [`checks/EachOnceScan.py`; 6,000 rounds in `checks/EachOnceLong.log`, `python3 EachOnceScan.py long`] Runs that start from angles by lot come to the same state, but they need long for it. After 600 rounds they are not there. After 6,000 rounds A and B are, with a third as well, and C is nearly there, with 0.39.
  - *So item 5 follows from item 1,* and the form of the cost with it. That light lets its charges go is no longer a near thing that hangs on things (steps 590 and 594). It is so for light alone.
  - *And how strong is it then?* By the rule of step 590 the count that is seen close by is about 1.6 for A, 0.6 for B and 1.1 for C. With what two alike add up to a length of 10^22 links (step 578) 4 pi/e^2 is about 42, 29 and 36. [By hand] So the strength seen from far has no number put in any more, but for the mass and the kinds of things. Nature's 137 does not come out, and which of the three readings holds is open.
  - *And the light of names?* (Steps 582 and 586.) The same rule, with the first number of U in the place of cos F. By the mean over squares it is like a count k of 0.58 for A and of 0.44 for C, and for B of less than 0.3. [Same program] By step 586 its length is then 3 links or less, and the bodies that it holds are as heavy as a link is short. So for that light the rule gives the wrong size, and the count of 5 stays put in. Item 7 is harder now and not easier: "each way counts once" says something about it, and what it says is not so in nature.
  - *What does that mean?* Either the light of names is not two alike with this rule, or its links are not the shortest ones, or something adds to its count. Things add too little (step 590). [Mine, a reading]
  - *What is put in.* Item 1, and that a square is left alone or gone round in each round, as a thing steps or stays. That the four directions count alike.
  - *What it does not say.* (1) Which reading holds. (2) Why the light of names has so large a count. (3) Rounds in which a lump goes round a square twice: by these readings that is two rounds. (4) Light and things together with this rule.
  - *Known.* Weights that stop at once round a square are known from other runs of such light, as another way to write the same thing from far. From memory. [Mine: that the count follows from comparing each way with each way]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"    | 5 | Light's own count is 1 | 590, 594 | charges never come free |","    | 5 | Light's own count is 1 (step 666: it follows from 1, and is off the list) | 590, 594 | charges never come free |")
c=r(c,"    | 7 | The count of the light of names, about 5 | 582, 586 |","    | 7 | The count of the light of names, about 5 (step 666: by 1 it would be 0.6 or less) | 582, 586 |")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-666\tIf each square is left alone or gone round in each round, each way counts once, and each is compared with each, light of one angle lets its charges go, in three readings of it and with no count put in; for the light of names the same rule gives a count of 0.6 or less, where nature asks for about 5\tchecks/EachOnceScan.py; checks/EachOnceLong.log\tfinite: lots on closed nets of 8 places in each of four directions for one angle and 6 for names, two starts for each, up to 6000 rounds\twhich of the three readings holds is open; the strength seen from far is by hand; the count of the light of names stays put in; the numbers hang on lots; no Lean and no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-662\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"5. Light's own count is 1.\n","5. Light's own count is 1. (Off the list by step 666: it follows from 1.)\n")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Light's own count follows (Jan 2, Pusey session, step 666)

For hard problem 3, and for the Lincoln session, whose guess it was.
- **Each square is left alone or gone round, each way counts once, and each is compared with each** (step 454). Then light of one angle lets its charges go, with no count put in (`checks/EachOnceScan.py`, `checks/EachOnceLong.log`). Three readings are tried, and it is so in all.
- **So item 5 is off the list of step 662.**
- **For the light of names the same rule gives a count of 0.6 or less,** and not 5. So item 7 is harder now.
- **Open:** which reading holds, and what is different with the light of names.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'AllOrNoneScan GetsHeavyScan','AllOrNoneScan GetsHeavyScan EachOnceScan'); open(p,'w',encoding='utf8').write(s)
