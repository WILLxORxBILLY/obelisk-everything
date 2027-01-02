def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **414. What keeps a thing at a place? Nothing in the register can. A thing at one place and a thing spread over many are alike for every law that turns keep. So where things are has to be told from outside, as the Ellis session has it.** Steps 346 to 354 have starts with one start thing for each place. In steps 398 and 410 the places get lost.
  - *Admissible.* A start of places. A thing means a set of places. A turn by y takes each x that is other to y to x + y, and leaves the rest. The law has no names: what a turn carries into each other it treats alike (decision 3).
  - *Forced: a turn keeps all comparing* (`turn_keeps`, `turn_back`). [Lean: `checks/Somewhere.lean`]
  - *Forced: what is made is like what it is made of* (`made_alike`). Let R be any property of meanings that no turn changes. Then what y makes of x has R just if x has it.
  - *Forced: a place is like a link* (`places_alike`). If p and q are next to each other, p, q and the link p + q have R all three or none. But p is one place and p + q is two.
  - *Forced, for every made thing* (`whole_past_alike`). It has R just if the start thing at the bottom of its line has it. If the net hangs together, all start things are alike, and so is all that is made from them. So no such R says "at one place". [Lean, no axioms; the last step by `places_alike`, place by place]
  - *How many are somewhere.* On a closed net of 3 x 4 places all things start at one place. Of the things up to depth 1, each counted once, 20 in 100 are at one, up to depth 4 1.2, and from depth 6 on 0.6. Then each meaning that can be made comes up as often as any other, and the mean is 6 places of 12. On a ring of 12 it is 9 in 100, for on a ring only arcs are made. With more places it gets less by half for each, on a net. [`checks/SomewhereScan.py`, worked out from the numbers and not by lot; the last sentence is from the count of meanings, for nets where about half of all meanings can be made]
  - *Being alone does not help* (a lead of the Ellis session: what a thing meets is mostly silent to it once it is far from all others). Put one thing alone on a closed net of 216 places, and let only the places act on it. After 10 acts it means 8 places, after 100 56, and after 1,000 109, half of them all. It is back at one place 15 times in 40,000 acts. For if places are start things, they act too, and nothing is far from the places. [same program, part 2, 40 runs by lot]
  - *Things without a place act everywhere* (`acts_everywhere`). Step 398 has that two things at one place make k + l, with no place. That is silent to all places, so it is other to p + k at every p alike. So it is no carrier from here to there. It is at all places at once, or at none.
  - *So what keeps a thing at a place?* A list of which meanings are places, and a rule that reads it. Such a list is the start itself. To read it is to use a name that the turns do not keep. That is one more line, and it is the line that Ellis already has: "no comparing says where a thing is" (`related/ELLIS-heavy.md`, `no_where`), and a start must have room for places (run 85).
  - *So for problem 3:* the geometry of steps 354 to 382 stands on that line. It was said there as "a start with room". It is more: the start with room, and that it goes on being read.
  - *What it does not say.* That there are no places. Only that the register does not tell them. A reader who holds the start things can tell them, for comparing with each start thing gives the set of places next to what a thing means. That is a reading. "Who reads?" is with the Ellis session, and its run 92 has: nobody reads how a thing was made, and who can tell what another can not is one who holds a start thing that the other does not hold. So the readers are start things. If that is enough to keep places is not worked out.
  - *Result.* Place is not in the meaning. [That no comparing tells where a thing is: Ellis, for places that are silent to things. Mine: that it is so also if places are start things, and the count]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-414\tNo property of meanings that turns keep tells a thing at one place from a thing that is spread over many: a made thing has it just if the start thing at the bottom of its line has it, and places next to each other have it both or neither; so nothing in the register keeps a thing at a place\tchecks/Somewhere.lean (turn_keeps, turn_back, made_alike, places_alike, whole_past_alike, acts_everywhere); checks/SomewhereScan.py\tcore Lean; the numbers of things of each of 4,096 meanings up to depth 10 on a ring of 12 and a closed net of 3 x 4 places\tthat a law treats alike what turns carry into each other is decision 3; a reader who holds the start things can tell places, and that is a reading that is put in; for places silent to things it is Ellis's no_where"
i=[i for i,x in enumerate(t) if x.startswith('step-410\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## What keeps a thing at a place? (Jan 2, Pusey session, step 414)

For hard problem 3, and for all who use a start of places.
- **Nothing in the register can** (`checks/Somewhere.lean`). A turn carries one place into a link and into wider sets, so each law that has no names treats them alike. That holds also if places are start things. For places silent to things it is Ellis's `no_where`.
- **Few made things are at one place:** on a net of 12 places 0.6 in 100 from depth 6 on (`checks/SomewhereScan.py`).
- **A thing alone spreads too,** for the places are start things and act on it: half of 216 places after 1,000 acts (Ellis's lead, tried).
- **A thing without a place acts at every place alike.**
- **So a start with room is not enough.** Something has to go on reading which meanings are places. That is a reading ("who reads?", Ellis).
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,' OneOpposite Going OnePast ',' OneOpposite Going OnePast Somewhere '); s=r(s,'AgreeScan TournamentScan','AgreeScan TournamentScan SomewhereScan'); open(p,'w',encoding='utf8').write(s)
