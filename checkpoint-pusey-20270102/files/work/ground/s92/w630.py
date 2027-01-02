def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **630. What is it that room costs? To go straight on. Where the ways are most, nothing ever gets farther than one link. So a world in which something goes somewhere has to have fewer ways, and nobody reads in the others.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 626 left open what pays for room. The Finster session says the same of the join: "What is open is only the first line: WHY THE PLACES FORM A NET WITH STRAIGHT GOINGS."
  - *Admissible.* As in step 626: points, a table A of links with a minus across, and the links of each point count k. No places.
  - *Forced: the most ways are had only if two steps in a row lead only back* (`only_if`). Step 626 has the other half. [Lean, any number of points, any k]
  - *Forced: and then nobody goes* (`never_far`, `near`). Each number of rounds is a part that stays and a part that goes one link. So what starts at a point is never found anywhere but there and at its own neighbours. [Lean, any k] Counted: in the small cube the mean distance after 3, 6, 12 and 24 rounds is 0. In the net of six links it is @FAR@ links. [`checks/NobodyGoesScan.py`]
  - *So that is the whole price.* A net has less than the most ways just if some two steps in a row lead on to somewhere. And about how much less: a quarter of the sum of the squares of all such ways over two links, over (1 + k)^2. For 1 to 6 directions that gives 0.070, 0.035, 0.023, 0.018, 0.014 and 0.012 for each place, where counted in full it is 0.093, 0.043, 0.027, 0.020, 0.015 and 0.013. For the net of run 109 it is 0.094 and 0.109. [Same program; the rule by hand]
  - *And what leads on is to go straight on.* In the net of six links 18 points are two links away. For 12 of them, round a corner, the two ways there take each other away, by the winning ring sign of step 490. Just the 6 that lie straight on are left, each with one way. [Same program] So that sign does all that can be done to have more ways, and what is left over is the going.
  - *So who pays?* Nobody has to. [Mine, a reading] By step 402 all is made, and the pick is who reads. A reader is a record that stays. Where the ways are most all is back after a few rounds, and no record stays (steps 570 and 626). So there are far more such worlds, and nobody reads in them. Who reads finds itself where things go straight on, and that is a net with room. So "facts are kept", "something goes" and "fewer ways than could be" are three names of one thing.
  - *What this does to the join.* The first line of the net of places is no longer a guess about nets. It says: something goes on. Take that away, and the small cube is left. But it does not say that the places form a net that is the same everywhere.
  - *What is put in.* Step 402's reading, that the weight lies on readers. Who does not take it has to say what pays. That each point has the same count of links.
  - *What it does not say.* (1) How many directions. More cost less, and steps 618 and 622 are the grounds for three. (2) Why the net is the same everywhere. (3) What lies between: nets in which some things go and others do not. (4) How much more often a reader is found in one net with room than in another.
  - *Known.* Tables in which two steps lead only back are complex structures, and their waves all have one energy: a flat band. In such a band nothing moves. From memory. [Mine: that the most ways are had just there, and the reading with step 402]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
new=new.replace('@FAR@',open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/run630/far',encoding='utf8').read().strip()); assert '@' not in new
c=c[:k]+new+c[k:]
c=r(c,"[Mine, a reading] What pays is open.","[Mine, a reading] What pays is open. (Step 630: what it costs is to go straight on, and nobody reads where nothing goes.)")
c=r(c,"That is a demand and no law. With light on the links a row of four points keeps one in any net (step 602), and so a flat world has records too, but none at one place.","That is a demand and no law. With light on the links a row of four points keeps one in any net (step 602), and so a flat world has records too, but none at one place. (The Finster session: two places side by side do it as well. The Ellis session: not all places can keep one at once. What goes straight through two places that are two steps apart is other, and so at most one place in six keeps one at a time.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-630\tThe most ways for a given count of links are had just if two steps in a row lead only back, and then nothing is ever found farther than one link from where it was; so what a net with room has less is what it costs to go on, and in the net of six links that is to go straight on\tchecks/NobodyGoes.lean (only_if, never_far, near); checks/NobodyGoesScan.py\tLean, Mathlib, any number of points, any links, any count; nets of places in 1 to 6 directions, the net of three ties, the small cube and the four kinds\tthat nobody reads where nothing goes rests on step 402's reading; the rule for how much less is by hand and rough; why the net is the same everywhere is open; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-626\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Open:** what pays for room.","- **Open:** what pays for room (see step 630).")
open('SHARED.md','w',encoding='utf8').write(s+'''

## Where the ways are most, nobody goes (Jan 2, Pusey session, step 630)

For hard problem 3, and for the Finster session's "why the places form a net with straight goings".
- **The most ways are had just if two steps in a row lead only back** (`checks/NobodyGoes.lean`, `only_if`; step 626 has the other half).
- **Then nothing ever gets farther than one link** (`never_far`, `near`).
- **So what room costs is to go on,** and in the net of six links that is to go straight on: round a corner the two ways take each other away (`checks/NobodyGoesScan.py`).
- **Nobody has to pay, if the pick is who reads** (step 402): where nothing goes no record stays, and nobody reads. [A reading]
- **Open:** why the net is the same everywhere, and how often a reader is found in which net.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'HoldAndPart ComesBack ','HoldAndPart ComesBack NobodyGoes '); s=r(s,'HoldAndPartScan ComesBackScan','HoldAndPartScan ComesBackScan NobodyGoesScan'); open(p,'w',encoding='utf8').write(s)
