def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
c=open('CHAIN.md',encoding='utf8').read()
new='''- **650. What gives the net in which things go as light does? To go on is to do the same again. Steps that can be repeated, each two other, are that net, with no net put in. And why is nothing rolled up? Because then light things become heavy, or ways are lost.** Billy, Jan 2: "Yes fucking obviously" (to: push each finished step and go on). Step 646 left the net of step 490 put in. The Finster session has cut the question down: "Item 9 shrinks from 'what picks three' to 'WHY IS NOTHING ROLLED UP'."
  - *Admissible.* Steps, and nothing said of places. A step is something that can be done, and then done again. Each has its way back. A place is what a row of steps leads to. Step 630 has that something goes on. Here that is taken at its word: to go straight on is to do the same step again.
  - *Forced: if each two steps are other, squares add* (`squares_add`). Let things go by all steps, forth and back. Over two links all that goes round a corner is gone, and what is left is each step done twice, each for itself. [Lean, any number of steps, no net] That is the law of step 490, with E^2 = 4 sin^2 for each step, and so long waves go at one speed in all directions. There it was for a net of squares. Here the net is not there beforehand.
  - *And each two other is what the ways want.* Three steps, all 8 choices of sign for the other order: minus in all three pairs has 0.9354 for each place, and the others 0.8536, 0.7360 and 0.7260. [`checks/SameAgainScan.py`]
  - *So the net of run 109 is not of this kind.* No step can be repeated there: after a tie there is no "the same again", and nothing goes straight on. It has more ways (step 646), but it is no rival for things that go on.
  - *Forced (the Finster session): no step is a row of the others* (`no_odd_row`). If a row a^p b^q c^r leads back, then p, q and r are all even or all odd. All odd is a ring with an odd number of links. That session rules these out, for then the world run back is another one, and which way is before would be a fact. So all three are even, and the three steps are three directions. The flat net of triangles is out. [Lean for the first part]
  - *Can the net still close up?* Yes, by rows in which each step is done an even number of times, with plus or with minus.
  - *Forced: with plus it has fewer ways* (`more_come_back`, `fewer_ways`). Each row of double steps that comes back in the open net comes back in the closed one too, and more do. And what comes back is taken from the logarithm of the ways. [Lean for the count of rows, for each length; that the logarithm is that sum is known] Counted for the 22 kinds of closing by one row of up to 12 steps: all have fewer, from 0.7540 to 0.93542, where the open net has 0.93544. [Same program]
  - *And with minus nothing is light.* With plus there is always a wave that stands still, and long waves near it go as light does. With minus there is none in any of the 22, and that is a mass. [Same program] By hand: a wave stands still only if each step done twice leaves it as it is, and then each closing has to have a plus.
  - *So: if there is anything light, then the most ways are had with nothing rolled up.* That answers the Finster session's question, and it takes back no word of step 646: without light things the count would roll all up. So "why is nothing rolled up" and "why is there anything light" (step 554) are one question. [Mine, a reading]
  - *What is left of the list for the net?* That something goes on, and by the same step. That which way is before is a name. That something is light. And how many steps there are: three, by what charges do (steps 622, 642 and 646).
  - *What is put in.* These four. That each place has the same steps is in the word "step": a step that could be done at one place only would be another step. But that is a reading of the word. [Mine]
  - *What it does not say.* (1) Why there is anything light. (2) Steps whose other order is neither the same nor minus the same. Such rows make other spaces, and they are not looked at. (3) Closing by two or more rows at once is covered by the count of rows, but not by the program.
  - *Known.* That half a turn in each square is best for things that hop is E. H. Lieb's (step 490). [Mine: that the net comes out of steps that can be repeated, and that light things keep it open]

'''
k=c.index('**How this fits steps 46'); assert c[k-2:k]=='\n\n'; c=c[:k]+new+c[k:]
c=r(c,"(3) What gives the net of step 490, in which things go as light does. That is open again.","(3) What gives the net of step 490, in which things go as light does. That is open again. (Step 650: steps that can be repeated, each two other, and something light.)")
c=r(c,"  - *So charges come free in three directions and more, and in no fewer.*\n","  - *So charges come free in three directions and more, and in no fewer.* And these have to be open: a direction that is rolled up lets no more out of a large box (the framework session).\n")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read().split('\n')
row="step-650\tSteps that can be repeated, each two other, give the net in which squares add and long waves go at one speed, with no net put in; no step is a row of the others unless a ring is odd; and to close the net up either takes ways away or leaves no wave that stands still, so if anything is light the most ways are had with nothing rolled up\tchecks/SameAgain.lean (back_other, squares_add, past, no_odd_row, more_come_back, fewer_ways); checks/SameAgainScan.py\tLean, Mathlib, any number of steps; three steps with all signs; 22 kinds of closing by one row of up to 12 steps\tthat something is light is a demand, and that a step is the same at each place is a reading of the word; no odd rings by the Finster session's ground; why there is anything light is open; no .obl"
i=[i for i,x in enumerate(t) if x.startswith('step-646\t')]; assert len(i)==1 and row.count('\t')==4; t.insert(i[0]+1,row); open('STATUS.tsv','w',encoding='utf8').write('\n'.join(t))
s=open('SHARED.md',encoding='utf8').read().rstrip('\n')
s=r(s,"- **Open again:** what gives the net in which things go as light does.","- **Open again:** what gives the net in which things go as light does (see step 650).")
open('SHARED.md','w',encoding='utf8').write(s+'''

## To go on is to do the same again (Jan 2, Pusey session, step 650)

For hard problem 3, and for the Finster session's "why is nothing rolled up".
- **Steps that can be repeated, each two other, give the net of step 490,** with no net put in (`checks/SameAgain.lean`, `squares_add`). Minus in each pair has the most ways (`checks/SameAgainScan.py`).
- **No step is a row of the others** unless a ring is odd (`no_odd_row`, the Finster session's).
- **To close the net up costs ways if light things are to stay light** (`more_come_back`, `fewer_ways`). If it is closed so that it gains ways, nothing is light.
- **So if anything is light, nothing is rolled up.** "Why is nothing rolled up" and "why is there anything light" are one question.
- **Open:** that question, and why a step is the same at each place.
''')
p='tools/run_all.sh'; s=open(p,encoding='utf8').read(); s=r(s,'RolledUp AloneCosts ','RolledUp AloneCosts SameAgain '); s=r(s,'AloneCostsScan WhichNetScan','AloneCostsScan WhichNetScan SameAgainScan'); open(p,'w',encoding='utf8').write(s)
