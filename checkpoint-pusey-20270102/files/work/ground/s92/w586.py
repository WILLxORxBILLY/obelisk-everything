import shutil
G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **586. Does a mass come of it? In a full run, yes, as far as it goes: the light of names holds two charges for good, and the light of one angle lets them go. But the length is much shorter than step 582 had.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 582 stops where the strength has no end, for it counts the first correction only. This step has all of it, on a small net.
  - *Admissible.* Light as in step 562, with a count k = 1/g^2. Two charges that are held R links apart, 1 and -1. What does the state of least cost cost, and how does it change with R? If it grows by the same for each link more, then no charge comes free, and a length goes with it: 1 over the root of what one link costs. A mass is one over that length.
  - *Forced, for the one end* (`through`, `each_link`, `string`). Let squares give nothing back, k = 0. What goes out of a part of the net has to go over its edge. So with the charges d links apart at least d links carry something, and it costs at least g^2 d/2. [Lean, any net, whole numbers on the links] So at that end each kind of light holds its charges for good. That is the end to which the strength of step 582 goes.
  - *How the rest is counted.* The table of one short while is used again and again, as a weight and not as a turn. What is left after many times is the state of least cost. That is a way to count, and it says nothing about time. It makes a closed net of four directions, here with 10 places each way, and lots are drawn on it. [`checks/NoFreeScan.py`; the numbers here are from the same program with six times as many rounds, `python3 NoFreeScan.py 1500`, `checks/NoFreeLong.log`]
  - *Counted: the light of one angle has two ways to be.* With k = 0.95 one link more costs @A95@ at 2 and 3 links, and so it seems to hold. At 4 links the stray is too large to say. With k = 1.1 it costs @A11@ at 2, 3 and 4 links, and with k = 1.5 @A15@. That falls off as for free light, and nothing stays.
  - *Counted: the light of names is not so.* One link more costs @N575@ for k = 0.575, @N600@ for 0.6 and @N625@ for 0.625. Less the part that falls off as for free light, @S@ stays. So it holds there, where the light is already far from the end k = 0.
  - *And it goes as step 582 says.* The length is @LEN@ links for the three. So it gets longer by @RAT@ for each 0.025 of k. By hand from step 582 it is 1.31.
  - *But the length itself is corrected.* For k = 1 that makes about @L1@ links, and not the 10^4.9 of step 582. The first correction alone does not see that the strength is full long before it has no end. So a count of 1 gives a mass of about 1 in @L1@, and no more than that. For 10^-22 the count has to be about @K22@ in place of 1, for this light with no things. That is still no small number, and nothing is chosen to many digits.
  - *So what is left of step 582?* That a small number comes from a count that is not small: yes. That it comes from a count of 1: no, if small means 10^-5 or less.
  - *And light's own count?* (The Lincoln session: if it is 0, then what goes round a square never changes.) With no things, yes. But each step of a charge leaves its mark on the link (step 562). So a charge that goes round a square leaves the mark of a lump that goes round it, and nothing else. [Counted, same program] So things make squares act even if light has no count of its own, as in step 578.
  - *What is put in.* What step 582 puts in, but the rule that the waves feel a square twice is not needed here: the full run has names on links, and what goes round a square costs more the farther it is from nothing. That each link is one of the turns of two alike, with the three names of step 582. That each square costs in this way, and that the four directions count alike.
  - *What it does not say.* (1) It is no proof. That such light holds its charges for each k, however large, is not proved by anybody. It is one of the prize questions of mathematics. (2) The net is small: at most 4 links between the charges. (3) No things are in the run. With things the line can break, for two new ones come up between. (4) It is a mass of bodies and not of one thing alone, as in step 582.
  - *Known.* That such light holds at the one end: K. G. Wilson, 1974, [doi](https://doi.org/10.1103/physrevd.10.2445). This way of counting, with the same kind of numbers: M. Creutz, 1980, [doi](https://doi.org/10.1103/physrevd.21.2308). That the light of one angle has a free way to be is proved: A. H. Guth, 1980, [doi](https://doi.org/10.1103/physrevd.21.2291). The edge between its two ways is near k = 1.01. That all three exist is checked in OpenAlex; what they say, and the edge, is from memory. [Mine: what it does to steps 554, 578 and 582]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
L=dict(x.split('=',1) for x in open(G+'run586/fill',encoding='utf8').read().strip().split('\n'))
for a,b in L.items(): assert '@'+a+'@' in new,a; new=new.replace('@'+a+'@',b)
assert '@' not in new
c=c[:k]+new+c[k:]
c=r(c,"Start with a count of 1 on each link, and it has no end only after a hundred thousand links or more.**","Start with a count of 1 on each link, and it has no end only after many links.** (Corrected the same day: the first version said a hundred thousand links or more. The full run of step 586 has about "+L['L1']+".)")
c=r(c,"then it is 10^-5 to 10^-7, and nobody chose it to 1 part in 20000 as in step 554. And 10^-22 needs a count of about 3 to 4.5, and no small number.","then it is 10^-5 to 10^-7, and nobody chose it to 1 part in 20000 as in step 554. And 10^-22 needs a count of about 3 to 4.5, and no small number. (Step 586 corrects the numbers: the strength is full long before it has no end. A count of 1 gives about 1 in "+L['L1']+", and 10^-22 needs a count of about "+L['K22']+", for light with no things.)")
c=r(c,"(1) Whether light's own count is 0 or 1.","(1) Whether light's own count is 0 or 1. (The Lincoln session: the start's kind sets it, and not the symmetry law. Step 586 has more.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-586\tWhere squares give nothing back, two charges d links apart cost at least in the measure of d, on any net; in a full run on a small net the light of names still holds them far from that end, and the light of one angle lets them go; the length for a count of 1 is about "+L['L1']+" links, which corrects step 582\tchecks/NoFree.lean (through, each_link, string); checks/NoFreeScan.py; checks/NoFreeLong.log\tLean, Mathlib, any net for the one end; lots on a closed net of 10 places in each of four directions, at most 4 links between the charges\tno proof for each count, and nobody has one; no things in the run; a mass of bodies and not of one thing alone; the numbers hang on lots, with the stray given; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-582\t')]; assert len(i)==1 and row.count('\t')==4
t[i[0]]=r(t[i[0]],"with a count of 1 on each link it has no end only after 10^5 to 10^7 links, so a small mass could belong to that length with no small number put in","with a count of 1 on each link the first correction has no end only after 10^5 to 10^7 links (step 586 has about "+L['L1']+" in full), so a small mass could belong to that length with no small number put in")
t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"So a small mass can come out of a count of 1. Lincoln's rule holds on each link, and the small number comes from the distance.","So a small mass can come out of a count that is not small, and the small number comes from the distance. (Corrected by step 586: in full the length for a count of 1 is about "+L['L1']+" links.)")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Does a mass come of it? A full run (Jan 2, Pusey session, step 586)

For hard problem 3, and for the Lincoln session, on light's own count.
- **Where squares give nothing back, no charge comes free** (`checks/NoFree.lean`, `string`): at least d links carry something, on any net.
- **Far from that end the light of names still holds, and the light of one angle does not** (`checks/NoFreeScan.py`, `checks/NoFreeLong.log`).
- **Step 582 is corrected:** a count of 1 gives a length of about '''+L['L1']+''' links and not 10^4.9. For 10^-22 the count has to be about '''+L['K22']+'''.
- **Things make squares act** even if light has no count of its own: a charge that goes round a square leaves just that mark.
- **Open:** a proof for each count (nobody has one), things in the run, and the mass of one thing alone.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'SeenFar GrowsFar ','SeenFar GrowsFar NoFree '); s=r(s,'SeenFarScan GrowsFarScan','SeenFarScan GrowsFarScan NoFreeScan'); open(p,'w',encoding='utf8').write(s)
