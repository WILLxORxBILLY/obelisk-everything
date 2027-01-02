def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **634. Why is space the same everywhere, and why has it no more directions than it needs? Each fault in the net costs ways, and so does each open direction. So of all worlds in which a place keeps a record, the most ways are had with just three directions, and with no fault.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 630 left open why the net is the same everywhere, and how many directions it has.
  - *Admissible.* Points with n plain links, each of count 1. An open direction has two links at a place, forth and back. A direction that is rolled up has one link, to a partner. Steps in different directions are other, so squares add: 1 for each that is rolled up, and 4 sin^2 for each that is open (steps 490 and 502).
  - *Forced: to roll up never costs ways, and it gains if the direction was open* (`rolled_up`, `strictly`). An open direction gives 2 on the mean over all waves, but not the same to each, and the logarithm bends down. Two partners give 2 to each. [Lean, any waves, whatever the other directions are] So with n links the ways fall with each direction that is open.
  - *Counted.* For six links the logarithm of the ways for each point is 0.9730, 0.9624, 0.9503 and 0.9354 with 0, 1, 2 and 3 open directions. For twelve links each open direction more costs 0.0030 to 0.0036. [`checks/RolledUpScan.py`]
  - *So how many are open?* As few as can be. By step 630 something has to go on, or nobody reads. By step 618 a place that keeps a record by itself needs three things, silent to each other, and these are to go straight through. To go round a corner is none: the two ways there take each other away. What is left is one straight going for each open direction. So it needs three open ones, and a fourth costs ways and is not needed. That makes three, from both sides, and with no word on how strong light is (step 622). [Mine, a reading: that the weight of a world is its ways, among those in which a place keeps a record by itself]
  - *And why the same everywhere?* Counted on the closed net of 6 by 6 by 6 places. Take any two links and join their four ends the other way, with the signs that are best. Or turn the sign of one link. Of some 19,000 pairs by lot and 1,000 close by none gives more ways. The least loss is 0.26 in the logarithm of all ways. For one sign it is 0.40. [Same program] So the net with no fault is the best in its neighbourhood. A fault is not ruled out, but it costs.
  - *And what are the directions that are rolled up?* Each adds the square of its count to E^2 (`heavy`). [Lean] So it is a mass: it is the partner of step 502, and the pair of step 542. So what runs away in step 554, points that pair off, and a direction that rolls up are one thing. The count of ways would have all things heavy and the world small.
  - *So light things are those with nothing rolled up.* Why there are any is the question of step 554 again. By step 582 the mass of bodies can come out small, and that of one thing alone stays put in.
  - *What is put in.* That a place keeps a record by itself (step 618). That who reads is where the ways are, among such worlds (step 402). That links are plain, so that two go with each open direction. If counts could be shared out freely, more directions would cost less (step 626).
  - *What it does not say.* (1) That no other net is better farther off. Only changes of two links and of one sign are tried. (2) How many directions are rolled up. (3) Why each point has the same number of links. (4) How a net without fault comes to be.
  - *Known.* That rolled-up directions look like masses is the thought of T. Kaluza and O. Klein (1921 and 1926). From memory. [Mine: that the count of ways would roll them up, and that this and step 618 meet at three]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) How many directions. More cost less, and steps 618 and 622 are the grounds for three. (2) Why the net is the same everywhere.","(1) How many directions. More cost less, and steps 618 and 622 are the grounds for three. (Step 634: with plain links more cost more.) (2) Why the net is the same everywhere. (Step 634: each fault costs ways.)")
c=r(c,"(1) Why not more than three. (Step 622 has a ground for that.)","(1) Why not more than three. (Steps 622 and 634 have grounds for that.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-634\tAn open direction with two plain links has fewer ways than the same two links rolled up to partners, whatever the others are; so of all worlds in which a place keeps a record by itself those with just three open directions have the most; a rolled-up direction is a mass; and on a closed net of six links each change of two links and each turned sign costs ways\tchecks/RolledUp.lean (rolled_up, strictly, heavy); checks/RolledUpScan.py\tLean, Mathlib, any waves and any other directions; 6 to 12 links with up to 6 open directions; a closed net of 6 places each way, some 20000 changes of two links and every sign\trests on steps 618 and 402 as demands; links are plain; only changes close by are tried; how many directions are rolled up is open; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-630\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Three directions and no fault (Jan 2, Pusey session, step 634)

For hard problem 3, "why three" and "why the same everywhere".
- **Each open direction costs ways** (`checks/RolledUp.lean`, `rolled_up`, `strictly`): the same two links, rolled up to partners, have more.
- **So with step 618 it is three from both sides:** a record at a place needs three straight goings, and a fourth direction costs ways and is not needed. [A reading, on steps 402 and 618]
- **Each fault costs ways as well** (`checks/RolledUpScan.py`): of 20,000 changes of two links in a closed net none gives more, and no turned sign does.
- **A rolled-up direction is a mass** (`heavy`). So the runaway of step 554 and a direction that rolls up are one thing.
- **Open:** how many are rolled up, and why there are light things.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'ComesBack NobodyGoes ','ComesBack NobodyGoes RolledUp '); s=r(s,'ComesBackScan NobodyGoesScan','ComesBackScan NobodyGoesScan RolledUpScan'); open(p,'w',encoding='utf8').write(s)
