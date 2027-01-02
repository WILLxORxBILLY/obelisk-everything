def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **570. When is a thing told for good? When light goes off with it. What light was told does not come undone, and after a while nobody near can reach it. And who goes slowly is hardly told at all.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). In step 558 what one charge was told comes undone again, and steps 562 and 566 have charges at rest only. Now the charge goes.
  - *Admissible.* Light by the round of step 526, in lumps, as waves that go freely (the free end of step 562). A charge at one place. In the one way it stays. In the other it goes over to another place and comes back. After that it stands at the same place in both ways, and only light can tell them apart. Let M be the mean number of lumps by which the two lights differ. Then exp(-M/2) is left of being at both.
  - *Forced: what light was told stays told* (`told_stays`). Once the charge is at the same place in both ways, it gives both lights the same. So what lies between the two lights goes by the free round, and that keeps sizes. M is the same after each later round. [Lean, any light, any charges] So it does not come undone, as with the few charges of step 558. Counted: 0.2331 lumps after 0, 5, 10, 20 and 40 rounds. [`checks/ForGoodScan.py`]
  - *And it gets out of reach.* Of that difference 0.99 is less than 8 links away when the charge is back. After 10 rounds it is 0.20, after 20 rounds 0.08 and after 40 rounds 0.04. [Same program] By step 566 who does not reach it can not see both. Here nobody has to miss it by chance: it goes off as fast as anything can go (step 490).
  - *Forced: who goes slowly gives little* (`gentle`). What a trip gives to a wave is at most the sum of all changes of speed on the way, over the size of 1 - z for that wave. [Lean] So it is not being at another place that tells, but starting and stopping.
  - *Counted.* With the strength of step 550, over by one link and back, in 1, 4 and 16 rounds each: 0.54, 0.89 and 0.993 is left. Over by 4 links: 0.02, 0.02 and 0.84. [Same program] For slow trips M goes as 1 over the square of the time: 3.38 over T^2 for one link. One sum over long waves with no net gives 3.34.
  - *So there are two kinds of telling.* The light that stands round a charge goes along with it, and is undone when the charge comes back. The light that flies off is not. A thing that is moved gently, with no charge near by, can be at two places and come back, and still be at both. In the laboratory it is so with electrons that go by two ways. [Mine, a reading]
  - *Far is when, and not how much.* The Ellis session asks for a far that grows in the measure of the distance. The time to tell of step 558 does not: 13, 56 and 283 rounds for 2, 4 and 8 links. But the round in which most light comes by does: 13.6, 20.2, 26.9 and 33.4 for 12, 18, 24 and 30 links, which is 1.10 rounds for each link more. And it is nearly the same along a line of the net and aslant: 28.0, 27.6 and 27.9 rounds for three places that are 25 away by Pythagoras. [Same program] The net was there first, as Ellis says. So this does not make the near, it measures it.
  - *Why forward and not back?* The round can be run back as well, and then light comes in from all sides and the thing is at both again. That this is not seen is no law of the round. It is that no such light was there at the start. That is put in, here as in the rest of physics. [Mine, a reading]
  - *What is put in.* What steps 526, 550 and 562 put in. The trip is given, and light does not push back on the charge. The charge lies on two neighbours while it is between them, and no light at the start.
  - *What it does not say.* (1) Which of the two ways it is (step 566). (2) Trips over more than one link are not quite smooth on a net: from link to link there is a jolt, and so over by 2 links gives 20.3 over T^2 and not four times 3.38. (3) A closed net: there light comes round again. (4) The strength.
  - *Known.* That light which goes off takes the being at both with it, that the light which stands round a charge does not, and that it goes by the changes of speed, is known from the theory of light and charges: W. G. Unruh, "False Loss of Coherence", 2000, [doi](https://doi.org/10.1007/3-540-45369-5_7), and H.-P. Breuer and F. Petruccione, "Destruction of quantum coherence through emission of bremsstrahlung", Phys. Rev. A 63, 032102, 2001, [doi](https://doi.org/10.1103/physreva.63.032102). That both exist is checked in OpenAlex; what they say is from memory. [Mine: that the round of this net has it, and the bridge to who writes]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(4) Light that goes off and does not come back.","(4) Light that goes off and does not come back. (Step 570.)")
c=r(c,"(3) Charges that go, and light that goes off.","(3) Charges that go, and light that goes off. (Step 570: what such light was told stays told.)")
c=r(c,"That it writes as well is likely, and not shown.","That it writes as well is likely, and not shown. (Step 570 shows it, for a charge whose trip is given.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-570\tWhat light was told of where a charge was stays told once the charge is back, since the difference of two lights keeps its size in each round; it flies off and gets out of reach; a slow and smooth trip gives hardly anything, as 1 over the square of its time; and the light comes by at far places in the measure of the distance\tchecks/ForGood.lean (told_stays, by_parts, gentle); checks/ForGoodScan.py\tLean, Mathlib, any light and any charges; one charge, trips of 1, 2 and 4 links, 64 and 96 places each way, and one sum with no net beside it\tthe trip is given and light does not push back; no light at the start is put in; light in lumps as free waves; which way it is, is not said; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-566\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Told for good: light that goes off (Jan 2, Pusey session, step 570)

For hard problem 1, and for the Ellis session's far.
- **What light was told stays told** once the charge is at the same place in both ways (`checks/ForGood.lean`, `told_stays`). With few charges it came undone (step 558).
- **And it gets out of reach:** 0.99 of it is less than 8 links away at first, 0.08 after 20 rounds (`checks/ForGoodScan.py`).
- **Slow trips are hardly told** (`gentle`): as 1 over the square of the time. Light that stands round a charge goes back with it.
- **Far is when:** most light comes by 1.10 rounds later for each link more, along a line of the net and aslant. The net is given first.
- **Put in:** no light at the start. That is what makes it go one way only.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'BothAtOnce SeesBoth ','BothAtOnce SeesBoth ForGood '); s=r(s,'BothAtOnceScan SeesBothScan','BothAtOnceScan SeesBothScan ForGoodScan'); open(p,'w',encoding='utf8').write(s)
