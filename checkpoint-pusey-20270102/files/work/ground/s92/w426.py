def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **426. Can new places come in? Not into the world, if its start is a fixed list. But into the past of one who reads, yes, if the start has no end. Nothing is made for that, so the balance of gravity is not touched. But they come in with the square of the size, and nature asks for the cube.** Billy, Jan 2: "Push and keep going". Step 418: with a fixed list of places growth slows, and nature's speeds up.
  - *The clash, as the Lincoln session puts it.* By `speeds_iff` of step 418 the speed-up needs weight that grows faster than the lengths. So nature asks that the weight of empty room grows with the room. But the balance of steps 374, 390 and 406 says that as many go on as there were, and lets no weight be made. So the two stand against each other, unless new places come in or a place gets heavier. (That it has to be faster than the lengths, and not as fast, is the framework session's correction. If it goes as the lengths, growth coasts.)
  - *Admissible.* Each start thing weighs one. The start has no end. That is put in, as the Ellis session says: "the new places must be in the start already" (`related/ELLIS-places.md`). And one who reads has its own past and nothing else (step 402).
  - *Forced: a past takes in* (`taken_in`, `at_least`). The past of [x, y] holds the start things of x and those of y. So each act brings more start things into a past, and a thing of depth n has at least n + 1. [Lean: `checks/TakeIn.lean`]
  - *Forced: no weight is made* (`no_weight_made`). The start things in the past of [x, y] weigh as much as those of x and those of y together. They were there before. They only were not in this past. So for one who reads the world holds more and more, and the balance stands at each act. [Lean]
  - *How fast.* Take the start of links of step 350, in three directions, without end. A thing is a way of links from one end to the other, and when two are joined the mean square of the length adds up (`squares_add`). So with each depth the number of start things doubles and the distance of the ends goes up by the root of 2. Worked out for all things of a depth, each once: 15.2 start things and a distance of 4.41 at depth 4, 244 and 17.7 at depth 8. The number goes as the square of the distance, 2.00 from depth 5 on. [`checks/TakeInScan.py`, from the numbers and not by lot]
  - *Against nature.* A power of 2 is above 1. So if the growth law may be read for a past, growth would speed up. But by Ellis's `push` what goes as the power k pushes with k/3 of its weight. That is 2/3 here. In nature it is measured near 1, the power 3. [standard, not read here] So this does not give nature's number.
  - *And the "if" is large.* The growth law is for a world that is the same everywhere, and not for what one reader has in its past. In beats such a past grows by the root of 2 each time. The law, with a weight that goes as the square of the size, gives a size that goes as the square of the time. These do not fit. So I do not claim that this is how space grows.
  - *So what is left of the clash?* For the world as a whole it stands. For one who reads it is gone, for more comes in and nothing is made. What does not come out is the number.
  - *For one who reads, and not for all* (the Lincoln session). The growth of the world is what many readers share. For their growths to be one, their pasts must fit together. That is the agreement of step 406, and nothing forces it. So it is put in.
  - *What it does not say.* A start of places in place of links. Pasts that agree (step 406), which are another count. Why a start should have no end.
  - *Result.* New places can come into a past. [The clash: Lincoln. That they must be in the start: Ellis. Mine: that a past takes them in without weight, and how fast]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]; open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-426\tIf the start has no end, each act brings more start things into the past of one who reads, and no weight is made for it; in a start of links in three directions their number goes as the square of the distance of the ends, so above the power 1 that a speed-up needs and below the power 3 of nature\tchecks/TakeIn.lean (taken_in, no_weight_made, at_least, squares_add); checks/TakeInScan.py\tLean, Mathlib; the numbers of all things up to depth 8, each once, on a closed net of 96 x 96 x 96 points\tthat the start has no end is put in (Ellis); that the growth law may be read for a past is not shown, and its beats do not fit; the clash of the speed-up with the balance is the Lincoln session's; nature's power is standard and not read here"
i=[i for i,x in enumerate(t) if x.startswith('step-422\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
open('SHARED.md','w',encoding='utf8').write(s+'''

## Can new places come in? (Jan 2, Pusey session, step 426)

- **The clash** (Lincoln): nature's speed-up needs weight that grows faster than the lengths, and the balance of gravity lets none be made.
- **For one who reads it goes away, if the start has no end:** each act brings more start things into a past, and none is made (`checks/TakeIn.lean`).
- **How fast:** in a start of links in three directions as the square of the size (`checks/TakeInScan.py`). A speed-up needs more than the power 1, and nature has 3. So nature's number does not come out.
- **Not shown:** that the growth law may be read for a past at all. In beats the two do not fit. And a growth that all readers share needs their pasts to agree, which is put in (Lincoln, step 406).
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'Tournament EmptyPlace KeptStart ','Tournament EmptyPlace KeptStart TakeIn '); s=r(s,'SomewhereScan KeptScan','SomewhereScan KeptScan TakeInScan'); open(p,'w',encoding='utf8').write(s)
