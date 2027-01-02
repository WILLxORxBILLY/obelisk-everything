S='/tmp/claude-0/s/503938981348/scratchpad/work/ground/s254/'
def r(s,a,b):
    assert s.count(a)==1,(s.count(a),a[:110]); return s.replace(a,b)
f=open('checks/FliesApartScan.py',encoding='utf8').read()
f=r(f,"Do heaps hold together?\"\"\"","Do heaps hold together?\n4. The way out that the Ellis session found: two things at neighbouring places change ways. Then number and sum are kept over the two places, but not at each. Do two things stay together?\"\"\"")
f=f.rstrip('\n')+'\n'+open(S+'pair.py').read(); open('checks/FliesApartScan.py','w',encoding='utf8').write(f)
c=open('CHAIN.md',encoding='utf8').read()
def rep(a,b):
    global c; c=r(c,a,b)
i=c.index("    - *The sum is kept only over several places.* Then one place can pull at another."); j=c.index("    - *The number only.* Then heaps do hold together",i)
c=c[:i]+"""    - *The sum is kept only over several places.* This is the way out, and the Ellis session found an act for it, in its review. Two things at neighbouring places change ways. That keeps the number, and the sum over the two places, but not at each. Let one of the two stand one step of its own way ahead of the other. Then they stay together for ever, and go by the mean of their two ways: at rest if the ways are opposite. So there is a body slower than each of its parts. The Ellis session reads this act as the register's own turn, by the link between the two (step 170), and has proved the holding in Lean. [its files, not in this step. Run here: all 30 choices of two ways, never more than one link apart in 400 beats, and 401 to 801 links apart without the act; same scan]
      - *It is not a trick of names.* The framework session asks whether two like things that change ways can be told from two that pass each other. They can: after one beat the places and ways differ in all 30 cases, with no names used. (At one and the same place they could not be told.) [same scan]
      - *It is a hold at touch, not a pull from afar.* It reaches one link. The pull of runs 41 and 42 is another thing. (The Ellis session.)
      - *Open.* Does the register say "next to each other" as it says "at the same place" (step 242)? Which two act if a thing has more than one neighbour? Do such pairs live long in a crowd, and do larger bodies hold?
"""+c[j:]
rep("With things that can stand still, the spread of the ways can change. That is so." if "With things that can stand still, the spread of the ways can change. That is so." in c else "The framework session named it as one: with things that can stand still, the spread of the ways can change. That is so. But it only ever adds to the push.","The framework session named it as one: with things that can stand still, the spread of the ways can change. That is so. But it only ever adds to the push. (The Maldacena session found and proved the same law at the same time, in its review.)")
rep("For things on a net, and for what lasts, I found nothing in a short search. It may well be known.","For things on a net, and for what lasts, I found nothing in a short search. It may well be known. C. Appert and S. Zaleski, \"Lattice gas with a liquid-gas transition\", 1990, get drops on a net by letting things change ways at a distance, as the Maldacena session remembers it. (It exists as named, checked against OpenAlex; not read here.)")
rep("  - *What it is not.* It does not say that Obelisk has no bodies. It says that this crowd, with acts at one place that keep number and sum, has none.","  - *What it is not.* It does not say that Obelisk has no bodies. It says that this crowd, with acts at one place that keep number and sum, has none. With the act between neighbours there are pairs.")
rep("The same reason shows that nothing holds together in it. [Mine:","The same reason shows that nothing holds together in it. For a body, places must act on each other. [Mine:")
rep("that to stand still is no way out.","that to stand still is no way out. The act between neighbours is the Ellis session's.")
open('CHAIN.md','w',encoding='utf8').write(c)
t=open('STATUS.tsv',encoding='utf8').read()
t=r(t,"240 runs of 40 beats and 1,500 of 400\tthat a wave","240 runs of 40 beats and 1,500 of 400; the act between neighbours for all 30 choices of two ways, 400 beats\tthat a wave")
t=r(t,"and acts that keep the sum only over several places are not covered","and acts that keep the sum only over several places are not covered; with one of these, found by the Ellis session, pairs hold together")
open('STATUS.tsv','w',encoding='utf8').write(t)
