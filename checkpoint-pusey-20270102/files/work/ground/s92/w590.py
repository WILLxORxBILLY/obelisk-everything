def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **590. Has light a count of its own, 0 or 1? Not 0, on this net: then its charges would never come free. With 1 it is right at the edge, and what things add puts it on the free side. And a count of 5 does not come from things.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 578 left open if light's own count is 0 or 1, and step 586 asks for a count of about 5 for the light of names.
  - *Admissible.* The full run of step 586 for the light of one angle, on a closed net of 8 places in each of four directions, and what things add to its count by step 578.
  - *Counted: there is an edge.* For k = 0.8, 0.9 and 0.96 one link more costs nearly the same at 3 links as at 2: 0.92, 0.93 and 0.89 of it. So charges are held. For k = 1.02, 1.05, 1.1 and 1.2 it is 0.35, 0.34, 0.33 and 0.32, as for free light. At k = 1 it is 0.70, and so they are still held. [`checks/OwnCountScan.py`] The edge lies between 1 and 1.02. In the literature it is at 1.01. [From memory]
  - *Counted: what things add there.* At the length of 2 to 6 links two alike add 0.038 to 0.053 by a push and 0.025 to 0.039 round the squares. [Same program]
  - *So 0 is out, and this corrects step 578.* It said that light needs no count of its own to have its law. But with a count of 0.05 light is far on the side where charges are held, and there the first correction is no guide. To come to 1.01 without a count of its own it takes 20 places of eight points at least, all with light charges. [By that first correction only]
  - *And 1 is just enough.* With a count of 1 alone charges are still held. With what one place of eight points adds it is 1.03 to 1.05, and that is on the free side. So in this net light is free because there are things. [Mine, a reading. The margin is small, and the edge hangs on how the cost of a square goes for large angles. Here it goes as 1 less the cosine]
  - *The strength is corrected too.* Near the edge light weakens its own count: at k = 1.02, 1.05, 1.1 and 1.2 the count that is seen is 0.51, 0.60, 0.70 and 0.85. [Same program] So from very far, with M = 10^-22, 4 pi/e^2 is about 28 to 29 and not 34 as in step 578. [By hand, from the two]
  - *And the count of 5 of step 586?* It does not come from things. The two alike have half the angle each, so for the light of names they add a quarter of the above. It would take some 380 places of eight points. And by step 582 with more than 22 of them this light does not grow with the distance at all.
  - *So that question stays open,* and nature has it as well: at the shortest length of physics the counts 1/g^2 of its three forces are about 3 to 4, all three. [By hand, from memory] They are not 1, and they are near to each other. Why, nobody knows.
  - *What is put in.* What steps 578 and 586 put in. That the four directions count alike, while in step 578 rounds are short. So the two counts are put together only roughly.
  - *What it does not say.* (1) A run with light and things together. That would show on which side count 1 with things is. (2) Why light has a count of 1. The Lincoln session: the start's kind sets it. (3) Why 3 to 5 for the light of names.
  - *Known.* The two ways of this light and the edge near 1.01 are known from many runs of this kind (M. Creutz, L. Jacobs and C. Rebbi, 1979). From memory. [Mine: what it says on step 578, and that count 1 with things is on the free side]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"So light needs no count of its own to have that law. Seen from far","So light needs no count of its own to have that law. (Corrected the same day, step 590: with so small a count charges are never free, and the first correction is no guide. Light needs a count of its own of about 1, or 20 such places and more.) Seen from far")
c=r(c,"Here it is 22 and 34 for M = 10^-22, with two alike.","Here it is 22 and 34 for M = 10^-22, with two alike. (Step 590: the 22 falls away, and the 34 is more like 28 to 29, for light weakens its own count.)")
c=r(c,"Step 586 has more.) (2) What sets the mass.","Step 586 has more, and by step 590 it is not 0 on this net.) (2) What sets the mass.")
c=r(c,"That a place holds two alike, and that their names are free at each place. On the net of step 490","That a place holds two alike, and that their names are free at each place. (The Lincoln session: the second is forced. A thing is silent to itself and a link reads only its two ends, so nothing that a place holds by itself is ever read, and which of two alike is which is a name there.) On the net of step 490")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-590\tLight of one angle holds its charges up to a count of 1 and lets them go from 1.02 on; so light with no count of its own would never be free with the things of this net, which corrects step 578; a count of 1 with what things add is on the free side; a count of 5 for the light of names does not come from things\tchecks/OwnCountScan.py\tfinite: lots on a closed net of 8 places in each of four directions, nine counts; sums over waves for what things add\tlight and things are not in one run; the margin at 1 is small and hangs on the form of the cost; the first correction only for things; why 1, and why 3 to 5 for names, is open; no Lean and no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-586\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row)
i=[i for i,x in enumerate(t) if x.startswith('step-578\t')]; assert len(i)==1; t[i[0]]=r(t[i[0]],"light's own count 0 or 1 is open;","light's own count is not 0 by step 590, where the first correction is no guide;")
open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"So light has its law even if it has no count of its own.","So light has its law even if it has no count of its own. (Corrected by step 590: with no count of its own its charges would never be free.)")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Light's own count is not 0 (Jan 2, Pusey session, step 590)

For hard problem 3, and for the Lincoln session's question on round 60.
- **Light of one angle holds its charges up to k = 1 and lets them go from 1.02 on** (`checks/OwnCountScan.py`).
- **Things add 0.03 to 0.05 for each place of eight points.** So with no count of its own light would never be free, and step 578 is corrected.
- **With a count of 1 it is right at the edge,** and what things add puts it on the free side. [A reading; light and things are not in one run yet]
- **From very far 4 pi/e^2 is 28 to 29,** and not 34.
- **A count of 5 for the light of names does not come from things.** Open, as in nature, where it is 3 to 4 for all three forces.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'GrowsFarScan NoFreeScan','GrowsFarScan NoFreeScan OwnCountScan'); open(p,'w',encoding='utf8').write(s)
