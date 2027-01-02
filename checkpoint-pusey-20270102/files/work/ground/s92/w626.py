def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **626. With nothing there but points and links, what comes out? Small closed worlds: the four kinds and the small cube, by themselves. In them all comes back after three rounds, and nothing is told for good. A large space does not come from the count of ways. It has a price.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Steps 614 to 622 have a net of places from the start. This step leaves it out and asks what the number of ways makes of points alone.
  - *Admissible.* Points, and a table A of links with a minus across (step 478). No places and no directions. The links of each point count k in all: the sum of the squares of its row. Wanted is the net with the most ways, det(1 + A).
  - *Forced: a bound that does not see how the links run* (`most_ways`). The square of the number of ways is at most 1 + k for each point. [Lean, any number of points, any links]
  - *Forced: it is reached if two steps in a row lead only back* (`reached`): the ways over two links to any other point take each other away. [Lean]
  - *Forced: with three links at each point the four kinds of run 109, each tied with each, reach it, and so does the small cube* (`four`, `cube`). [Lean] And no other net with plain links does, but for more of these side by side: two points have to share none or two neighbours, and with three links only these two figures have that. [By hand]
  - *Counted: and they come out by themselves.* Take 8 or 16 points with three links each, and links and signs drawn by lot. Change two links at a time, or a sign, and keep what has more ways. 8 points end as two fours, and 16 points as two small cubes, each at the bound. 12 points got stuck on the way, at 0.671 of 0.693. [`checks/ComesBackScan.py`] So the figure that run 109 and steps 526, 546 and 598 meet in need not be put in. It is what the count of ways makes of points with three links.
  - *Forced: in such a world all is back after three rounds* (`three_rounds`). The round is a third of a turn for every wave. [Lean] Counted for the small cube: the share at the first point is 1, 0.25, 0.25, 1, 0.25, 0.25 and 1. So nothing gets away. By step 570 a thing is told for good when light goes off with it and does not come back. Here all light comes back. So nothing is told for good. [Mine, a reading, for the last two sentences]
  - *And a large net?* The net of six links: of what starts at one point a share of 0.60 is back at some time in the first ten rounds. For 64 places each way it is 0.013 at most in rounds 21 to 40 and 0.0003 in rounds 81 to 120. For 8 places each way it comes back to 0.59. [Same program] So what is told for good needs room.
  - *But room has a price.* For the same count of links, 3 for each point, the logarithm of the ways is 0.6931 at the bound, 0.6661 for the net of six links and 0.5845 for the net of run 109. So each place costs 0.027 in the one and 0.109 in the other. [Same program]
  - *And more directions cost less:* @PRICE@ So the count of ways does not pick three either. It would have as many as it can get.
  - *So where do places come from?* Not from the count of ways alone. That makes worlds of four and of eight, in which all comes back. Something has to pay the price, and what is bought is that something can be told for good. [Mine, a reading] What pays is open.
  - *How it stands beside step 554.* There, left free, links run away into pairs. Here each link counts 1, and points run into fours and eights. It is one thing: most ways are had where two steps lead only back.
  - *What is put in.* That each point has the same count of links, and for the runs by lot that each link counts 1. That more ways is what a net goes to.
  - *What it does not say.* (1) What pays for room. (2) What two small worlds have to do with each other. They share no link. (3) Six links at each point: there the best closed worlds are larger, and are not looked at.
  - *Known.* The bound is that of J. Hadamard (1893) for such tables, and the tables that reach it are known as weighing matrices. From memory. [Mine: that the best with three links are the figures of this chain, and what it says on records]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'
new=new.replace('@PRICE@',open('/tmp/claude-0/s/503938981348/scratchpad/work/ground/run626/price',encoding='utf8').read().strip()); assert '@' not in new
c=c[:k]+new+c[k:]
c=r(c,"(2) How a net of places comes out of records, with nothing there first. That was the question of the join, and it is open.","(2) How a net of places comes out of records, with nothing there first. That was the question of the join, and it is open. (Step 626: not from the number of ways alone.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-626\tThe number of ways has a bound that hangs only on how much the links of each point count; with three links it is reached by the four kinds each tied with each and by the small cube, which come out by themselves from links drawn by lot; in them every thing is back after three rounds; a large net has fewer ways for each point, and the fewer the directions the fewer\tchecks/ComesBack.lean (most_ways, reached, four, cube, three_rounds); checks/ComesBackScan.py\tLean, Mathlib, any number of points and any links; runs by lot with 8, 12 and 16 points; nets of places with 4 to 64 places each way\tthat a net goes to more ways is put in, and that each point has the same count; that only these two figures reach the bound is by hand; what pays for a large space is open; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-622\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## With nothing there but points: small closed worlds (Jan 2, Pusey session, step 626)

For hard problem 3, and for all who ask where places come from.
- **The number of ways has a bound that does not see how links run** (`checks/ComesBack.lean`, `most_ways`). It is reached where two steps lead only back (`reached`).
- **With three links that is the four kinds of run 109, and the small cube** (`four`, `cube`). They come out by themselves from links drawn by lot (`checks/ComesBackScan.py`).
- **In them all is back after three rounds** (`three_rounds`), so nothing is told for good.
- **A large net has fewer ways:** 0.027 less for each place with six links, 0.109 less for the net of run 109. More directions cost less.
- **Open:** what pays for room.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'PlaceKeeps HoldAndPart ','PlaceKeeps HoldAndPart ComesBack '); s=r(s,'PlaceKeepsScan HoldAndPartScan','PlaceKeepsScan HoldAndPartScan ComesBackScan'); open(p,'w',encoding='utf8').write(s)
