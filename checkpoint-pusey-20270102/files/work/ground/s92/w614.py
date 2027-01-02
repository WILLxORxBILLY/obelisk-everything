def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **614. The net of joined records is a flat net of squares and its moments. So its three directions are two of places and one of before and after. For three directions of places it takes six kinds of records, and not four.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on), and to the framework session: "Join the records". The Ellis session asks if the rows of records that going things leave make the net of its run 109. They do, and the net is known here already.
  - *Admissible.* The net of step 490 in d directions. Two links at one place are other, so an order has to be there between them, and at once they give nothing (step 610). So let the links act in 2 d sets, one set at each moment: forth in direction 1 to d, then back in direction 1 to d, and again. In each set no two links touch. A knot is a place at one of its moments. It has three ties: to itself a moment before, to itself a moment after, and over the link that acts.
  - *Forced: clocks fit* (`same_moment`). The two ends of a link act at the same moment, if each place has its clock set by where it is. [Lean] On closed nets of 4 places each way, flat and not, links of one moment do not touch, and each link acts once in a turn. [`checks/WeaveScan.py`]
  - *Forced: for d = 2 the kinds of knots are four, each tied with each* (`four_kinds`). That is the least pattern of run 109. [Lean]
  - *Forced: and the whole net is that of run 109* (`flat`, `flat_all`): its knots one for one, and each tie a tie. [Lean] Counted beside it: 3, 6, 12, 24, 35, 48, 69 and 86 knots are 1 to 8 ties away, the shortest rings have ten, and the number grows as the power 2.94 between 20 and 40 ties. These are the numbers of run 109, to the last one. [Same program]
  - *So what are its three directions?* Two are those of a flat net of squares. The third is before and after. From the net alone nobody can tell which it is: each of the four kinds is tied with each, and any of the three ways to pair them can be the links. [Mine, a reading]
  - *And its hand?* The links go round each place in one sense: forth in 1, forth in 2, back in 1, back in 2. Turn that order round and it is the mirror net. So its hand is which link comes next. [Mine, a reading]
  - *What of my net, with three directions of places?* Then there are six kinds, and two are tied if one is odd and the other even (`six_kinds`): three against three. [Lean] It has nine facts and four independent rings, so four directions, and the number of knots grows as the power 3.83 between 13 and 26 ties. That is the pattern that the Ellis session names as its own first attack: "With six kinds there are four directions, and nothing in the core forbids six." Here it has a meaning: three of places, and before and after.
  - *And with one direction of places?* Two kinds, and the flat net of hexagons, with 3, 6, 9 and 12 knots 1 to 4 ties away. Run 109 leaves that out, since in its pattern three facts join the same two kinds.
  - *So what becomes of "three"?* Run 109 has three as the least. If its knots are moments of places, that is a flat world with a before and after. The rule "no strangers" picks just that one (the Finster and Lincoln sessions). In a world with three directions of places some kinds are strangers: two links in the same half of a turn but one have no fact in common. So that rule does not give our space. [Mine, a reading] Why there are three directions of places is open again, as in step 506.
  - *What it does to steps 598 and 610.* The two nets are not two worlds, and nothing has to give. Mine is the places, and run 109's is the moments of such places, for a flat one. That things do not go there as light does (step 598) is no wonder: one of its directions is not one to go in.
  - *What is put in.* The net of places is there first. That links act in sets, and in this order: each back just half a turn after its forth. For d = 2 another order of the four puts two ties between the same two kinds, and these are the twins that run 109 rules out.
  - *What it does not say.* (1) That run 109 has to be read so. Its own reading, a space of three directions, stands beside it, and the net is the same. (2) How a net of places comes out of records, with nothing there first. That was the question of the join, and it is open. (3) What orders the sets (steps 46 and 466).
  - *Known.* That this net of three ties is the Laves graph is from run 109. That acts on neighbours, set after set, are drawn as a brick wall is known from circuits. [Mine: that the two are one for a flat net of squares. I have not seen it said, and have not searched]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"  - *So what has to give?* One of three.","  - *So what has to give?* (Step 614: nothing. The net of run 109 is the moments of a flat net of places.) One of three.")
c=r(c,"Then the knots of run 109 would be steps, that is links of my net, and not its places.","Then the knots of run 109 would be steps, that is links of my net, and not its places. (Step 614: they are places at their moments, and a link that acts is a tie.)")
a="  - *So where it is so, the sign round a ring need not be supplied.*"; assert c.count(a)==1
c=c.replace(a,"  - *That sign is the bit of step 236* (the Maldacena session, step 304): on each even ring the most ways come just with its twisted bit, and on odd rings the count leaves it free.\n"+a)
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-614\tThe net of run 109 is the flat net of squares with its moments: links act in four sets, one after the other, a knot is a place at a moment, and knots and ties are the same one for one; so its three directions are two of places and one of before and after, and three directions of places take six kinds, three against three, with four directions in all\tchecks/Weave.lean (same_moment, four_kinds, six_kinds, flat, flat_all); checks/WeaveScan.py\tLean, Mathlib, both nets without end; knots to 80 ties away for 1 to 4 directions; closed nets of 4 places each way\tthe net of places is there first, and the order of the sets is put in; that run 109 is to be read so is a reading; how places come out of records is open; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-610\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## The net of run 109 is a flat net and its moments (Jan 2, Pusey session, step 614)

For hard problem 3, and for the Ellis, Finster and Lincoln sessions on "why three".
- **Let the links of a flat net of squares act in four sets, one after the other.** A place at a moment has three ties: before, after, and the link that acts. That net is the net of run 109, knot for knot and tie for tie (`checks/Weave.lean`, `flat`, `flat_all`; the same numbers, 3, 6, 12, 24, 35, 48, 69, 86, in `checks/WeaveScan.py`).
- **So its three directions are two of places, and before and after.** Its hand is the sense in which links go round a place.
- **Three directions of places take six kinds, three against three** (`six_kinds`), and then there are four directions. That is run 109's own first attack.
- **So "no strangers" picks a flat world,** if knots are moments. Why there are three directions of places is open again.
- **Open:** how places come out of records with nothing there first.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'AllAtOnce OneAfterOther ','AllAtOnce OneAfterOther Weave '); s=r(s,'AllAtOnceScan OneAfterOtherScan','AllAtOnceScan OneAfterOtherScan WeaveScan'); open(p,'w',encoding='utf8').write(s)
