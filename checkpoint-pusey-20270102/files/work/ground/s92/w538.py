def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **538. Why there are two alike. A net with one point at each spot comes again after eight points, and a thing needs four. So it holds two, and no more. And when the net is turned, which is which turns as well: that is why the net is back after one whole turn, and a thing by itself after two.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 534 has a charge as which of two alike, and puts in that there are two.
  - *Admissible.* The net of step 490, one point at each spot and the signs that win. In three directions it comes again after two points each way, so after eight points: one place, three links, three squares and a cube (step 526). For long waves its steps are tables on these eight.
  - *Counted: they are the steps of step 506, done alike on two things.* There are new names for the eight points, that keep all sizes, in which each step is a step B of the place of four points, the same on both. [`checks/WhyTwoScan.py`; that what mixes up the two passes all steps is `passes`, Lean] So the two alike of step 534 need not be put in. They are what a net with one point at each spot has.
  - *And it is two in each number of directions up to four:* 2 points for 1, 4 for 2, 8 for 4 and 16 for 8. [Same program; that 1, 2, 4 and 8 points are the least for 1 to 4 steps is Radon's and Hurwitz's theorem, step 506]
  - *So the eight kinds go as well.* Step 506 has a net with four points at each place, and there each slow wave comes in eight kinds, as nature does not have them. Counted on closed nets of 4 places each way: in that net 32 waves stand still, 8 times 4. In the net of step 490 there are 8, which is 2 times 4. [Same program]
  - *Forced: to turn the net is to turn the thing and the names* (`names_turn`). Let T turn the net by a quarter, cells and all (step 526), and S be the quarter turn of a thing (step 514). Both do the same to the steps. So T is S and a change V that passes all steps, and that is a change of which is which. [Lean; counted for all three directions]
  - *Forced: the two minus signs go out* (`both_signs`). Four turns T are 1, and four turns S are -1. So four times V is -1. [Lean and counted] The thing comes back with a minus, and so do the names of the two. That settles what looked like a clash: step 514 has -1 for a whole turn, and step 526 has 1. Both are right. The one turns a thing, the other a thing and its names.
  - *What this says.* The two alike are not two more things in a place. They are the two halves of one cell of the net: place, links, squares and cube. [Mine, a reading]
  - *What is put in.* What step 490 puts in, and that waves are long.
  - *What it does not say.* (1) For short waves the two are not quite alike: a step by one point mixes them up. And so names of the two are not free at each place by themselves, as step 534 asks. That has to be put on the links. (2) With a mass: the second sheet of step 502 has eight points more, and a thing with a mass needs four as well. So that net has four alike with a mass, and not two. That a heavy thing has just two alike does not come out here. (3) Why one point at each spot: it is the least.
  - *Known.* That a net with one point at each spot has two kinds in three directions of space, and that turns of such a net are turns of the thing and of the kinds at once, is known from nets for particles (L. Susskind, 1977; step 490). From memory. [Mine: that this gives the two alike of step 534, and that it settles steps 514 and 526]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(1) Why there are two alike, or three. A lead: the core makes things in twos, [u, v] and [v, u].","(1) Why there are two alike, or three. (Step 538: a net with one point at each spot has two.) A lead: the core makes things in twos, [u, v] and [v, u].")
c=r(c,"(Corrected by step 526: the part on turns is so for the net of step 506, and not for the net of step 490.)","(Corrected by step 526: the part on turns is so for the net of step 506, and not for the net of step 490. Step 538 says why: there which of two alike is which turns as well.)")
c=r(c,"That is known of all such nets, and nature has not been seen to do so.","That is known of all such nets, and nature has not been seen to do so. (Step 538: the net of step 490 has two kinds and not eight.)")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-538\tThe net of step 490 comes again after eight points in three directions, and for long waves its steps are those of a place of four points done alike on two things; so it holds two alike and no more; a quarter turn of the net is the turn of a thing and a turn of which is which, and the two minus signs of a whole turn go out\tchecks/WhyTwo.lean (passes, names_turn, both_signs); checks/WhyTwoScan.py\tLean, Mathlib, for the turns; new names for the eight points found by program; waves that stand still on closed nets; 1 to 4 directions\tlong waves only; names of the two are not free at each place by themselves; with a mass on a second sheet there are four alike; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-534\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Why there are two alike (Jan 2, Pusey session, step 538)

For all who have twins, turns or charges.
- **A net with one point at each spot comes again after eight points, and a thing needs four. So it holds two alike** (`checks/WhyTwoScan.py`). Step 534 need not put them in, for long waves.
- **The eight kinds of slow waves of step 506 are two here.**
- **A turn of the net turns the thing and which is which** (`checks/WhyTwo.lean`, `names_turn`, `both_signs`). Each gets a minus by one whole turn, and the two go out. So steps 514 and 526 are both right.
- **Open:** with a mass on a second sheet there are four alike and not two; and names of the two are free at each place only if that is put on the links.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'PushPull WhichIsWhich ','PushPull WhichIsWhich WhyTwo '); s=r(s,'PushPullScan WhichIsWhichScan','PushPullScan WhichIsWhichScan WhyTwoScan'); open(p,'w',encoding='utf8').write(s)
