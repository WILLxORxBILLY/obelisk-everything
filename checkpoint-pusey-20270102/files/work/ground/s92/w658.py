def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **658. Why is anything heavy? Because light that holds its charges makes light things heavy, with no mass put in. In free light they stay light.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 654 has turned the question of step 554 round: to be light takes nothing, and to be heavy takes something more. Here is one way to it that takes no partner.
  - *Admissible.* Things that go by the steps of step 490, with no mass, on a closed net of 6 places in each of four directions. Light from full runs as in steps 586 and 590: the light of names of two alike, and the light of one angle, each with a count k. The things do not act back on the light.
  - *Forced: the law does not ask for a mass* (`no_mass`). Give all things a small mass m, and look at the mark of a mass: how much the one hand is turned into the other. For m = 0 it is 0, and with -m it is minus the same. [Lean, any waves] That is step 582 once more: no mass stays no mass.
  - *Forced: but it can stay as m goes to nothing* (`stays`). If as m gets small the share of waves with E up to m is at least r m, then the mark is at least r/2, however small m is. *And if no wave has E below some g, it goes to nothing with m* (`goes`). [Lean, any waves] So it hangs on waves that hardly turn, and on nothing else.
  - *Counted: in light that holds they pile up.* With no light the smallest E is 1 in this box. In the light of names with k = 0.45 it is 0.005, and the share of waves below 0.4, 0.2 and 0.1 is 0.102, 0.047 and 0.023: half as much for half the E. In the light of one angle with k = 0.8 and 0.95, where it holds its charges, it is the same. [`checks/GetsHeavyScan.py`]
  - *So the mark stays:* for m = 0.2, 0.1, 0.05 and 0.025 it is 0.42, 0.40, 0.38 and 0.37 in the light of names, and 0.46, 0.44, 0.43 and 0.43 in that of one angle with k = 0.8. [Same program]
  - *And in free light it goes.* With one angle and k = 1.1, where charges come free, it is 0.179, 0.098, 0.051 and 0.026, and with k = 1.5 it is 0.146, 0.076, 0.038 and 0.019: half as much for half the m, as with no light at all. [Same program] So the edge of step 590, where charges come free, is also the edge where things stay light.
  - *In a box that is too small it goes as well.* For the light of names with k = 0.55 and 0.6 it falls, and by step 586 the length of that light is 2.7 links for k = 0.575 and 3.7 for 0.6. Six places are not enough to tell.
  - *So why is anything heavy?* What feels light that holds is made heavy by it, and how heavy goes by the length of that light (steps 582 and 586), with no partner put in. What feels free light only stays as it is. So if it is light, it stays so. That fits with nature: the things in a proton are heavy in this way, and an electron is not. [Mine, a reading; what is said of nature is from memory]
  - *What is left of the list?* The partner counts are needed only for the mass of things that feel free light only, as the electron, and for the small part of the mass of the others that is not made so. That is step 554's question, and it is smaller now.
  - *And here the world does pick.* The law does not say which sign the mark has. A small push settles it, as with a magnet. So step 654's "nothing is singled out, in the world" does not hold for the hand, where light holds. That it holds for the directions is put in there.
  - *What is put in.* What steps 582 and 586 put in. That things do not act back. That the mark of a mass is a mass: that is not shown here by a thing that goes.
  - *What it does not say.* (1) The mass of an electron. (2) How heavy in numbers: the box is too small for it. (3) That the mark stays for an endless net. It is seen for one size.
  - *Known.* That waves which hardly turn pile up where light holds, and that this makes things heavy: T. Banks and A. Casher, 1980@BC@. That light things can get heavy by themselves, as in a magnet: Y. Nambu and G. Jona-Lasinio, 1961@NJ@. That both exist is checked in OpenAlex; what they say is from memory. [Mine: that the two edges are one on this net, and what it does to steps 554 and 654]

'''
L=dict(x.split('=',1) for x in open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/run658/fill',encoding='utf8').read().strip().split('\n'))
for a,b in L.items(): assert new.count('@'+a+'@')==1; new=new.replace('@'+a+'@',b)
assert '@' not in new
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(2) Why some things are heavy, and by how much (steps 502 and 554).","(2) Why some things are heavy, and by how much (steps 502 and 554). (Step 658: light that holds its charges makes them so.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-658\tThings with no mass get the mark of a mass by themselves in light that holds its charges, since waves that hardly turn pile up there, and do not in free light; so the edge at which charges come free is the edge at which light things stay light; no partner is put in\tchecks/GetsHeavy.lean (no_mass, stays, goes); checks/GetsHeavyScan.py\tLean, Mathlib, any waves; lots on a closed net of 6 places in each of four directions, four counts for each of two kinds of light\tone size of box, too small for the larger counts of the light of names; things do not act back; that the mark is a mass is not shown by a thing that goes; the mass of an electron stays put in; the numbers hang on lots; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-654\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Why is anything heavy? (Jan 2, Pusey session, step 658)

For hard problem 3, and for the Lincoln session's partner counts.
- **The law asks for no mass** (`checks/GetsHeavy.lean`, `no_mass`). **But where waves that hardly turn pile up, the mark of a mass stays** as the mass put in goes to nothing (`stays`, `goes`).
- **They pile up in light that holds its charges, and not in free light** (`checks/GetsHeavyScan.py`).
- **So what feels light that holds gets heavy by itself,** with no partner. What feels free light only stays light.
- **The partner counts are left for the electron** and its like.
- **Open:** the mass of an electron, and the same in a larger box.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'SameAgain AllOrNone ','SameAgain AllOrNone GetsHeavy '); s=r(s,'SameAgainScan AllOrNoneScan','SameAgainScan AllOrNoneScan GetsHeavyScan'); open(p,'w',encoding='utf8').write(s)
