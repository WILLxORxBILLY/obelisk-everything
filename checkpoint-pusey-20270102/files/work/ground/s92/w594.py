G='/tmp/claude-0/s/503938981348/scratchpad/work/ground/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **594. Light and things in one run: @HEAD@** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 590 put two counts together by hand, and read from it that a count of 1 with things is on the free side. This step has both in one run.
  - *Admissible.* The light of one angle with a count k on each link, as in steps 586 and 590. Things on the points of the same closed net: one number with an i at each point, steps of 1/2 with the signs of a winning ring, and a mass of 0.1. The full table of the things is used in each step, so nothing is left out of what they do to light. In four directions that is four alike. For two alike, as in step 578, the root of their weight is taken.
  - *The pull is checked:* what the things and what light do to the angles is the change of their cost. [`checks/LightAndThingsScan.py`]
  - *Counted, on a net of 6 places in each of four directions* (`checks/LightAndThingsLong.log`, the same program as `python3 LightAndThingsScan.py 6 400`). The mean of one square, and what one link more costs at 2 links. Where light is held the first is low and the second high.

    | count k | no things | two alike | four alike |
    |---|---|---|---|
@TABLE@
  - *So things move the edge down.* @EDGE@ The 1.01 of light alone is from step 590.
  - *And that is more than step 590 had by hand.* @MORE@
  - *So a count of 1 is enough, if there are things.* "Each way counts once" can hold for light as it stands. Light alone with that count would hold its charges. With two alike it lets them go. [Counted for one mass and a small net. Mine, a reading, for "can hold"]
  - *What is put in.* What steps 586 and 590 put in. That the four directions count alike, for things as well. That two alike are the root of four: that is a usual short cut, and it is not shown here to be the net of step 490.
  - *What it does not say.* (1) Heavier things do less. How much less is not counted. (2) How strong a charge is from far in such a run: 6 places are too few for that. (3) The form of the cost of a square is put in, and the edge hangs on it. (4) Why light has the count 1.
  - *Known.* That things of mass 0.10 move the edge, and that it stays sharp, was found on a net of 8 places each way: J. B. Kogut and E. R. Dagotto, "First-order phase transition in compact lattice QED with light fermions", Phys. Rev. Lett. 59, 617, 1987, [doi](https://doi.org/10.1103/physrevlett.59.617). [Abstract read in OpenAlex. Mine: what it says for a count of 1]

'''
k=c.index('- **598. '); assert c[k-2:k]=='\n\n'
L=dict(x.split('=',1) for x in open(G+'run594/fill',encoding='utf8').read().strip().split('\n'))
for a,b in L.items():
    if '@'+a+'@' in new: new=new.replace('@'+a+'@',b.replace('\\n','\n'))
assert '@' not in new; c=c[:k]+new+c[k:]
c=r(c,"(1) A run with light and things together. That would show on which side count 1 with things is.","(1) A run with light and things together. That would show on which side count 1 with things is. ("+L['NOTE']+")")
c=r(c,"At 4 links the stray is too large to say.","At 4 links the stray is too large to say: what stays there is 0.026, give or take 0.179, and that does not tell it from nothing (the framework session presses this). Step 590 has four counts more on this side, at 2 and 3 links.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-594\t"+L['ROW']+"\tchecks/LightAndThingsScan.py; checks/LightAndThingsLong.log\tfinite: lots on closed nets of 4 and 6 places in each of four directions, five counts, with no things, two alike and four alike, the full table of the things in each step\tone mass, 0.1; a small net; two alike as the root of four is a short cut; the form of the cost of a square is put in; why light has the count 1 is open; no Lean and no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-590\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"[A reading; light and things are not in one run yet]","["+L['NOTE']+"]")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Light and things in one run (Jan 2, Pusey session, step 594)

For hard problem 3, and for the Lincoln session's "each way counts once".
- '''+L['SHARED'].replace('\\n','\n')+'''
- **One mass, 0.1, and a small net.** Kogut and Dagotto found the same kind of edge in 1987 on a larger one.
- **Open:** why light has the count 1, heavier things, and the strength from far in such a run.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'NoFreeScan OwnCountScan','NoFreeScan OwnCountScan LightAndThingsScan'); open(p,'w',encoding='utf8').write(s)
